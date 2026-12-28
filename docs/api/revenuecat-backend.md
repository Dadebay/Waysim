# RevenueCat: backend tarafında gerekenler

Uygulama artık Stripe yerine App Store / Google Play uygulama içi satın almasını
kullanıyor (RevenueCat üzerinden). Bakiye yüklemesi mağazadan alınır, eSIM her
zaman bakiyeden ödenir. **Bu webhook canlıya çıkmadan RevenueCat anahtarları
yayın derlemesine konmamalı:** mağaza parayı alır, bakiye artmaz.

## Ürünler

App Store Connect ve Google Play'de aynı kimliklerle, **consumable** (tüketilebilir):

| Ürün kimliği | Bakiyeye eklenecek |
|---|---|
| `waysim_topup_500` | 500 sent ($5) |
| `waysim_topup_1000` | 1000 sent ($10) |
| `waysim_topup_2000` | 2000 sent ($20) |
| `waysim_topup_5000` | 5000 sent ($50) |
| `waysim_topup_10000` | 10000 sent ($100) |

Ürünler RevenueCat'te de consumable olarak tanımlanmalı; yoksa Android'de aynı
paket ikinci kez alınamaz.

## Webhook

RevenueCat → Integrations → Webhooks. Adresi backend verir, örneğin
`POST /v1/webhooks/revenuecat`. RevenueCat, panelde yazılan gizli değeri
`Authorization` başlığında gönderir; eşleşmeyen istek `401` almalı.

- **`NON_RENEWING_PURCHASE`** (consumable satın alma): `event.app_user_id`
  kullanıcının açık numarasıdır (`A001248`). `event.product_id` yukarıdaki
  tablodan tutarı verir; tutarı istekteki fiyattan hesaplamayın.
- **Bir işlem bir kez yüklenir:** `event.transaction_id` üzerinde benzersiz kayıt
  tutun. RevenueCat aynı olayı birden çok kez gönderebilir (aynı `event.id`).
- **`CANCELLATION`** (iade; `price` eksi gelir): aynı `transaction_id` ile yüklenen
  tutarı bir kez geri alın. **`REFUND_REVERSED`** (App Store iadeyi geri aldı): tekrar ekleyin.
- **`event.environment = SANDBOX`** olaylarını canlı bakiyeye yüklemeyin.
- Bilinmeyen kullanıcı veya ürün: yükleme yapmayın, elle inceleme için kaydedin.
- Önce olayı kaydedip hızlıca `200` dönün. Başka yanıtta RevenueCat 5 kez daha
  dener (toplam yaklaşık 80 dakika), sonra bırakır; o olay panelden elle yollanır.
- Google Play'de `product_id` sonuna `:` ile ek gelebilir; `:` öncesini kullanın.
  Tek seferlik ürünler için belgede yazmıyor, ilk test satın almasında kontrol edin.

Yüklemeden sonra bugünkü `payment_credited` bildirimi gönderilmeli ve ödeme
`GET /v1/payments` listesinde `provider: "revenuecat"`, `purpose: "topup"`,
`status: "credited"` olarak görünmeli.

## Uygulamanın yaptığı

Satın almadan önce ve sonra `GET /v1/wallet` okur; `balanceCents` artınca
"Bakiye yüklendi" gösterir. Yaklaşık bir dakika içinde artmazsa "işleniyor" der.
Uygulama kendisi bakiye eklemez. `POST /v1/payments` ve Stripe alanlarını
kullanmaz.

Kaynak: [Webhooks](https://www.revenuecat.com/docs/integrations/webhooks), [olay türleri](https://www.revenuecat.com/docs/integrations/webhooks/event-types-and-fields).
