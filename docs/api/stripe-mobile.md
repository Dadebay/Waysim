# Card payments (Stripe) in the Waysim app

For the Flutter developer. This replaces crypto payments (NOWPayments), which are removed from the backend. The full API contract stays in `backend/docs/client-api.md` (§0 Changelog 2026-12-22, §3 «Card payments», §4 `POST /v1/payments`, `GET /v1/payments/:id`). This file is the practical guide: what to set up, what to call, and how to test.

## 1. What changes for the app

- Every card payment goes through Stripe's **PaymentSheet**. It handles cards, Apple Pay, Google Pay, Link, saved cards and 3-D Secure. We never touch card numbers.
- Two uses, one flow:
  - **Top-up**: money goes onto the Waysim balance.
  - **Checkout**: an order (eSIM purchase, gift, «also for a friend») is paid by card directly. The backend places the order itself once the payment goes through.
- **Crypto is gone:** `GET /v1/payments/crypto/currencies` no longer exists, `Payment.crypto` is removed and `provider: "crypto"` is refused. Delete the crypto screens.
- `GET /v1/meta` → `payments.iosAppStoreOnly` is always `false`: iOS shows the same payment methods as Android. Ignore the field.
- **Keys and mode are not hardcoded.** The publishable key and the mode (`test` / `live`) come from the backend, so one app build works with both.

## 2. Setup

### Package

`flutter_stripe` (current: 17.x). Its requirements:

- **Android:**
  - `minSdk 24`, `compileSdk 37`, Kotlin 2.3.21+, AGP 9.1.1+ / Gradle 9.3.1+.
  - `MainActivity` extends **`FlutterFragmentActivity`**.
  - The activity theme descends from `Theme.AppCompat`.
  - Add the proguard rules from the package README.
- **iOS:** iOS 15+, Swift Package Manager (CocoaPods is no longer supported by the package).

### Start-up

Read `GET /v1/meta` → `payments.stripe`:

```json
{
  "publishableKey": "pk_live_…",
  "merchantDisplayName": "Waysim",
  "merchantCountryCode": "US",
  "mode": "live",
  "checkoutMinCents": 50
}
```

`null` means card payments are switched off: hide «Пополнить картой» and «Оплатить картой».

```dart
final s = meta.payments.stripe; // null → hide card payments
if (s != null) {
  Stripe.publishableKey = s.publishableKey;
  Stripe.merchantIdentifier = 'merchant.com.waysim.app'; // Apple Pay, see §3
  Stripe.urlScheme = 'waysim';                            // return from 3-D Secure / bank apps
  await Stripe.instance.applySettings();
}
```

`waysim://` is already the app's deep-link scheme. PaymentSheet returns to `waysim://stripe-redirect` after 3-D Secure or a bank app, so don't route that link anywhere.

## 3. Apple Pay and Google Pay

### Apple Pay (iOS)

Done together with the Stripe account owner:

1. **Apple Developer:** Identifiers → Merchant IDs → create `merchant.com.waysim.app` (team `V793RH49BX`).
2. **Stripe Dashboard (live mode):** Settings → Payment methods → Apple Pay → iOS certificates → Add new application → download the CSR.
3. **Apple Developer:** the merchant ID → Apple Pay Payment Processing Certificate → upload the CSR → download the `.cer`.
4. **Stripe Dashboard:** upload the `.cer`.
5. **Xcode:** Signing & Capabilities → Apple Pay → tick `merchant.com.waysim.app`.

If you choose a different merchant ID, tell the backend team. It is only used in the app (`Stripe.merchantIdentifier`).

### Google Pay (Android)

1. **`AndroidManifest.xml`**, inside `<application>`:

   ```xml
   <meta-data
       android:name="com.google.android.gms.wallet.api.enabled"
       android:value="true" />
   ```

