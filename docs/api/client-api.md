# Waysim client API (mobile)

Contract between the Flutter app and the backend. Every change to an endpoint is reflected here and in the changelog below; `pnpm docs:check` fails the build when the reference section and the served OpenAPI diverge.

## 0. Changelog

- **2026-12-22** — card payments (Stripe) replace crypto. NOWPayments is gone: `GET /v1/payments/crypto/currencies` and `Payment.crypto` no longer exist, `provider: "crypto"` is refused. What the app must do (§3 **Card payments**):
  - **Stripe SDK:** show Stripe's `PaymentSheet` (cards, Apple Pay, Google Pay, Link, saved cards). `GET /v1/meta` → `payments.stripe` has the publishable key, the merchant name and country (`null` while card payments are off).
  - **Top-up:** `POST /v1/payments { amountCents }` → `Payment` with `stripe` (the sheet's client secrets). After the sheet, poll `GET /v1/payments/:id` until `credited`.
  - **Pay a checkout by card:** `POST /v1/payments { order: <the POST /v1/orders body> }` charges the money part of the checkout (after coins); the backend places the order as soon as the payment goes through → `Payment.order.orderId`, then follow the order as usual. When the order cannot be placed any more (`Payment.order.error`, e.g. `price_changed`), the money is on the balance.
  - **`Payment`** gained `purpose` (`topup` | `order`), `stripe`, `method` (card brand, last 4, wallet), `order`, `refundedCents`; `crypto` removed. New ledger kind `card_refund` (money sent back to the card).
- **2026-12-22** — Way Coin, levels, tickets, friends and gifts (§3 **Way Coin**, **Friends and gifts**). Everything is behind `GET /v1/me` → `rewards.enabled` (off until the admin switches the program on): when `false` hide levels, coins, tickets, friends and gifts and keep the old referral screen. What the app must do:
  - **New screens and endpoints:** `GET /v1/rewards` (level, season, coins, ticket preview, rules, unseen one-time screens), `GET /v1/rewards/tickets`, `GET /v1/rewards/coins`, `GET /v1/rewards/events` + `POST /v1/rewards/events/ack`; friends `GET/POST/DELETE /v1/friends…` (search by exact id, requests, block); gifts `GET /v1/gifts`, `GET /v1/gifts/:id`, `POST /v1/gifts/:id/open`.
  - **Checkout:** `POST /v1/orders/quote` returns the coin/money split and what the order earns before paying. `POST /v1/orders` accepts `coins` (pay part or all with coins), `gift: { to, wrap?, message? }` (the eSIM is for a friend) or `alsoGift` («Ещё одну для друга?»: one for me + one for a friend in one payment; the response's `giftOrder`). An order paid with any coins earns no level step and no coins.
  - **`Order`** gained `coinsSpent`, `coinsCents`, `cashCents`, `cashFormatted`, `gift`; new kind `gift` (its `esimId` is always `null` for the buyer — the eSIM is the friend's) and status `refunded` (an admin refund of a done order).
  - **`EsimCard`/`EsimDetail`** gained `gift` («Подарок от …») for an eSIM a friend bought you.
  - **Profile photo:** `POST /v1/me/avatar` (multipart `file`), `DELETE /v1/me/avatar`; `Me` gained `avatarUrl` and `rewards { enabled, level, levelName, coinBalance }`.
  - **Device:** send `esimSupported` (does this phone support eSIM) in `POST /v1/devices` and `PUT /v1/devices/me`; friends see it before paying for a gift.
  - **Referral under Way Coin:** `GET /v1/referral` → `reward: "coins"`, `coins { inviter, invitee, minPurchaseCents, perYear }`, `stats.earnedCoins`; invitations gained `nickname`, `avatarUrl`, `hasEsim`, `coins`. The old $ bonus is not paid while the program is on.
  - **New pushes:** `gift_received`, `gift_installed`, `level_up`, `friend_request`, `friend_accepted`, `season_ending`, `season_ending_top`, `referral_coins`, `referral_coins_invitee`; new deep links `waysim://achievements`, `waysim://coins`, `waysim://friends`, `waysim://gifts/<id>`.
  - **New errors:** `not_friends`, `friend_blocked`, `friend_limit`, `gift_unavailable` (409), `insufficient_coins` (402).
  - **iOS payment rule removed:** `GET /v1/meta` → `payments.iosAppStoreOnly` is always `false` and there is no admin switch any more; iOS shows the same payment methods as Android. The field stays only so older builds keep working — new builds can ignore it.
- **2026-11-05** — security review fixes. What the app must do:
  - **`POST /v1/devices`** has a new `signedIn: boolean` (this install is attached to an active account). The profile in `user` is returned **only** when the request carries that account's access token for this device (`Authorization: Bearer <accessToken>`); otherwise `user` is `null` — or, while the server keeps the transition switch on, an empty `{}` that carries no data. Decide «keep the session or not» by `signedIn` (not by `user == null`) and load the profile with `GET /v1/me`.
  - **App Check:** send `X-Firebase-AppCheck` on `POST /v1/devices`, `POST /v1/auth/otp/request`, `POST /v1/auth/otp/verify`, `POST /v1/auth/refresh`, `POST /v1/orders`, `POST /v1/esims/:id/topups` and `POST /v1/payments`. The server first only counts missing/invalid tokens; once it is switched to enforce, such requests get **`403 app_check_failed`** (do not treat it as a sign-out).
  - **Price check:** send the price the user saw as `expectedPriceCents` in `POST /v1/orders` (the total, `days` included) and `POST /v1/esims/:id/topups`. A different current price → **`409 price_changed`** with `details: { expectedPriceCents, newPriceCents }`; nothing is charged — show the new price and let the user confirm (a new `Idempotency-Key`). Without the field the order goes through at the current price as before.
  - **OTP daily limits per e-mail:** at most 10 codes and 20 wrong codes per 24 h (a new code does not reset the wrong-code count) → **`429 otp_daily_limit`** with `details.retryAfterSeconds`.
  - Referral: two different people with the same phone model are no longer rejected as `same_device`; only the same app install counts.
- **2026-11-03** — the apps are live (App Store `id6826612017`, Google Play `com.waysim.app`) and the site is set up for them: `https://waysim.co/.well-known/apple-app-site-association` lists `V793RH49BX.com.waysim.app`, `/.well-known/assetlinks.json` lists `com.waysim.app` with the signing-key SHA-256 (live once the site is deployed with them). Invite links `https://waysim.co/r/<code>` then open the installed app (§3 **Invite links**). Safari on iPhone shows the App Store banner on the site; on an invite page its «Open» passes `https://waysim.co/r/<code>` to the app like a Universal Link.
- **2026-11-01** — iOS payment rule: `GET /v1/meta` → `payments: { iosAppStoreOnly }`, a switch in the admin («Оплаты» → «Оплата в iOS»). When `true`, the **iOS** app offers App Store purchases only: hide crypto top-ups and every other way to pay (and links to them). `false` (default) = everything as before. Android ignores it. Read it at start-up with the rest of `GET /v1/meta`.
- **2026-11-01** — `GET /v1/referral`: the bonus can require a minimum purchase, set in the admin. New `minPurchaseCents` / `minPurchaseFormatted` (`0` = none; always `0` with `after_first_topup`). `rulesText` already states the condition («…купит eSIM на сумму от $5.00…»), so nothing has to change in the app if it shows `rulesText`.
- **2026-10-30** — `contacts.youtube` (`{ label, url }` or null) next to website, e-mail, Telegram and Instagram in `GET /v1/meta`; `label` is the `@handle`, or `YouTube` for a channel link.
- **2026-10-23** — contacts: `GET /v1/meta` → `contacts { website, email, telegram, instagram }`, each `{ label, url }` or null (managed in the admin page «Контакты»). Show them on the support/about screen: `label` as the text, open `url` (`https://…`, `mailto:…`, `https://t.me/…`, `https://www.instagram.com/…/`); hide a null one. `supportEmail` stays (= `contacts.email.label`).
- **2026-10-23** — banners per language: the admin uploads a picture for each app language (the texts are drawn on it), and `GET /v1/catalog/home` → `banners[].imageUrl`/`width`/`height` are those of the `Accept-Language` picture (English when that language has none). Same shape as before — just send `Accept-Language` (already required) and refetch home after the user changes the app language.
- **2026-10-22** — `GET /v1/payments/:id` also accepts the payment number (`publicNo`, e.g. `58008`); the `payment_credited` push now carries the payment **uuid** in `data.paymentId` (it carried the number, which `GET /v1/payments/:id` could not open). The push is sent for automatic credits and for credits an admin makes on a payment under review.
- **2026-10-22** — invite links work: `referral.link` (`https://waysim.co/r/<code>`) opens a localized invite page on the site (code, copy button, store buttons) instead of a 404, and is ready to open the app directly as an iOS Universal Link / Android App Link (`/r/*`, `/*/r/*`) once the app IDs are configured on the site. New deep link `waysim://invite/<code>`. What the app must do: §3 **Invite links**.
- **2026-10-22** — coin and network pickers: `GET /v1/payments/crypto/currencies` also returns `coins[]` — the same pairs grouped by coin (`{ coin, name, logoUrl, networks: [...] }`) for the «Монета» → «Сеть» dropdowns; each network (and each `currencies[]` item) gained `feeOnTop`. `currencies[]` is unchanged. Changing the network on the payment screen means a new `POST /v1/payments` with the other `payCurrency`.
- **2026-10-21** — crypto fees on stablecoins: USDT/USDC top-ups are no longer fixed-rate. The backend adds the processing and network fee on top of the amount, so a $3.00 top-up in USDT BEP-20 is `payAmount: "3.04"` and the processor's ~$9 fixed-rate minimum is gone (USDT BEP-20 / TON / Polygon from $1; USDT TRC-20 still ≈ $12 because of Tron fees). `CryptoPayment` gained `feeCents` and `totalCents` (both `null` for fixed-rate coins such as BTC, whose fee stays inside `payAmount`). `wallet.limits.minCents` is now `100` ($1), so a top-up can cover exactly what a purchase is missing. For stablecoins `expiresAt` is the 20-minute quote.
- **2026-10-20** — signing out ends a session at once: after `DELETE /v1/me/devices/:id` (or `POST /v1/auth/logout`, a new sign-in on that device, a ban or account deletion) every request with that session's access token gets **`401 session_revoked`** — before it would keep working until it expired. `POST /v1/auth/refresh` with such a refresh token also returns `session_revoked` (it no longer counts as reuse, so the user's other devices are not affected). The signed-out device gets a `signed_out` push (Android channel `account`). Handle it: drop `accessToken`/`refreshToken`, keep using the device token as a guest, show the sign-in screen with «You were signed out on this device». Docs fix: `Device` has `current` and `hasPushToken` (not `isCurrent`/`pushEnabled`).
- **2026-10-12** — documents: the seven Waysim documents (`terms`, `refund`, `acceptable_use`, `privacy`, `pre_purchase`, `esim_guide`, `in_app_texts`) replace the six old slots (`general` and `cookies` are gone), texts in English and Russian only (zh/es/fr get English with `fallback: true`), pages at `https://waysim.co/<slug>` (`/terms`, `/refund`, `/fair-use`, `/privacy`, `/pre-purchase`, `/esim-guide`, `/in-app-texts`); `meta.legal` keys changed accordingly. Bodies use GFM tables.
- **2026-10-10** — crypto top-ups through NOWPayments, the only payment method for now: `GET /v1/payments/crypto/currencies` (coin picker with per-coin minimums), `POST /v1/payments { provider: "crypto", payCurrency }` returns `Payment.crypto` (address, exact amount with fees, memo, QR value, status) instead of a `checkoutUrl`; `expiresAt` is the processor's quote deadline (5–10 min). New payment status `review_late`; `wallet.pendingPayment` gained `provider` and `status` and includes `confirming` payments. The `mock` provider, its test checkout page and the dev balance credit are gone — every top-up is a real NOWPayments payment.
- **2026-10-09** — home banners are managed in the admin: `GET /v1/catalog/home` → `banners[]` is now `{ id, imageUrl, width, height, link }` — a ready-made picture (texts are baked into it) plus what a tap opens (§5 **Banner**); `kind`, `title`, `text`, `ctaLabel`, `style` are gone. New deep link `waysim://how-it-works`.
- **2026-10-09** — legal documents: `GET /v1/legal`, `GET /v1/legal/:doc` (Markdown, 5 languages, written in the admin); `GET /v1/meta` now carries six `legal` links plus `legalDocuments`.
- **2026-10-08** — initial contract: devices, OTP auth, profile, catalog (5 languages), orders, eSIMs + top-ups, wallet, payments (mock provider), referral, support chat, push.

## 1. Environments

|           | Base URL                       | Notes                                                                                                                                                                                        |
| --------- | ------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Local dev | `http://localhost:3000`        | `cd backend && docker compose up -d && pnpm dev`; simulated supplier orders over the real eSIM Access catalog, fixed OTP `123456`, Stripe sandbox payments (test cards, e.g. `4242 4242 4242 4242`) |
| Swagger   | `/docs` (`/docs/openapi.json`) | interactive reference of exactly these endpoints                                                                                                                                             |
| Postman   | `docs/postman/`                | `waysim-client-api.postman_collection.json` + `waysim-local.postman_environment.json`: every endpoint in app order, tokens/ids captured automatically; regenerated by `pnpm postman:export`  |
| Mailpit   | `http://localhost:8025`        | OTP e-mails in dev                                                                                                                                                                           |

Content is served in five languages: `en` (default and fallback), `zh`, `ru`, `es`, `fr`.

## 2. Conventions

### Headers

| Header            | When                                                               | Value                                                                                                             |
| ----------------- | ------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------- |
| `Authorization`   | all authenticated calls                                            | `Bearer <deviceToken>` (guest) or `Bearer <accessToken>` (user)                                                   |
| `X-Device-Id`     | optional, recommended                                              | the `device.id` from `POST /v1/devices`; must match the token's device, otherwise `401`                           |
| `Accept-Language` | all calls                                                          | `ru`, `en-US`, `zh-Hans`, … → picks one of the 5 content languages (fallback: device locale → user locale → `en`) |
| `X-App-Version`   | all calls                                                          | e.g. `1.0.0 (12)`; a version below `meta.minAppVersion` gets `426 app_update_required` (enforced later)           |
| `Idempotency-Key` | money-moving `POST`s (`/orders`, `/esims/:id/topups`, `/payments`) | client-generated UUID per attempt, 8–128 chars; a retry with the same key replays the first result                |
| `X-Firebase-AppCheck` | `POST /v1/devices`, `/v1/auth/otp/*`, `/v1/auth/refresh`, `/v1/orders`, `/v1/esims/:id/topups`, `/v1/payments` | Firebase App Check token; missing/invalid → `403 app_check_failed` once the server enforces it      |
| `X-Request-Id`    | optional                                                           | echoed back; also present on every response for support tickets                                                   |

### Authentication levels

1. **Guest (device token)** — obtained from `POST /v1/devices`. Lives 30 days; call `POST /v1/devices` again at every app start (idempotent by `installId`) to refresh it and to learn whether the device is still signed in.
2. **User (access token)** — returned by `POST /v1/auth/otp/verify`. Lives `accessExpiresIn` seconds (server setting, 15 min – 1 h; don't hard-code it). Refresh it with `POST /v1/auth/refresh` using the opaque `refreshToken` (30 days, rotated on every use; reusing an old refresh token revokes the whole session and returns `401 token_reused` → sign in again). Run one refresh at a time: two parallel refreshes with the same token look like reuse.

Store `deviceToken`, `accessToken`, `refreshToken` in secure storage. On `401` with code `token_expired` → refresh and retry once. On `401 session_revoked` (signed out from another device, logged out, banned or deleted) or any other `401` → drop the user tokens and go to the sign-in screen; the device token stays valid for the catalog. For `session_revoked` tell the user why («You were signed out on this device»).

### Money, dates, bytes, pagination

- Money is integer **USD cents** (`priceCents: 349`); a ready-to-display string is always next to it (`priceFormatted: "$3.49"`).
- Dates are ISO-8601 UTC strings. Data volumes are bytes (`1073741824` = 1 GB, GB = 1024³); `null` total means unlimited.
- Lists are cursor-paginated: `{ "items": [...], "nextCursor": "..." | null }` → pass `?cursor=` to continue.
- Public ids: user id / invite code `A001248` (letter + 6 digits), order number `10234`, payment number `58012`.

### Errors

Every error is `{ "code": "...", "message": "...", "details"?: {...}, "requestId": "..." }`:

| HTTP | code                                                                                                                                                               | meaning                                                 |
| ---- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------- |
| 400  | `otp_invalid`, `otp_expired`, `otp_cooldown`                                                                                                                       | OTP problems (`details.retryAfterSeconds` for cooldown) |
| 401  | `unauthorized`, `token_expired`, `token_reused`, `session_revoked`                                                                                                 | sign-in required / refresh / reuse / signed out         |
| 402  | `insufficient_balance`, `insufficient_coins`                                                                                                                       | `details.needCents` = how much is missing               |
| 403  | `forbidden`, `user_banned`, `guest_not_allowed`, `account_disabled`, `app_check_failed`                                                                                                |                                                         |
| 404  | `not_found`                                                                                                                                                        |                                                         |
| 409  | `conflict`, `in_progress`, `package_unavailable`, `price_changed` (`details.newPriceCents`), `esim_not_topupable`, `topup_limit_reached`, `topup_unavailable`, `topup_failed`, `not_friends`, `friend_blocked`, `friend_limit`, `gift_unavailable` |                                                         |
| 422  | `validation` (`details.fields[]`), `idempotency_mismatch`, `invite_code_invalid`, `payment_amount_out_of_range` (`details.minCents/maxCents`: top-up limits or the card checkout minimum) |                                                         |
| 426  | `app_update_required`                                                                                                                                              |                                                         |
| 429  | `rate_limited`, `otp_too_many_attempts`, `otp_daily_limit` (`details.retryAfterSeconds`)                                                                                                                            |                                                         |
| 503  | `maintenance`, `supplier_unavailable`, `payment_provider_unavailable`                                                                                              | retry later                                             |
| 500  | `internal`                                                                                                                                                         | report `requestId`                                      |

Rate limits (per IP/token): OTP request 10 per 10 min, OTP verify 20 per 10 min, support messages 20 per 10 min, global 300 requests per minute. Per e-mail: 10 codes and 20 wrong codes per 24 h (`otp_daily_limit`).

## 3. Lifecycles

### App start

1. `POST /v1/devices` with the install id (generate once, keep forever; never show it to the user or put it in support e-mails — it identifies the device) → `deviceToken` and `signedIn` (still attached to an account). Send the current access token, if you have one, to get the profile in `user`; otherwise use `GET /v1/me`.
2. `GET /v1/meta` → maintenance flag, minimum version, legal links, support e-mail, iOS payment rule.
3. `GET /v1/catalog/home` (device token is enough).

### Sign in / sign up (one flow)

1. `POST /v1/auth/otp/request` `{ email, adultConsent: true, inviteCode? }` → `resendAfterSeconds`, `ttlSeconds`. The code is e-mailed in the device language. Validate an invite code beforehand with `GET /v1/referral/codes/:code`.
2. `POST /v1/auth/otp/verify` `{ email, code }` → `user`, `tokens`, `isNewUser`. New users get a public id (`A001249`) which is also their invite code. The device is attached to the user and its push token starts receiving the user's notifications.
3. Later: `POST /v1/auth/refresh`; `POST /v1/auth/logout` (returns a fresh guest device token).
4. Signed out elsewhere: when the user signs this device out from another phone (`DELETE /v1/me/devices/:id`), the next request here gets `401 session_revoked` and a `signed_out` push arrives — drop the user tokens and continue as a guest.

### Buying an eSIM

1. `GET /v1/catalog/locations/TR` → packages; `GET /v1/catalog/packages/:id` → details.
2. Optional: `POST /v1/orders/quote` with the same body → the money/coins split, `levelStep` / `giftCoins` (what the order will earn) and the friend's `esimSupported` for the checkout screen.
3. Pay from the balance: `POST /v1/orders` `{ packageId, days?, coins?, gift? | alsoGift? }` with `Idempotency-Key` → **202** `{ order: { status: "pending" }, pollAfterMs: 2000 }`. The price is debited from the balance immediately. Or pay by card: `POST /v1/payments { order: { …the same body… } }` (§3 **Card payments**), then continue with the order from `Payment.order.orderId`.
4. Poll `GET /v1/orders/:id` every `pollAfterMs` (or wait for the `order_done` push). `status` becomes `done` (→ `esimId`) or `failed_refunded` (money is back, `failedReason` explains).
5. `GET /v1/esims/:id` → `install` block: `lpaString` for a QR code, `smdpAddress` + `activationCode` for manual entry, `appleUniversalLink` for iOS 17.4+ one tap. Show `warnings` and `installBefore`.
6. Package days start at the first connection abroad (`activationRule: "first_connection"`); status moves `not_installed → installed → active → used_up | expired` from supplier webhooks. `POST /v1/esims/:id/refresh` forces a sync (once per 10 min).

### Top-up

`GET /v1/esims/:id/topups` → options (same `PackageCard` shape) or `reason` why none (`status`, `limit`, `not_supported`). `POST /v1/esims/:id/topups { packageId: <slug> }` with `Idempotency-Key` → **201** when applied synchronously, **202** `{ order.status: "processing" }` in the rare ambiguous case (poll `GET /v1/orders/:id`). Up to 9 top-ups per eSIM; `topup_failed` means the balance was refunded.

### Card payments (Stripe)

Card payments go through Stripe's `PaymentSheet` (iOS `StripePaymentSheet`, Android `com.stripe:stripe-android`): cards, Apple Pay, Google Pay, Link and the customer's saved cards. `GET /v1/wallet` → `methods: [{ provider: "stripe", kind: "card" }]`; `GET /v1/meta` → `payments.stripe` = `{ publishableKey, merchantDisplayName, merchantCountryCode, mode, checkoutMinCents }` (`null` while card payments are switched off — hide card payment then). Set `StripeAPI.defaultPublishableKey` / `PaymentConfiguration.init` from `publishableKey`; `mode: "test"` means a sandbox: only Stripe's test cards work (e.g. `4242 4242 4242 4242`).

Two kinds of payment, one flow:

- **Top-up** — `POST /v1/payments { amountCents }` (within `wallet.limits`, `$1–$500`) puts money on the balance. Coming from a purchase that failed with `402 insufficient_balance`, prefill `details.needCents` and return to the purchase once the payment is `credited`.
- **Checkout** — `POST /v1/payments { order: { packageId, days?, expectedPriceCents, coins?, gift? | alsoGift? } }` pays an order directly. The card is charged the money part (`POST /v1/orders/quote` → `cashCents`, at least `checkoutMinCents`; when coins cover everything use `POST /v1/orders`). `amountCents` is left out.

Steps:

1. **Create** — `POST /v1/payments` with `Idempotency-Key` (new key per attempt) → **201** `Payment` with `stripe`: `{ publishableKey, paymentIntentClientSecret, customerId, customerSessionClientSecret, merchantDisplayName, merchantCountryCode, mode }`.
2. **Sheet** — `PaymentSheet(paymentIntentClientSecret, configuration)` with `configuration.merchantDisplayName`, `customer = CustomerConfiguration(id: customerId, customerSessionClientSecret: …)` (saved cards, «Сохранить карту»), Apple Pay `merchantId` (the app's merchant identifier) + `merchantCountryCode`, Google Pay `countryCode = merchantCountryCode`, `currencyCode = "USD"`, `returnURL = "waysim://stripe-redirect"` (3-D Secure / bank apps return here). Present it.
3. **Result** — `completed`: show "Оплата обрабатывается" and poll `GET /v1/payments/:id` every 2 s (the webhook usually lands within a second; the backend also asks Stripe itself) until `credited`. `canceled`: the payment stays open until `expiresAt` (30 min) — the user can open the sheet again with a replay of the same `POST` (same key → **200** with fresh `stripe` secrets). `failed`: the sheet shows the decline; let the user try another card in the same sheet.
4. **Done** — top-up: `credited` "Зачислено" (+ `payment_credited` push). Checkout: `credited` and then `order.orderId` (usually in the same poll) → follow the order with `GET /v1/orders/:id` as after `POST /v1/orders`; `order.giftOrderId` is the friend's order of an `alsoGift` checkout. If `order.error` is set instead (the price changed, the package is gone, the coins were spent meanwhile …), the order was not placed and the money is on the balance — say so ("Деньги на балансе") and offer the checkout again (+ `payment_credited` push).
5. **Other endings** — `confirming`: a slower method (bank debit) is still processing — keep polling, the app may be closed (`GET /v1/wallet` → `pendingPayment`). `expired`: nothing was paid within 30 minutes (the PaymentIntent is cancelled at Stripe) → start again. `review_late` / `review_underpaid` / `review_overpaid`: money arrived for a payment we had already closed — "Платёж на проверке, поддержка зачислит вручную". `refunded` / `disputed`: shown in the history.

`Payment.method` = `{ type, brand, last4, wallet }` once paid (e.g. `visa`, `4242`, `apple_pay`) for the history row. An admin can send money back to the card: the balance goes down by the amount (`LedgerEntry.kind: "card_refund"`) or, for an order refund, the money never reaches the balance; `Payment.refundedCents` shows what went back.

Errors: `payment_amount_out_of_range` (422, `details.minCents/maxCents`: `wallet.limits` for a top-up, `checkoutMinCents` / `PAYMENT_MAX` for a checkout), `price_changed` (409, checkout: the price the user saw is not the current one — nothing is charged), `validation` (both `amountCents` and `order`, or coins cover the whole order: `fields: ["order.coins"]`), the `POST /v1/orders` errors for the `order` body (`not_friends`, `package_unavailable`, …), `payment_provider_unavailable` (503, retry later).

`POST /v1/me/delete { confirm: true }` anonymises the account, forfeits the balance and signs out all devices (not-installed eSIMs are cancelled, installed ones keep working until they expire).

## 4. Endpoint reference

### GET /v1/meta

Public. `{ minAppVersion, maintenance, supportedLocales: ["en","zh","ru","es","fr"], defaultLocale, contacts, supportEmail, payments: { iosAppStoreOnly, stripe }, legal: { terms, refund, acceptable_use, privacy, pre_purchase, esim_guide, in_app_texts }, legalDocuments: [{ key, slug, title, url }], serverTime }`. `legal` holds the public page URLs (`https://waysim.co/terms`, `…/refund`, `…/fair-use`, `…/privacy`, `…/pre-purchase`, `…/esim-guide`, `…/in-app-texts`); the in-app Settings → Legal section shows Terms of Service · Refund & Replacement Policy · Acceptable Use & Fair Use Policy · Privacy Policy; `legalDocuments` lists only the documents the admin has written, with titles in the request language (`?locale=` → `Accept-Language` → `en`) — show those in «Подробнее» and open `url` in the browser, or render the Markdown from `GET /v1/legal/:doc` in-app.

`payments.stripe` = `{ publishableKey, merchantDisplayName, merchantCountryCode, mode: "test" | "live", checkoutMinCents }` or `null` while card payments are off (§3 **Card payments**). `payments.iosAppStoreOnly` is always `false` (the rule was removed 2026-12-22; kept for older builds): every platform shows all payment methods.

`contacts` = `{ website, email, telegram, instagram, youtube }`, each **ContactLink** `{ label, url }` or `null` when the admin left it empty (website and e-mail are always set):

```json
"contacts": {
  "website": { "label": "waysim.co", "url": "https://waysim.co" },
  "email": { "label": "support@waysim.co", "url": "mailto:support@waysim.co" },
  "telegram": { "label": "@waysim_support", "url": "https://t.me/waysim_support" },
  "instagram": null,
  "youtube": { "label": "@waysim", "url": "https://www.youtube.com/@waysim" }
}
```

Show `label`, open `url` (Telegram/Instagram/YouTube links open the installed app). `supportEmail` is the same address as `contacts.email.label`, kept for older builds. `meta` is read at every app start, so a change in the admin shows up on the next start.

### GET /v1/legal

Public. The Waysim documents that have content, in the request language (`?locale=` → `Accept-Language` → `en`; texts exist in `en` and `ru`, every other language — or an empty Russian text — falls back to English with `fallback: true`). `{ locale, documents: [{ key, slug, title, updatedAt, locale, fallback }] }`. Keys → slugs in display order: `terms` → `terms`, `refund` → `refund`, `acceptable_use` → `fair-use`, `privacy` → `privacy`, `pre_purchase` → `pre-purchase`, `esim_guide` → `esim-guide`, `in_app_texts` → `in-app-texts`.

### GET /v1/legal/:doc

Public. `:doc` is a key or a slug. `{ key, slug, locale, fallback, title, body, updatedAt, availableLocales }` — `body` is Markdown (GFM: headings, lists, links, tables; no raw HTML). Texts exist in English and Russian; any other language gets English with `fallback: true`. Render tables (privacy, refund, FAQ and in-app texts have them) and bold lead-ins. `404 not_found` for unknown documents or one without English text. The old slug `acceptable-use` still resolves. The same texts are served as pages at `https://waysim.co/<locale>/<slug>` (`https://waysim.co/<slug>` redirects by language; the URLs in `meta.legal`).

### GET /v1/health

Public. Liveness + dependency status (`{ status: "ok", info: { database, redis, rabbitmq, memory_heap } }`).

### GET /v1/health/live

Public. `{ status: "ok" }` when the process is up.

### POST /v1/devices

Public. Registers or refreshes the install (idempotent by `installId`).

```json
{
  "installId": "uuid-kept-forever",
  "platform": "ios",
  "model": "iPhone 15",
  "osVersion": "18.0",
  "appVersion": "1.0.0 (12)",
  "locale": "ru-RU",
  "timezone": "Asia/Ashgabat",
  "isEmulator": false,
  "isRooted": false,
  "esimSupported": true
}
```

→ `{ "device": Device, "deviceToken": "<jwt 30d>", "signedIn": true, "user": Me | {} | null }`.

`signedIn` — this install is attached to an active account. `user` is the full `Me` only when the request carries that account's access token issued for this device (`Authorization: Bearer <accessToken>`, an expired one does not count); otherwise `null` (while the server's transition switch `DEVICES_LEGACY_USER_STUB` is on, a signed-in device gets an empty `{}` instead, for older app builds). Send `X-Firebase-AppCheck`. `esimSupported` (optional) — whether this phone supports eSIM (iOS: `CTCellularPlanProvisioning.supportsCellularPlan`, Android: `EuiccManager.isEnabled`); friends see it before buying a gift. Leave it out when unknown — a stored value is kept.

### PUT /v1/devices/me

Device. Updates `locale`, `appVersion`, `osVersion`, `model`, `timezone`, `esimSupported` → `Device`.

### PUT /v1/devices/me/push-token

Device. `{ "token": "<fcm token>" }` → `204`. The same token is removed from any other device.

### DELETE /v1/devices/me/push-token

Device. → `204`.

### POST /v1/auth/otp/request

Device + `X-Firebase-AppCheck`. `{ "email": "anna@example.com", "adultConsent": true, "inviteCode": "A001248"? }` → `{ "resendAfterSeconds": 60, "ttlSeconds": 600 }`. Errors: `otp_cooldown` (429/400 with `retryAfterSeconds`), `otp_daily_limit` (429, 10 codes or 20 wrong codes per e-mail per 24 h, `retryAfterSeconds`), `invite_code_invalid` (422), `rate_limited`.

### POST /v1/auth/otp/verify

Device + `X-Firebase-AppCheck`. `{ "email": "...", "code": "123456" }` → `{ "user": Me, "tokens": { "accessToken", "refreshToken", "accessExpiresIn": 3600 }, "isNewUser": true }`. Errors: `otp_invalid`, `otp_expired`, `otp_too_many_attempts`, `otp_daily_limit` (429), `user_banned`.

### POST /v1/auth/refresh

Public + `X-Firebase-AppCheck`. `{ "refreshToken": "..." }` → `{ "accessToken", "refreshToken", "accessExpiresIn" }` (new pair; the old refresh token is dead). `401 token_reused` → an already-rotated token was presented, the session is revoked; `401 session_revoked` → the session was signed out (another device, logout, ban). Either way: sign in again.

### POST /v1/auth/logout

User. `{ "refreshToken"? }` → `{ "deviceToken": "<fresh guest token>" }`; detaches the device and drops its push token from the user.

### GET /v1/me

User. → `Me`.

### PATCH /v1/me

User. `{ "name"?, "locale"?: "ru", "notifications"?: { "esim": true, "marketing": false, "support": true } }` → `Me`.

### GET /v1/me/devices

User. → `Device[]` of all signed-in devices (`current: true` marks this one).

### DELETE /v1/me/devices/:id

User. Signs out another device → `204` (`409 conflict` for this device — use logout). Its access token is refused from the next request on (`401 session_revoked`), its refresh token is dead, it gets a `signed_out` push and stays registered as a guest device.

### POST /v1/me/avatar

User. `multipart/form-data` with `file` — PNG, JPEG or WebP, up to 2 MB, at least 64×64 px (crop to a square in the app; 10 uploads per hour) → `Me` with the new `avatarUrl`. The photo is visible to friends and to people who search the user's id. `422 validation` for another format, size or a broken image.

### DELETE /v1/me/avatar

User. → `Me` (`avatarUrl: null`; show the initial on a colored circle).

### POST /v1/me/delete

User. `{ "confirm": true }` → `204`. Irreversible.

### GET /v1/catalog/home

Device. Home screen — banners uploaded in the admin, then localized destinations (countries alphabetically, regions by size):

```json
{
  "banners": [
    {
      "id": "01a1…",
      "imageUrl": "https://api.waysim.co/uploads/banners/01a1….png",
      "width": 1200,
      "height": 1200,
      "link": "waysim://how-it-works"
    },
    {
      "id": "01a2…",
      "imageUrl": "https://api.waysim.co/uploads/banners/01a2….webp",
      "width": 1200,
      "height": 1200,
      "link": "https://waysim.co/promo"
    }
  ],
  "local": [
    {
      "code": "TR",
      "name": "Турция",
      "fromCents": 99,
      "fromFormatted": "$0.99",
      "packagesCount": 30
    }
  ],
  "regional": [
    {
      "code": "eu-42",
      "name": "Европа",
      "countriesCount": 41,
      "fromCents": 249,
      "fromFormatted": "$2.49",
      "packagesCount": 12
    }
  ]
}
```

Banners: a swipeable carousel in display order (auto-advance every 5 s, pause on touch); hide the block when the array is empty. Each banner is one finished picture in the request language (`Accept-Language`; English when the admin uploaded none for it — PNG/JPEG/WebP, all texts already drawn into it, no overlay needed; refetch after the user switches the app language) — show it as a rounded card with `BoxFit.cover`, using `width`/`height` for the aspect ratio before it loads (the admin recommends square pictures). `link` is what a tap opens: `waysim://…` → navigate in the app (same values as push deep links), `https://…` → open in the browser, `null` → not tappable. A banner leading to the referral screen is omitted while the referral program is disabled. Destinations are cached 60 s per language; banners are live.

### GET /v1/catalog/search

Device. `?q=tur` → `{ "countries": HomeLocation[], "regions": HomeLocation[] }`; matches every language, the supplier's English name and ISO codes, diacritics-insensitive.

### GET /v1/catalog/locations/:code

Device. `TR` or `eu-42` → `{ "location": { code, kind, name, countriesCount, countries: [{code,name}] }, "limited": PackageCard[], "unlimited": PackageCard[], "perDay": { "minDays": 1, "maxDays": 30 } }`.

### GET /v1/catalog/packages/:id

Device. By id or slug (`TR_1_7`) → `PackageDetail`.

### POST /v1/orders/quote

User. Same body as `POST /v1/orders` (no `Idempotency-Key`, nothing is charged) →

```json
{
  "amountCents": 2000,
  "amountFormatted": "$20.00",
  "coinsSpent": 10,
  "coinsCents": 300,
  "cashCents": 1700,
  "cashFormatted": "$17.00",
  "coinBalance": 12,
  "balanceCents": 2500,
  "enoughBalance": true,
  "coinsCoverAll": false,
  "items": [
    { "kind": "purchase", "amountCents": 1000, "coinsSpent": 10, "coinsCents": 300, "cashCents": 700, "to": null, "esimSupported": null, "levelStep": false, "giftCoins": 0, "tooCheap": false },
    { "kind": "gift", "amountCents": 1000, "coinsSpent": 0, "coinsCents": 0, "cashCents": 1000, "to": Person, "esimSupported": true, "levelStep": true, "giftCoins": 2, "tooCheap": false }
  ]
}
```

`coins` asks for up to that many coins; the answer is what will really be used (never more than the balance or the price). `levelStep` / `giftCoins` — what the item earns once installed (both off when it is paid with coins); `tooCheap` — below `rules.levelMinCents`, «не засчитывается в уровень». `esimSupported: false` for a gift → warn before paying. Errors as in `POST /v1/orders` (`not_friends`, `validation` with `fields: ["coins"]` while the program is off).

### POST /v1/orders

User + `Idempotency-Key` + `X-Firebase-AppCheck`. `{ "packageId": "<id|slug>", "days"?: 7, "expectedPriceCents"?: 349, "coins"?: 10, "gift"?: { "to": "A001249", "wrap"?: "blue", "message"?: "Хорошей поездки!" }, "alsoGift"?: { … } }` (`days` required for per-day plans, 1–30; `expectedPriceCents` = the total the user saw, `days` and both eSIMs of `alsoGift` included, before coins; `coins` — Way Coin to spend, the rest is taken from the balance; `gift` — the eSIM is for this friend; `alsoGift` — one for me and one for the friend, one payment; `wrap` is `[a-z0-9_-]{1,32}`, `message` ≤ 140 chars) → **202** `{ "order": Order, "giftOrder": Order | null, "pollAfterMs": 2000 }` (`giftOrder` = the friend's order of an `alsoGift`); replay of the same key → **200**. Errors: `price_changed` (409, `details: { expectedPriceCents, newPriceCents }`, nothing charged), `insufficient_balance` (402, `details.needCents`), `package_unavailable` (409), `not_friends` (409, the gift receiver is not an accepted friend), `validation`.

### GET /v1/orders

User. `?cursor&limit&kind=all|purchase|topup|grant|gift` → `Page<Order>` newest first (gifts I bought included).

### GET /v1/orders/:id

User. → `Order`.

### GET /v1/esims

User. `?tab=current|archive&cursor` → `Page<EsimCard>`; `current` = not installed / installed / active / suspended.

### GET /v1/esims/:id

User. → `EsimDetail` (card + `install`, `device`, `topup`, `warnings`, `orders`).

### POST /v1/esims/:id/refresh

User. Pulls status and usage from the supplier → `EsimDetail` (`refreshThrottled: true` when called within 10 minutes of the previous refresh; never fails because of the supplier).

### GET /v1/esims/:id/topups

User. → `{ "options": PackageCard[], "reason": null | "status" | "limit" | "not_supported" }`.

### POST /v1/esims/:id/topups

User + `Idempotency-Key` + `X-Firebase-AppCheck`. `{ "packageId": "TR_3_15", "expectedPriceCents"?: 499 }` → **201** `{ order: Order(status: done), pollAfterMs }` or **202** when pending. Errors: `price_changed` (409, `details.newPriceCents`, nothing charged), `topup_unavailable` (409, `details.reason`), `topup_failed` (409, refunded), `insufficient_balance`.

### GET /v1/wallet

User. `{ balanceCents, balanceFormatted, limits: { minCents: 100, maxCents: 50000 }, methods: [ { provider, kind, title, enabled } ], pendingPayment: { id, provider, status, amountCents, amountFormatted, checkoutUrl, expiresAt } | null }` — `pendingPayment` is the latest `pending` card payment still before `expiresAt`, or a `confirming` one; open it with `GET /v1/payments/:id`.

### GET /v1/wallet/ledger

User. `?cursor&limit` → `Page<LedgerEntry>` (`kind`: purchase, topup, referral_bonus, refund, adjustment, reward, grant, card_refund; `amountFormatted` is signed).

### GET /v1/payments/methods

User. → `PaymentMethod[]` (same as `wallet.methods`).

### POST /v1/payments

User + `Idempotency-Key` + `X-Firebase-AppCheck`. A top-up `{ "amountCents": 2000 }` or a checkout `{ "order": { "packageId": "TR_3_30", "expectedPriceCents": 1000, "coins"?: 0, "gift"?: { … } | "alsoGift"?: { … } } }` (`provider` defaults to `stripe`, the only method) → **201** `Payment` with `stripe` (a replay with the same key → **200**, with fresh `stripe` secrets while the payment is still open). Errors: `payment_amount_out_of_range` (422, `details.minCents/maxCents`), `price_changed` (409), `validation`, the `POST /v1/orders` errors for `order`, `payment_provider_unavailable` (503).

```json
{
  "id": "01a125bb-c253-7672-be0a-bd2fcb9113e1",
  "publicNo": 58012,
  "provider": "stripe",
  "purpose": "order",
  "status": "pending",
  "amountCents": 1000,
  "amountFormatted": "$10.00",
  "creditedCents": null,
  "checkoutUrl": null,
  "returnUrl": "waysim://payment/01a125bb-c253-7672-be0a-bd2fcb9113e1",
  "stripe": {
    "publishableKey": "pk_test_…",
    "paymentIntentClientSecret": "pi_3Q…_secret_…",
    "customerId": "cus_R…",
    "customerSessionClientSecret": "cuss_secret_…",
    "merchantDisplayName": "Waysim",
    "merchantCountryCode": "US",
    "mode": "test"
  },
  "method": null,
  "order": { "orderId": null, "giftOrderId": null, "error": null },
  "refundedCents": 0,
  "expiresAt": "2026-12-22T12:30:40.494Z",
  "creditedAt": null,
  "createdAt": "2026-12-22T12:00:40.120Z"
}
```

### GET /v1/payments

User. `?cursor` → `Page<Payment>`.

### GET /v1/payments/:id

User. `:id` = uuid or payment number (`publicNo`) → `Payment` (`status`: pending, confirming, credited, review_underpaid, review_overpaid, review_late, expired, cancelled, refunded, disputed; `checkoutUrl` is `null` once finished). For an open payment the backend asks Stripe first (at most every 10 s), and a paid checkout whose order is not placed yet gets it placed, so poll this after the sheet. `stripe` is always `null` here.

### GET /v1/referral

User. → `{ code, link, enabled, bonusCents, bonusFormatted, accrual: "after_first_topup" | "after_first_purchase", minPurchaseCents, minPurchaseFormatted, rulesText, reward: "coins" | "cash", coins: { inviter, invitee, minPurchaseCents, perYear } | null, stats: { invited, pending, credited, earnedCents, earnedFormatted, earnedCoins } }`. `reward: "coins"` while Way Coin is on (§3 **Referral**).

### GET /v1/referral/invitations

User. `?cursor` → `Page<{ id, email (masked), status: pending|credited|rejected, nickname, avatarUrl, hasEsim, coins, bonusCents, registeredAt, creditedAt }>` — `hasEsim` «Первая eSIM есть» (installed an eSIM of their own), `coins` I got for this friend.

### GET /v1/referral/codes/:code

Device. → `{ "valid": true, "code": "A001248" }` — validate before requesting the OTP.

### GET /v1/rewards

User. → `RewardsSummary` — everything for the «Достижения» screen:

```json
{
  "enabled": true,
  "coins": { "balance": 7, "valueCents": 210, "valueFormatted": "$2.10" },
  "level": { "level": 3, "name": "Путешественник", "count": 4, "next": 4, "nextName": "Штурман", "nextNeed": 7, "left": 3, "top": false },
  "season": { "startedAt": "2026-03-14T09:12:40.000Z", "endsAt": "2027-03-14T09:12:40.000Z", "daysLeft": 82 },
  "levels": [{ "level": 2, "name": "Турист", "need": 2, "coins": 1, "reached": true, "reachedAt": "2026-05-01T10:00:00.000Z" }],
  "rules": { "coinCents": 30, "levelMinCents": 500, "giftCoins": 2, "giftMinCents": 1000, "refInviterCoins": 3, "refInviteeCoins": 2, "refMinCents": 1000, "refPerYear": 10, "countryCoins": 2, "countryMinCents": 500, "coinOrderEarns": false },
  "tickets": { "count": 5, "latest": [Ticket] },
  "invitation": { "by": Person, "status": "credited", "coins": 2, "minCents": 1000 },
  "unseenEvents": 1
}
```

`levels` = levels 1…10 (level 1 needs 0 and gives nothing). `invitation` is set when this user came with an invite code.

### GET /v1/rewards/tickets

User. `?cursor&limit` (≤ 100) → `{ items: Ticket[], nextCursor, stats: { trips, daysOnline, dataBytes, unlimited } }` newest first; `daysOnline` = the sum of the packages' days, `unlimited` = tickets of unlimited plans (not in `dataBytes`).

### GET /v1/rewards/coins

User. `?cursor&limit` (≤ 100) → `Page<CoinEntry>` newest first.

### GET /v1/rewards/events

User. → `RewardEvent[]` not yet acknowledged, oldest first (at most 20; acknowledge them to get the next ones).

### POST /v1/rewards/events/ack

User. `{ "ids": ["…"] }` (≤ 50) → `{ "acknowledged": 1 }`.

### GET /v1/friends

User. → `{ friends: Friend[], incoming: FriendCard[], outgoing: FriendCard[] }` — friends by nickname, requests newest first.

### GET /v1/friends/search

User. `?id=A001249` (exact, any case; 20 per minute) → `Person + { relation: none|outgoing|incoming|friends|self }`; `404` for unknown, inactive or blocked ids.

### POST /v1/friends/requests

User. `{ "id": "A001249" }` (30 per hour) → `Person + relation` (`outgoing`, or `friends` when they had asked you). Errors: `404`, `friend_limit` (409, 500 friends / 50 open requests), `friend_blocked` (409).

### POST /v1/friends/requests/:id/accept

User. `:id` = the requester's public id → `Person + { relation: "friends" }`.

### POST /v1/friends/requests/:id/decline

User. Declines a request to me or cancels mine → `204`.

### GET /v1/friends/blocked

User. → `Person[]` I blocked.

### GET /v1/friends/:id

User. → `FriendProfile` = `Friend + { gifts: Gift[] }` (gifts between you, newest first). `404` unless you are friends.

### DELETE /v1/friends/:id

User. Removes the friend (or a request either way) → `204`.

### POST /v1/friends/:id/block

User. → `204`. Removes the friendship and any request; neither can find or ask the other.

### DELETE /v1/friends/:id/block

User. → `204`.

### GET /v1/gifts

User. `?box=sent|received|all&cursor&limit` → `Page<Gift>` newest first. A received gift shows up once its eSIM is ready (`pending`) and stays when installed.

### GET /v1/gifts/:id

User. → `Gift`.

### POST /v1/gifts/:id/open

User (receiver). Marks the box opened (`openedAt`) → `Gift`. Idempotent.

### GET /v1/support/thread

User. → `{ id, status: open|closed, unread, lastMessageAt, messages: SupportMessage[] (last 50, oldest first), supportEmail, pollIntervalMs: 5000 }`.

### GET /v1/support/messages

User. `?after=<messageId>&limit=50` → `{ items: SupportMessage[], nextAfter, unread, status }` — only messages newer than `after` (ids are time-ordered).

### POST /v1/support/messages

User. `{ "text": "…" }` (1–2000 chars, 20 per 10 min) → **201** `SupportMessage`. A closed thread reopens.

### POST /v1/support/read

User. `{ "upToMessageId"?: "…" }` → `{ "unread": 0 }`.

### POST /v1/notifications/opened

Device. `{ "deliveryId"?: "…", "broadcastId"?: "…" }` → `{ "ok": true }` — call when a push is tapped.

## 5. Data types

**Me** `{ id: "A001248", email, name, avatarUrl | null, status: active|guest|banned, balanceCents, balanceFormatted, locale, notifications: { esim, marketing, support }, support: { unread }, referral: { code, link }, rewards: { enabled, level, levelName, coinBalance }, createdAt }`

**Device** `{ id, platform, model, osVersion, appVersion, locale, lastSeenAt, current, hasPushToken, esimSupported | null }`

**HomeLocation** `{ code, name, fromCents, fromFormatted, packagesCount, countriesCount? }`

**Banner** `{ id, imageUrl, width, height, link: string | null }` — one ready-made picture in the request language; `link` is a `waysim://` deep link, an `https://` URL or null.

**PackageCard** `{ id, slug, name, dataGb | null, dataBytes | null, unlimited, perDay, days | null, priceCents, priceFormatted, direction: { kind: country|region, code, name }, coverageCount, topUpAllowed }` — for per-day plans the price is per day.

**PackageDetail** = PackageCard + `{ details (localized text), coverage: [{ code, name }], network, speed, hotspot, activationRule: first_connection|install, installWithinDays, requiresIdentity, topUpAllowed, perDayOptions: { minDays, maxDays } | null }`

**Order** `{ id, publicNo, kind: purchase|topup|grant|gift, status: pending|processing|done|failed_refunded|refunded, title, slug, amountCents, amountFormatted, coinsSpent, coinsCents, cashCents, cashFormatted, esimId | null, gift: { to: Person | null, wrap, message, status } | null, failedReason | null, createdAt, doneAt }` — `amountCents` is the price, `cashCents` the part taken from the balance (`amountCents − coinsCents`); a `gift` order never has an `esimId` (the eSIM is the friend's).

**EsimCard** `{ id, title, status, usage: { usedBytes, totalBytes | null, remainingBytes | null, updatedAt }, daysLeft | null, expiresAt | null, installBefore | null, activationRule, deviceLabel | null, lastSyncedAt, package: { id, slug, directionKind, locationCode }, gift: { id, from: Person | null, wrap, message, openedAt } | null, createdAt }` — `gift`: a friend bought it for you («Подарок от …»).

**EsimDetail** = EsimCard + `{ install: { iccid, smdpAddress, activationCode, lpaString, qrCodeUrl, appleUniversalLink }, device: { eid, installedAt }, topup: { allowed, count, max: 9 }, warnings: ["keep_installed", "install_same_device", "disable_home_roaming"], orders: Order[], refreshThrottled? }`

**LedgerEntry** `{ id, kind, amountCents, amountFormatted, balanceAfterCents, title, note, refType, refId, createdAt }`

**Payment** `{ id, publicNo, provider: "stripe", purpose: "topup" | "order", status, amountCents, amountFormatted, creditedCents, checkoutUrl | null, returnUrl, stripe: StripeSheet | null, method: { type, brand, last4, wallet } | null, order: { orderId, giftOrderId, error: { code, message } | null } | null, refundedCents, expiresAt, creditedAt, createdAt }` — `amountCents` is what the card is charged; `order` only for `purpose: "order"`.

**StripeSheet** `{ publishableKey, paymentIntentClientSecret, customerId, customerSessionClientSecret, merchantDisplayName, merchantCountryCode, mode }` — everything `PaymentSheet` needs; only in the `POST /v1/payments` answer, never stored.

**SupportMessage** `{ id, sender: user|staff, staffName | null, text, createdAt }`

**Person** `{ id: "A001249", nickname, initial, avatarUrl | null, level }` — another user as friends see them (`nickname` = name or the public id; never the e-mail).

**FriendCard** = Person + `{ since }`; **Friend** = FriendCard + `{ esimSupported: boolean | null }`.

**Ticket** `{ id, esimId, title, coverage: { kind: country|region, code, name, countriesCount }, dataBytes | null, days | null, installedAt, giftFrom: Person | null }`

**CoinEntry** `{ id, kind, coins (signed), balanceAfter, title, friend: Person | null, level | null, countryCode | null, orderId | null, createdAt }`

**RewardEvent** `{ id, type, createdAt, … }` — `level_up { level, levelName, coins, count, coinBalance }`, `ticket_new { ticket, countryCoins }`, `gift_received { giftId, friend }`, `gift_installed { giftId, friend, coins, coinBalance }`, `season_reset { previousLevel, previousLevelName, previousCount, tickets, coinBalance }`.

**Gift** `{ id, direction: sent|received, status: pending|installed|failed|refunded, friend: Person | null, title, wrap, message, amountCents | null (sender only), coinsAwarded, esimId | null, openedAt, installedAt, createdAt }`

## 6. Enums

- eSIM status: `not_installed`, `installed`, `active`, `used_up`, `expired`, `suspended`, `cancelled`, `revoked`, `failed`
- Order kind: `purchase`, `topup`, `grant`, `gift`
- Order status: `pending`, `processing`, `done`, `failed_refunded`, `refunded` (an admin refund of a done order: the money is back on the balance, the coins paid are back as coins); `failedReason`: `supplier_balance`, `price_mismatch`, `allocation_timeout`, `max_attempts`, `package_missing`, `supplier_<code>`, `topup_*`
- Payment status: `pending`, `confirming`, `credited`, `review_underpaid`, `review_overpaid`, `review_late`, `expired`, `cancelled`, `refunded`, `disputed`
- Referral status: `pending`, `credited`, `rejected`
- Coin entry kind: `level`, `gift`, `referral_inviter`, `referral_invitee`, `country`, `spend` (paid for an order), `spend_return` (a failed or refunded order gave them back), `clawback` (a reward taken back after a refund), `refund_cover`, `adjustment` (by support)
- Gift status: `pending` (waiting to be installed), `installed`, `failed`, `refunded`
- Content locales: `en`, `zh`, `ru`, `es`, `fr`

## 7. Dev & testing aids (`DEV_ENDPOINTS_ENABLED=true` only)

- OTP is always `123456` in dev (`OTP_DEV_FIXED_CODE`); e-mails land in Mailpit.
- Postman: import `docs/postman/waysim-client-api.postman_collection.json` and the `waysim-local` environment (see `docs/postman/README.md`); the Collection Runner can replay the whole flow (device → OTP → catalog → top-up → order → eSIM → support).
- There is no way to add balance without paying: top up by card (Stripe test cards in a sandbox), or an admin adjusts the balance in the dashboard (user card → «Баланс», audited).
- `POST /v1/dev/fake-supplier/esims/:tranNo/state { esimStatus?, smdpStatus?, orderUsage?, eid? }` — simulate the supplier (`IN_USE` + `ENABLED` activates the eSIM; `orderUsage` emits a usage update).
- `POST /v1/dev/catalog/sync`, `POST /v1/dev/packages/publish { slugs }` — pull the catalog from the eSIM Access API into the database and publish products by slug.
- Fake supplier: orders allocate after ~3 s; slugs listed in `FAKE_SUPPLIER_FAIL_SLUGS` fail (refund), `FAKE_SUPPLIER_TIMEOUT_SLUGS` never allocate (refund after the deadline).