2. **`testEnv`:** pass `testEnv: stripe.mode == 'test'`. It follows the backend's mode, so don't hardcode it.
3. **Before release:** request production access in the Google Pay & Wallet Console. Choose integration type **Gateway** (Stripe) and attach screenshots of the payment flow. Until access is granted, Google Pay works only in test mode.

## 4. The flow

### 4.1 Create the payment

`POST /v1/payments` takes the user's token, an `Idempotency-Key` and `X-Firebase-AppCheck`. Use a new UUID per attempt.

- **Top-up:** `{ "amountCents": 2000 }`.
  - Allowed range: `GET /v1/wallet` → `limits` (`minCents` 100, `maxCents` 50000).
  - Coming from a purchase that failed with `402 insufficient_balance`, prefill `details.needCents`.
- **Checkout:** `{ "order": <exactly the POST /v1/orders body> }`. That body includes `packageId`, `days?`, `expectedPriceCents`, `coins?` and `gift?` or `alsoGift?`.
  - The card is charged the money part: `POST /v1/orders/quote` → `cashCents`.
  - When `coinsCoverAll` is true, don't open the sheet; use `POST /v1/orders`.
  - When `cashCents < checkoutMinCents`, use the balance or ask for a top-up.

**201** returns a `Payment` with `stripe`:

```json
"stripe": {
  "publishableKey": "pk_live_…",
  "paymentIntentClientSecret": "pi_…_secret_…",
  "customerId": "cus_…",
  "customerSessionClientSecret": "cuss_secret_…",
  "merchantDisplayName": "Waysim",
  "merchantCountryCode": "US",
  "mode": "live"
}
```

Keep `payment.id`. `stripe` is only in this response, and in a replay of the same request.

### 4.2 Show the sheet

```dart
final st = payment.stripe!;
await Stripe.instance.initPaymentSheet(
  paymentSheetParameters: SetupPaymentSheetParameters(
    paymentIntentClientSecret: st.paymentIntentClientSecret,
    merchantDisplayName: st.merchantDisplayName,
    customerId: st.customerId,
    customerSessionClientSecret: st.customerSessionClientSecret, // saved cards
    returnURL: 'waysim://stripe-redirect',
    applePay: PaymentSheetApplePay(merchantCountryCode: st.merchantCountryCode),
    googlePay: PaymentSheetGooglePay(
      merchantCountryCode: st.merchantCountryCode,
      currencyCode: 'USD',
      testEnv: st.mode == 'test',
    ),
    allowsDelayedPaymentMethods: false,
  ),
);

try {
  await Stripe.instance.presentPaymentSheet();
  // completed → 4.3
} on StripeException catch (e) {
  if (e.error.code == FailureCode.Canceled) {
    // user closed the sheet: the payment stays open for 30 min (see «Open again» below)
  } else {
    // show e.error.localizedMessage
  }
}
```

**Saved cards.** `customerSessionClientSecret` is still marked *experimental* in `flutter_stripe`. If it causes trouble in your version, leave out `customerId` and `customerSessionClientSecret`: payment still works, only saved cards disappear. Then tell the backend team, and we will add a classic ephemeral key.

**Open again.** If the user closed the sheet and taps «Оплатить» again within 30 minutes, repeat the same `POST /v1/payments` with the **same** `Idempotency-Key`. You get **200** with fresh `stripe` secrets for the same payment. A new key creates a new payment.

### 4.3 After the sheet: poll

The sheet saying «completed» does not mean the balance is credited yet. Show «Оплата обрабатывается» and poll `GET /v1/payments/:id` every 2 s. The webhook usually lands within a second, and the backend also asks Stripe itself.

| `status` | What to show |
|---|---|
| `pending` | keep polling (up to ~60 s, then «Оплата обрабатывается, мы сообщим» and stop; `GET /v1/wallet` → `pendingPayment` keeps it visible) |
| `confirming` | a slower method is still processing; same as above |
| `credited` | **top-up:** «Зачислено», refresh the balance. **Checkout:** wait for `order.orderId` (usually in the same response), then follow the order exactly as after `POST /v1/orders` (`GET /v1/orders/:id`, `order_done` push). `order.giftOrderId` is the friend's order of an `alsoGift`. |
| `credited` + `order.error` | the order could not be placed after payment (price changed, package gone, coins spent meanwhile). The money is **on the balance**: «Деньги на балансе», and offer the checkout again (paying from the balance). |
| `expired` | nothing was paid within 30 min: start again |
| `review_late` / `review_underpaid` / `review_overpaid` | «Платёж на проверке, поддержка зачислит вручную» |
| `refunded` / `disputed` / `cancelled` | history only |

Pushes:
- `payment_credited` (top-up credited, or the money stayed on the balance after a failed checkout);
- `order_done` (a checkout's order is ready).

### 4.4 History

`GET /v1/payments` → `Payment[]`.

- `method` = `{ type, brand, last4, wallet }`, e.g. `visa` / `4242` / `apple_pay`. Show it as «Visa •••• 4242 · Apple Pay».
- `purpose`: `topup` or `order`.
- `refundedCents`: what support sent back to the card.

In the balance history (`GET /v1/wallet/ledger`), the new kind `card_refund` means «Возврат на карту» (the money left the balance for the card).

## 5. Errors from `POST /v1/payments`

| Code | HTTP | Meaning |
|---|---|---|
| `payment_amount_out_of_range` | 422 | outside `details.minCents` / `details.maxCents` |
| `price_changed` | 409 | checkout: the price changed, `details.newPriceCents`; nothing charged. Show the new price, confirm, new `Idempotency-Key` |
| `validation` | 422 | both `amountCents` and `order`; or coins cover everything (`fields: ["order.coins"]`) → use `POST /v1/orders` |
| `package_unavailable`, `not_friends`, … | 409 | same as `POST /v1/orders` |
| `payment_provider_unavailable` | 503 | card payments temporarily off: retry later / hide |
| `app_check_failed` | 403 | App Check token missing or invalid (not a sign-out) |

## 6. Testing

The backend decides the mode. `meta.payments.stripe.mode` tells you which one you are talking to.

- **`test` (sandbox):** no real money. Use Stripe test cards with any future expiry date, any CVC and any ZIP:

  | Card | Result |
  |---|---|
  | `4242 4242 4242 4242` | succeeds |
  | `4000 0027 6000 3184` | asks for 3-D Secure, then succeeds |
  | `4000 0000 0000 9995` | declined (insufficient funds) |
  | `4000 0000 0000 0002` | declined |

  Apple Pay in test mode works with a real card in the Wallet; it is not charged. Google Pay needs `testEnv: true`.
- **`live`:** real cards, real money. Test with a small amount and ask the admin to refund it to the card from the admin panel (Платежи → payment → «Вернуть на карту»).

Cases to check before release:
1. Top-up with a card, then with Apple Pay / Google Pay.
2. 3-D Secure card: the bank screen opens and returns to the app.
3. Declined card: the sheet shows the error, and another card works in the same sheet.
4. Closing the sheet, then «Оплатить» again: same payment, works.
5. Checkout: card → the order appears and the eSIM is issued.
6. Checkout with coins: only the money part is charged.
7. «Сохранить карту»: the saved card is offered next time.
8. Killing the app right after paying: on the next start `GET /v1/wallet` → `pendingPayment` / history shows the payment, and the balance is credited.

## 7. Release checklist

- [ ] `flutter_stripe` set up, `MainActivity` → `FlutterFragmentActivity`, proguard rules added.
- [ ] Apple Pay merchant ID, the Stripe certificate and the Xcode capability are in place.
- [ ] Google Pay production access granted (Gateway: Stripe).
- [ ] Crypto screens removed; nothing reads `iosAppStoreOnly`.
- [ ] All cases from §6 pass in `test` mode and one real payment and refund in `live`.
