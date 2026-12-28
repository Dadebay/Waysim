// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Ana sayfa';

  @override
  String get tabMyEsim => 'eSIM’lerim';

  @override
  String get tabProfile => 'Profil';

  @override
  String greetingNamed(String name) {
    return 'Merhaba, $name!';
  }

  @override
  String get greeting => 'Merhaba!';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get searchHint => 'Nerede eSIM’e ihtiyacın var?';

  @override
  String get supportFabLabel => 'Destek';

  @override
  String get homeLocal => 'Yerel';

  @override
  String get homeRegional => 'Bölgesel';

  @override
  String priceFrom(String price) {
    return '$price itibarıyla';
  }

  @override
  String get myEsimTitle => 'eSIM’lerim';

  @override
  String get myEsimCurrent => 'Güncel';

  @override
  String get myEsimArchive => 'Arşiv';

  @override
  String get myEsimEmptyTitle => 'Henüz eSIM yok';

  @override
  String get myEsimEmptyBody =>
      'Seyahatin için bir paket al; yalnızca birkaç dakika sürer.';

  @override
  String get buyEsim => 'eSIM al';

  @override
  String get howEsimWorks => 'eSIM nasıl çalışır?';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGuestTitle => 'eSIM almak için giriş yap';

  @override
  String get profileGuestBody =>
      'Satın alımların, bakiyen ve eSIM’lerin hesabında saklanır.';

  @override
  String get signUp => 'Kaydol';

  @override
  String get settings => 'Ayarlar';

  @override
  String get more => 'Daha fazla';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get actionRetry => 'Yeniden dene';

  @override
  String get offlineBanner => 'Bağlantı yok';

  @override
  String get errorNetwork =>
      'İnternet bağlantısı yok. Ağını kontrol edip yeniden dene.';

  @override
  String get errorTimeout => 'İstek zaman aşımına uğradı. Lütfen yeniden dene.';

  @override
  String get errorServer =>
      'Bizim tarafımızda bir sorun oluştu. Lütfen daha sonra yeniden dene.';

  @override
  String get errorUnauthorized =>
      'Oturumunun süresi doldu. Lütfen yeniden giriş yap.';

  @override
  String get signedOutOnDevice =>
      'Bu cihazda oturumun kapatıldı. Lütfen yeniden giriş yap.';

  @override
  String get errorNotFound => 'Aradığını bulamadık.';

  @override
  String get errorUnknown => 'Bir sorun oluştu. Lütfen yeniden dene.';

  @override
  String get actionCopy => 'Kopyala';

  @override
  String get toastCopied => 'Kopyalandı';

  @override
  String get actionContinue => 'Devam et';

  @override
  String get actionCancel => 'İptal';

  @override
  String get actionClose => 'Kapat';

  @override
  String get actionGotIt => 'Anladım';

  @override
  String get actionLater => 'Sonra';

  @override
  String get actionPasteCode => 'Kodu yapıştır';

  @override
  String get settingsGallery => 'Tasarım galerisi (debug)';

  @override
  String unitGb(String value) {
    return '$value GB';
  }

  @override
  String unitMb(String value) {
    return '$value MB';
  }

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Sınırsız';

  @override
  String dailyAllowance(String size) {
    return 'Günde $size';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Sınırsız · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ülke',
      one: '$count ülke',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'eSIM nedir?';

  @override
  String get bannerEsimBody =>
      'Dijital SIM kart: dakikalar içinde hazır, plastik yok';

  @override
  String get bannerEsimAction => 'Nasıl çalışır →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Arkadaşını davet et, $reward kazan';
  }

  @override
  String get bannerInviteAction => 'Davet et →';

  @override
  String get bannerTravelTitle => 'Her seyahatte çevrimiçi';

  @override
  String get bannerTravelBody => 'Popüler yerler için yerel paketler';

  @override
  String get bannerTravelAction => 'Ülkeleri gör →';

  @override
  String get catalogEmpty => 'Henüz gidilecek yer yok';

  @override
  String get searchRecent => 'Son aramalar';

  @override
  String get searchClear => 'Temizle';

  @override
  String get searchCountries => 'Ülkeler';

  @override
  String get searchRegions => 'Bölgeler';

  @override
  String searchNoResults(String query) {
    return '“$query” için sonuç yok';
  }

  @override
  String get searchNoResultsHint =>
      '“Türkiye” veya “US” gibi bir ülke adı ya da kodu dene.';

  @override
  String get searchBack => 'Geri';

  @override
  String get compatSheetTitle => 'Telefonum eSIM destekliyor mu?';

  @override
  String get compatSheetIos =>
      'Waysim bu iPhone’un eSIM donanımını otomatik olarak doğrulayamıyor. Bazı bölgesel modeller iki fiziksel SIM kart kullanır; bu yüzden eSIM paketi bu telefonda çalışmayabilir.';

  @override
  String get compatSheetAndroid =>
      'Waysim bu cihazda eSIM olup olmadığını doğrulayamadı. Paket almadan önce üreticinin teknik özelliklerine bak.';

  @override
  String get compatUnverifiedRow => 'eSIM desteği doğrulanmadı';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro çoğu bölgede eSIM destekler';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro’nun A2341, A2406 ve A2407 modelleri eSIM destekler. Çin ana karası, Hong Kong ve Makao’da satılan A2408 modeli iki fiziksel SIM kart kullanır. iOS bu model numarasını Waysim ile paylaşmaz.';

  @override
  String get compatWarningTitle => 'Telefonun eSIM desteklemiyor olabilir';

  @override
  String get compatWarningBody =>
      'Bu paketi yine de alabilirsin, ancak eSIM desteği olmayan bir telefonda çalışmaz. Devam edilsin mi?';

  @override
  String get actionContinueAnyway => 'Yine de devam et';

  @override
  String get packagesUnlimited => 'Sınırsız';

  @override
  String get packagesLimited => 'Sınırlı';

  @override
  String get packagesChoose => 'Paket seç';

  @override
  String get esimActivatingNote =>
      'Bazı ülkelerde eSIM ancak oraya vardığında ve telefonun yerel bir ağ bulduğunda etkinleşir. O zamana kadar Ayarlar’da “Etkinleştiriliyor…” yazabilir. Bu normaldir: eSIM’i silme.';

  @override
  String get packagesEmpty => 'Bu kategoride paket yok';

  @override
  String get packageDetailsLink => 'Paket ayrıntıları';

  @override
  String buyFor(String price) {
    return '$price karşılığında al';
  }

  @override
  String get purchaseDisclaimer =>
      'Sipariş vererek cihazının eSIM uyumlu olduğunu ve bir operatöre kilitli olmadığını onaylarsın.';

  @override
  String get oneTimePurchase =>
      'Tek seferlik satın alma: abonelik veya otomatik yenileme yok.';

  @override
  String get detailCoverage => 'Kapsama';

  @override
  String get detailData => 'Veri';

  @override
  String detailDataFull(String size) {
    return 'Tam hızda $size';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Sınırsız, günde $size tam hızda';
  }

  @override
  String get detailValidity => 'Geçerlilik';

  @override
  String get detailValidityNote =>
      'eSIM’in gittiğin yerde bir ağa ilk bağlanmasıyla başlar';

  @override
  String get detailNetwork => 'Ağ';

  @override
  String get detailHotspot => 'Kişisel erişim noktası';

  @override
  String get detailTopUp => 'Paket ekleme';

  @override
  String get detailCalls => 'Arama ve SMS';

  @override
  String get detailInstall => 'Kurulum';

  @override
  String get detailAvailable => 'Var';

  @override
  String get detailUnavailable => 'Yok';

  @override
  String get detailDataOnly => 'Yalnızca veri';

  @override
  String get detailCallsIncluded => 'Dahil';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün içinde',
      one: '$count gün içinde',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Kapsanan ülkeler';

  @override
  String get confirmTitle => 'Satın almayı onayla';

  @override
  String get confirmPrice => 'Fiyat';

  @override
  String get confirmBalanceNow => 'Şu anki bakiye';

  @override
  String get confirmBalanceAfter => 'Satın alma sonrası bakiye';

  @override
  String get confirmConsent =>
      'eSIM’in hemen verilmesini istiyorum ve kurulduktan sonra satın almayı iptal edemeyeceğimi anlıyorum. Tek seferlik satın alma: abonelik veya otomatik yenileme yok.';

  @override
  String confirmPay(String price) {
    return '$price öde';
  }

  @override
  String get insufficientTitle => 'Bakiye yetersiz';

  @override
  String insufficientBody(String missing) {
    return 'Bu paketi almak için $missing daha gerekiyor.';
  }

  @override
  String insufficientAction(String amount) {
    return '$amount yükle';
  }

  @override
  String get orderPreparing => 'eSIM’in hazırlanıyor…';

  @override
  String get orderPreparingHint => 'Bu genellikle birkaç saniye sürer.';

  @override
  String get orderSlow =>
      'Bu, normalden uzun sürüyor. eSIM’in hazır olduğunda bildirim göndereceğiz.';

  @override
  String get orderFailedTitle => 'Sipariş tamamlanamadı';

  @override
  String get orderFailedBody => 'Ücret alındıysa para bakiyene iade edildi.';

  @override
  String orderPriceChanged(String price) {
    return 'Fiyat $price olarak değişti. Kontrol edip yeniden dene.';
  }

  @override
  String get orderBackToPlans => 'Paketlere dön';

  @override
  String get actionGoToMyEsim => 'eSIM’lerim’e git';

  @override
  String get esimReadyTitle => 'eSIM hazır!';

  @override
  String get esimReadyBody =>
      'Wi-Fi varken şimdi kur. Paketin günleri ancak gittiğin yerde bağlandığında sayılmaya başlar.';

  @override
  String get esimInstall => 'eSIM’i kur';

  @override
  String get maintenanceBanner =>
      'Satın alma ve bakiye yükleme geçici olarak durduruldu.';

  @override
  String get errorMaintenance =>
      'Satın alma geçici olarak durduruldu. Lütfen daha sonra yeniden dene.';

  @override
  String get errorPackageUnavailable => 'Bu paket artık mevcut değil.';

  @override
  String get errorOrderFailed =>
      'Sipariş tamamlanamadı. Ücret alındıysa para bakiyene iade edildi.';

  @override
  String get errorTooManyRequests => 'Çok fazla istek. Lütfen biraz bekle.';

  @override
  String get errorOtpDailyLimit =>
      'Bu e-posta için günlük giriş kodu sınırına ulaştın. Lütfen yarın yeniden dene.';

  @override
  String get errorAppCheckFailed =>
      'Uygulamanın bu kopyasını doğrulayamadık. Waysim’i güncelle veya daha sonra yeniden dene.';

  @override
  String get errorBoundToOtherDevice => 'Bu eSIM zaten başka bir cihaza bağlı.';

  @override
  String get agoJustNow => 'az önce';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk önce',
      one: '$count dk önce',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa önce',
      one: '$count sa önce',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '$count gün önce',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Bakiye';

  @override
  String get statusProvisioning => 'İşleniyor';

  @override
  String get statusNotInstalled => 'Kurulmadı';

  @override
  String get statusInstalled => 'Kuruldu';

  @override
  String get statusActive => 'Etkin';

  @override
  String get statusUsedUp => 'Tükendi';

  @override
  String get statusExpired => 'Süresi doldu';

  @override
  String get statusFailedRefunded => 'Başarısız, iade edildi';

  @override
  String get myEsimArchiveEmpty => 'Arşiv boş';

  @override
  String esimLeftOf(String left, String total) {
    return '$left / $total kaldı';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaldı',
      one: '$count gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Son kurulum: $date';
  }

  @override
  String get esimValidityFromFirst => 'Geçerlilik ilk bağlantıda başlar';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Güncellendi: $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Güncellendi: $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ülke',
      one: '$count ülke',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Kur';

  @override
  String get howTitle => 'eSIM nasıl çalışır?';

  @override
  String get howStep1Title => 'Paket seç';

  @override
  String get howStep1Body =>
      'Gideceğin yeri bul, ihtiyacın olan veri miktarını ve gün sayısını seç.';

  @override
  String get howStep2Title => 'Paketi öde';

  @override
  String get howStep2Body => 'Kartla veya bakiyenle tek dokunuşta öde.';

  @override
  String get howStep3Title => 'Yola çıkmadan kur';

  @override
  String get howStep3Body =>
      'Wi-Fi varken QR kodunu tara veya tek dokunuşla kur. Sonrasında eSIM’i silme.';

  @override
  String get howStep4Title => 'İndiğinde aç';

  @override
  String get howStep4Body =>
      'Mobil veri için Waysim eSIM’ini seç ve veri dolaşımını aç.';

  @override
  String get esimDetailTitle => 'eSIM ayrıntıları';

  @override
  String get installOneTap => 'Tek dokunuşla kur';

  @override
  String installOneTapNote(String date) {
    return 'iOS 17.4 veya üzeri iPhone için · Son kurulum: $date';
  }

  @override
  String get installByQr => 'QR kodla kur';

  @override
  String get installQrNote =>
      'QR kodunu seyahatte kullanacağın telefonun kamerasıyla tara: bu ekranı başka bir cihazda aç veya kodu yazdır.';

  @override
  String get installQrRetryNote =>
      'Kurulum, geçersiz kod mesajı olmadan başarısız olursa 5 dakika bekleyip bir kez daha dene. Kod artık geçerli değilse destek ekibinden yenisini iste.';

  @override
  String get installArrivalNote =>
      'eSIM, gideceğin yere vardığında ve telefonun yerel bir ağ bulduğunda bağlanır.';

  @override
  String get installStuckNote =>
      'Kurulum “Bağlanıyor” ekranında mı kaldı? Kapatıp Ayarlar → Hücresel’e bak. eSIM oradaysa silme. iPhone kodun artık geçerli olmadığını söylüyorsa aynı kodu yeniden deneme, destek ekibinden yenisini iste.';

  @override
  String get installAlreadyIssued =>
      'Bu eSIM zaten kurulu veya etkin olarak işaretli. Ayarlar → Hücresel’e bak. Orada yoksa kodu kullanılmış olabilir; destek ekibinden yenisini iste. Telefonunda bulunan bir eSIM’i silme.';

  @override
  String get installLinkFailed =>
      'Kurulum açılamadı. Aşağıdaki QR kodu veya elle kurulumu kullan.';

  @override
  String get installManual => 'Elle kurulum';

  @override
  String get esimSmdp => 'SM-DP+ adresi';

  @override
  String get esimActivationCode => 'Etkinleştirme kodu';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Tam etkinleştirme kodu';

  @override
  String get esimFullActivationCodeHint =>
      'Samsung/Android’de eSIM ekle → QR kodu tara → Etkinleştirme kodunu elle gir’i seç, ardından yukarıdaki LPA:1\$ ile başlayan kodun tamamını yapıştır. Menü adları telefona göre değişebilir.';

  @override
  String get installManualIosHint =>
      'iPhone’da Ayarlar → Hücresel → eSIM Ekle → QR Kodu Kullan → Ayrıntıları Elle Gir’i aç. Yukarıdaki SM-DP+ adresini ve etkinleştirme kodunu yapıştır, onay kodunu boş bırak.';

  @override
  String get esimKeepWarning =>
      'Paket etkinken eSIM’i telefonundan silme. Yalnızca aynı telefona yeniden kurabilirsin.';

  @override
  String get esimRoamingWarning =>
      'Kendi operatörünün dolaşım ücretlerinden kaçınmak için ana SIM’inde veri dolaşımını kapat.';

  @override
  String get instructionsTitle => 'Talimatlar';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Wi-Fi’a bağlan.';

  @override
  String get iosStep2 => 'Ayarlar → Hücresel → eSIM Ekle’yi aç.';

  @override
  String get iosStep3 => '“QR Kodu Kullan” veya “Ayrıntıları Elle Gir”i seç.';

  @override
  String get iosStep4 =>
      'Hatta “Waysim” adını ver. Aramalar ve iMessage için ana numaranı kullanmaya devam et.';

  @override
  String get iosStep5 =>
      'İndiğinde Waysim hattını ve Veri Dolaşımı’nı aç, hücresel veri için bu hattı seç.';

  @override
  String get androidStep1 => 'Wi-Fi’a bağlan.';

  @override
  String get androidStep2 =>
      'Ayarlar’da SIM yöneticisi veya SIM’ler bölümünü bul, eSIM ekle’yi seç (menü adları telefona göre değişir).';

  @override
  String get androidStep3 =>
      '“QR kodu tara”yı seç. Tarayamıyorsan tarayıcının altındaki elle giriş seçeneğine dokun ve yukarıdaki tam etkinleştirme kodunu yapıştır.';

  @override
  String get androidStep4 =>
      'Hatta “Waysim” adını ver, aramalar için ana SIM’ini kullanmaya devam et.';

  @override
  String get androidStep5 =>
      'İndiğinde Waysim hattını ve Veri dolaşımını aç, mobil veri için bu hattı kullan.';

  @override
  String get usageTitle => 'Veri kullanımı';

  @override
  String get usageUnlimitedNote =>
      'Sınırsız paket: kullanım operatör tarafından gösterilir';

  @override
  String get topUpPackage => 'Pakete ekleme yap';

  @override
  String get topUpPlansTitle => 'Veri ekle';

  @override
  String get topUpPlansSubtitle => 'Bu eSIM’e eklenecek paketi seç';

  @override
  String get topUpPlansEmpty => 'Bu eSIM için ek paket yok.';

  @override
  String get topUpAddedTitle => 'Paket eklendi';

  @override
  String get topUpAddedBody => 'Yeni veri ve günler artık eSIM’inde.';

  @override
  String get loginTitle => 'Giriş yap veya kaydol';

  @override
  String get loginBody =>
      'E-postana 6 haneli bir kod göndereceğiz. Şifre gerekmez.';

  @override
  String get emailLabel => 'E-posta';

  @override
  String get emailHint => 'isim@example.com';

  @override
  String get demoAccounts => 'Test hesapları';

  @override
  String get demoNewAccount => 'Yeni hesap';

  @override
  String get demoExistingAccount => 'Geçmişi olan hesap';

  @override
  String demoCodeHint(String code) {
    return 'Test kodu: $code (e-posta gönderilmez)';
  }

  @override
  String get inviteLabel => 'Davet kodu (isteğe bağlı)';

  @override
  String get termsConsent =>
      '18 yaşında veya daha büyüğüm ve şunu kabul ediyorum: Kullanım Koşulları. Verileri nasıl işlediğimizi açıklayan belge: Gizlilik Politikası.';

  @override
  String get termsConsentStart =>
      '18 yaşında veya daha büyüğüm ve şunu kabul ediyorum: ';

  @override
  String get termsOfUseLink => 'Kullanım Koşulları';

  @override
  String get termsConsentMiddle =>
      '. Verileri nasıl işlediğimizi açıklayan belge: ';

  @override
  String get privacyPolicyLink => 'Gizlilik Politikası';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Geçerli bir e-posta adresi gir';

  @override
  String get loginErrorTerms => 'Devam etmek için lütfen koşulları kabul et';

  @override
  String get codeTitle => 'Kodu gir';

  @override
  String get codeInstructions => 'Devam etmek için 6 haneli kodu gir.';

  @override
  String get codeLabel => 'E-postadaki kod';

  @override
  String resendIn(String time) {
    return 'Yeniden gönder: $time';
  }

  @override
  String get resendNow => 'Yeniden gönder';

  @override
  String get changeEmail => 'E-postayı değiştir';

  @override
  String get checkSpam => 'E-posta gelmedi mi? Spam klasörüne bak.';

  @override
  String get codeErrorWrong => 'Kod yanlış. Yeniden dene.';

  @override
  String get codeErrorExpired => 'Bu kodun süresi doldu. Yeni bir kod iste.';

  @override
  String get codeErrorTooMany =>
      'Çok fazla deneme. Lütfen daha sonra yeniden dene.';

  @override
  String get nameTitle => 'Sana nasıl hitap edelim?';

  @override
  String get nameBody => 'İsteğe bağlı: seni selamlarken kullanacağız.';

  @override
  String get nameHint => 'Adın';

  @override
  String get actionSkip => 'Atla';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Bakiye yükle';

  @override
  String get orders => 'Siparişler';

  @override
  String get inviteFriends => 'Arkadaşlarını davet et';

  @override
  String get myDevices => 'Cihazlarım';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get signOutConfirmTitle => 'Çıkış yapılsın mı?';

  @override
  String get signOutConfirmBody =>
      'Hesabından çıkış yapmak istediğine emin misin?';

  @override
  String get settingsNotifications => 'Bildirimler';

  @override
  String get notifEsimTitle => 'Bildirimler';

  @override
  String get notifEsimBody => 'eSIM durumu, bakiye ve veri kullanımı';

  @override
  String get notifNewsTitle => 'Haberler ve fırsatlar';

  @override
  String get notifNewsBody => 'İndirimler ve yeni ülkeler';

  @override
  String aboutVersion(String version, String build) {
    return 'Sürüm $version ($build)';
  }

  @override
  String get aboutTagline => 'Seyahat için mobil internet';

  @override
  String get aboutApp => 'Uygulama hakkında';

  @override
  String get devicesTitle => 'Cihazlarım';

  @override
  String get devicesNote => 'Hesabında oturum açık olan cihazları yönet.';

  @override
  String get deviceRemove => 'Cihazı kaldır';

  @override
  String get deviceRemoveTitle => 'Bu cihaz kaldırılsın mı?';

  @override
  String deviceRemoveBody(String device) {
    return '$device cihazında Waysim’den çıkış yapılsın mı? O cihazda yeniden giriş yapabilirsin.';
  }

  @override
  String get deviceRemoved => 'Cihaz kaldırıldı.';

  @override
  String get deviceThis => 'Bu cihaz';

  @override
  String deviceLastSeen(String ago) {
    return 'Son etkinlik: $ago';
  }

  @override
  String get deleteTitle => 'Hesabı sil';

  @override
  String get deleteWarnTitle => 'Bu işlem geri alınamaz';

  @override
  String deleteBullet1(String balance) {
    return 'Bakiyen ($balance) ve bonusların silinir.';
  }

  @override
  String get deleteBullet2 =>
      'Henüz kurulmamış paketler iade yapılmadan iptal edilir.';

  @override
  String get deleteBullet3 =>
      'Zaten kurulu olan eSIM’ler paket bitene kadar çalışır.';

  @override
  String get deleteBullet4 =>
      'Kişisel veriler 30 gün içinde anonimleştirilir. Ödeme kayıtları yasaların gerektirdiği süre boyunca saklanır.';

  @override
  String get deleteRefundNote =>
      'Kullanılmamış bakiyenin iadesini mi istiyorsun? Silmeden önce destek ekibiyle iletişime geç.';

  @override
  String get deleteSupportLink => 'Destek ekibiyle iletişime geç';

  @override
  String deleteCodeBody(String email) {
    return 'Onaylamak için $email adresine gönderdiğimiz 6 haneli kodu gir.';
  }

  @override
  String get deleteConfirm => 'Hesabımı sil';

  @override
  String get deleteDone => 'Hesap silindi';

  @override
  String get topUpTitle => 'Bakiye yükle';

  @override
  String get topUpCurrentBalance => 'Şu anki bakiye';

  @override
  String get topUpChooseAmount => 'Tutar seç';

  @override
  String topUpAmountInvalid(String min, String max) {
    return '$min ile $max arasında bir tutar gir';
  }

  @override
  String get topUpMethod => 'Ödeme yöntemi';

  @override
  String get topUpNote =>
      'Bakiyen yalnızca eSIM paketlerinde kullanılır, nakde çevrilemez. Kullanılmamış yükleme, İade Politikası kapsamında iade edilebilir. Ödeme hizmeti ücret alabilir.';

  @override
  String topUpButton(String amount) {
    return '$amount yükle';
  }

  @override
  String get contactsTitle => 'Bize ulaşın';

  @override
  String get topUpDoneTitle => 'Bakiye yüklendi';

  @override
  String topUpDoneBody(String amount) {
    return 'Bakiyene $amount eklendi.';
  }

  @override
  String get actionDone => 'Bitti';

  @override
  String get topUpExpiredTitle => 'Ödemenin süresi doldu';

  @override
  String get topUpExpiredBody =>
      'Bu ödeme tamamlanmadı. Ödemek için yeniden başla.';

  @override
  String get actionTryAgain => 'Yeniden dene';

  @override
  String get ordersTitle => 'Siparişler';

  @override
  String get ordersTabPurchases => 'Satın alımlar';

  @override
  String get ordersTabTopUps => 'Yüklemeler';

  @override
  String get ordersTabActivity => 'Hareketler';

  @override
  String get ordersEmptyPurchases => 'Henüz satın alma yok';

  @override
  String get ordersEmptyTopUps => 'Henüz yükleme yok';

  @override
  String get ordersEmptyActivity => 'Henüz bakiye hareketi yok';

  @override
  String get paymentDetailTitle => 'Ödeme ayrıntıları';

  @override
  String get paymentDetailTransaction => 'İşlem ayrıntıları';

  @override
  String get orderDetailTitle => 'Sipariş ayrıntıları';

  @override
  String get activityDetailTitle => 'Hareket ayrıntıları';

  @override
  String get detailOrderNumber => 'Sipariş numarası';

  @override
  String get detailStatus => 'Durum';

  @override
  String get detailPackage => 'Paket';

  @override
  String get detailFailureReason => 'Hata nedeni';

  @override
  String get detailCompletedAt => 'Tamamlanma';

  @override
  String get detailEsimId => 'eSIM kimliği';

  @override
  String get detailOrderId => 'Sipariş kimliği';

  @override
  String get detailViewEsim => 'eSIM’i gör';

  @override
  String get detailType => 'Tür';

  @override
  String get detailNote => 'Not';

  @override
  String get detailBalanceAfter => 'Sonraki bakiye';

  @override
  String get detailReference => 'İlgili kayıt';

  @override
  String get detailEntryId => 'Hareket kimliği';

  @override
  String get detailViewReference => 'İlgili ayrıntıları gör';

  @override
  String get paymentDetailTopUpAmount => 'Yükleme tutarı';

  @override
  String get paymentDetailNumber => 'Ödeme numarası';

  @override
  String get paymentDetailDate => 'Oluşturulma';

  @override
  String get paymentDetailCredited => 'Bakiyeye eklenen';

  @override
  String get paymentDetailCreditedAt => 'Hesaba geçiş';

  @override
  String get paymentDetailId => 'Ödeme kimliği';

  @override
  String get paymentDetailReview =>
      'Bakiyenin güncellenmesi için bu ödemenin elle incelenmesi gerekiyor.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Sipariş $number · $date';
  }

  @override
  String get orderCompleted => 'Tamamlandı';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Paket ekleme · $place +$plan';
  }

  @override
  String get referralTitle => 'Arkadaşlarını davet et';

  @override
  String referralHeroTitle(String reward) {
    return 'Her arkadaş için $reward kazan';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Arkadaşın kodunla kaydolur, bakiyene $reward eklenir.';
  }

  @override
  String get referralYourCode => 'Kodun';

  @override
  String get referralShare => 'Daveti paylaş';

  @override
  String referralShareText(String code) {
    return 'Yakında seyahat mi var? Waysim’in eSIM paketlerine göz at. Kaydolurken davet kodumu kullan:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Yakında seyahat mi var? Waysim’in eSIM paketlerine göz at. Davet bağlantımla kaydol:\n$link\n\nDavet kodu: $code';
  }

  @override
  String get referralStatInvited => 'Davet edilen';

  @override
  String get referralStatCredited => 'Eklenen';

  @override
  String get referralStatPending => 'İncelenen';

  @override
  String get referralStatRejected => 'Reddedilen';

  @override
  String get referralRulesTitle => 'Kurallar';

  @override
  String get referralRule1 =>
      'Bonus yalnızca eSIM paketlerinde kullanılabilir, nakde çevrilemez.';

  @override
  String get referralRule2 =>
      'Yalnızca yeni Waysim kullanıcıları sayılır; cihaz başına bir bonus.';

  @override
  String get referralRule3 => 'Ayda en fazla 10 bonus.';

  @override
  String get referralRule4 =>
      'Davetler otomatik olarak kontrol edilir. Kendini davet etme ve sahte hesaplar reddedilir.';

  @override
  String get referralRule5 =>
      'Bonus tutarı, arkadaşın kaydolduğunda kesinleşir.';

  @override
  String get referralFullTerms => 'Koşulların tamamı';

  @override
  String get referralYourInvites => 'Davetlerin';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward eklendi';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Kayıt: $date';
  }

  @override
  String get referralEmpty => 'Henüz davet yok';

  @override
  String get supportSheetTitle => 'Nasıl yardımcı olabiliriz?';

  @override
  String get supportAiTitle => 'Çevrimiçi yapay zekâ sohbeti';

  @override
  String get supportAiBody => '7/24 anında yanıt';

  @override
  String get supportMailTitle => 'Bize yaz';

  @override
  String get supportMailBody => 'Bir ekip üyesi e-postayla yanıtlar';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — talep, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Sorunu buraya yaz.\n\n— Teknik bilgiler —\nID: $id\nUygulama: $app\nSistem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'E-posta uygulaması bulunamadı. Adresimiz: $email.';
  }

  @override
  String get actionCopyAddress => 'Adresi kopyala';

  @override
  String get chatTitle => 'Waysim asistanı';

  @override
  String get chatBadge => 'Yapay zekâ destekli';

  @override
  String get chatDisclaimer =>
      'Yapay zekâ hata yapabilir. Ödemelerini göremez, bakiyeni değiştiremez. Şifre veya kart bilgisi gönderme.';

  @override
  String get chatGreeting =>
      'Merhaba! Ben Waysim’in yapay zekâ asistanıyım. Paket seçimi, eSIM kurulumu veya yurt dışında bağlantı hakkında bana sorabilirsin.';

  @override
  String get chatChipInstall => 'eSIM’i nasıl kurarım?';

  @override
  String get chatChipChoose => 'Hangi paketi seçmeliyim?';

  @override
  String get chatChipNetwork => 'eSIM’im bağlanmıyor';

  @override
  String get chatNotHelped => 'Yardımcı olmadı mı?';

  @override
  String get chatContactHuman => 'Destek ekibiyle iletişime geç';

  @override
  String get chatInputHint => 'Mesaj yaz';

  @override
  String get chatHistoryNote => 'Sohbet geçmişi 30 gün saklanır';

  @override
  String get updateRequiredTitle => 'Lütfen uygulamayı güncelle';

  @override
  String get updateRequiredBody =>
      'Bu sürüm artık desteklenmiyor. eSIM almaya ve kullanmaya devam etmek için Waysim’i güncelle.';

  @override
  String get updateRequiredAction => 'Güncelle';

  @override
  String get integrityWarningTitle => 'Bu cihaz davet bonusu kazanamaz';

  @override
  String get integrityWarningBody =>
      'Telefonun değiştirilmiş görünüyor (root, jailbreak veya emülatör). Diğer her şey normal çalışır.';

  @override
  String get noConnectionTitle => 'Çevrimdışısın';

  @override
  String get noConnectionBody =>
      'Waysim’in paketleri ve eSIM’lerini yüklemesi için internet gerekiyor. Wi‑Fi’ı veya mobil veriyi kontrol edip yeniden dene.';

  @override
  String get noConnectionWaiting => 'Bağlantı bekleniyor…';

  @override
  String get noConnectionContinue => 'Çevrimdışı devam et';

  @override
  String get statusSuspended => 'Askıya alındı';

  @override
  String get statusCancelled => 'İptal edildi';

  @override
  String get statusRevoked => 'Geçersiz kılındı';

  @override
  String get statusFailed => 'Başarısız';

  @override
  String get paymentReview => 'Ödeme inceleniyor';

  @override
  String get paymentPending => 'Beklemede';

  @override
  String get supportTeam => 'Destek ekibi';

  @override
  String get supportLiveDisclaimer => 'Mesajların Waysim destek ekibine gider.';

  @override
  String get supportLiveGreeting =>
      'Waysim veya eSIM’in hakkındaki sorunu bize gönder.';

  @override
  String get inviteCodeInvalid =>
      'Davet kodu geçersiz. Kontrol edip yeniden dene.';

  @override
  String get paymentFailed => 'Ödeme tamamlanmadı';

  @override
  String get paymentFailedBody =>
      'Bu ödeme tamamlanmadı. Ücret alındıysa destek ekibiyle iletişime geç.';

  @override
  String get activationOnInstall => 'eSIM kurulduğunda başlar.';

  @override
  String get notifPromptTitle =>
      'En iyi Waysim deneyimi için bildirimlere izin ver';

  @override
  String get notifPromptBody =>
      'Verin azaldığında uyarı gibi bildirimler al. Ara sıra fırsatlar da göndeririz; bildirim tercihlerini profilinden istediğin zaman değiştirebilirsin.';

  @override
  String get notifPromptLater => 'Belki sonra';

  @override
  String get notifPromptEnable => 'Aç';

  @override
  String get compatNoRow => 'Cihazın eSIM desteklemiyor';

  @override
  String get compatNoSheetTitle => 'Cihazını kontrol et';

  @override
  String get compatNoBody => 'Waysim’i bu cihazda kullanamayabilirsin.';

  @override
  String get compatNoOtherLead => 'Başka bir cihaz için alıyorsan ';

  @override
  String get compatNoOtherBold =>
      'eSIM desteklediğinden ve bir operatöre ya da ağa kilitli olmadığından emin ol.';

  @override
  String get compatYesRow => 'Cihazın eSIM destekliyor';

  @override
  String get compatYesLead => 'Harika! Cihazını bir operatörden aldıysan ';

  @override
  String get compatYesBold =>
      'bir operatöre ya da ağa kilitli olmadığından emin ol.';

  @override
  String get compatLockTitle =>
      'Cihazının bir operatöre veya ağa kilitli olup olmadığını kontrol etme';

  @override
  String get compatLockIos =>
      'Ayarlar → Genel → Hakkında’yı aç. Operatör Kilidi’nde “SIM kısıtlaması yok” yazmalı. Operatör kilidi, seyahat eSIM’inin çalışmasını engelleyebilir.';

  @override
  String get compatLockAndroid =>
      'Cihazının ayarlarını açıp SIM, operatör veya ağ kilidini ara (örneğin Ayarlar → Bağlantılar → SIM yöneticisi). Kilit veya kısıtlama görünmüyorsa her şey hazır!';

  @override
  String get compatLockTip =>
      'Kilit veya kısıtlama görünüyorsa operatörünle iletişime geçmen gerekebilir.';

  @override
  String get compatNoCheckDevices => 'Desteklenen cihazlara bak';

  @override
  String get installTroubleTitle => 'Kurulum çalışmıyor mu?';

  @override
  String get installTroubleStep1 => 'Kararlı bir Wi-Fi kullan ve VPN’i kapat.';

  @override
  String get installTroubleStep2 =>
      'Önce Ayarlar → Hücresel’e bak. eSIM zaten oradaysa silme. Orada değilse ve geçersiz kod hatası çıkmadıysa telefonu yeniden başlatıp bir kez daha dene.';

  @override
  String get installTroubleStepResetIos =>
      'Yalnızca Wi-Fi veya mobil verinin kendisi çalışmıyorsa: Ayarlar → Genel → iPhone’u Aktar veya Sıfırla → Sıfırla → Ağ Ayarlarını Sıfırla. Bu, kayıtlı Wi-Fi şifrelerini siler. Geçersiz bir eSIM kodunu düzeltmez.';

  @override
  String get installTroubleStepResetAndroid =>
      'Yalnızca Wi-Fi veya mobil verinin kendisi çalışmıyorsa: Ayarlar → Sistem → Sıfırlama seçenekleri → Wi-Fi, mobil ve Bluetooth’u sıfırla. Bu, kayıtlı Wi-Fi şifrelerini siler. Geçersiz bir eSIM kodunu düzeltmez.';

  @override
  String get installTroubleStep4 =>
      'Telefonun kodun artık geçerli olmadığını söylüyorsa aynı QR kodunu veya elle girilen kodu yeniden deneme. Destek ekibinden yenisini iste; telefonunda bulunan bir eSIM’i silme.';

  @override
  String get installTroubleStep5 =>
      'Hâlâ olmadı mı? Uygulamadan destek ekibiyle iletişime geç.';

  @override
  String installStuckTitle(int minutes) {
    return 'Kurulum $minutes dakikadır sürüyor';
  }

  @override
  String get installStuckBody =>
      'Kurulumu kapatıp Ayarlar → Hücresel’e bak. Telefonun kodun artık geçerli olmadığını söylüyorsa destek ekibinden yenisini iste. Ağ ayarlarını sıfırlamak kodu yenilemez.';

  @override
  String get installStuckRestart => 'Sayacı yeniden başlat';

  @override
  String get installCancelledByProvider =>
      'Bu eSIM iptal edilmiş olarak işaretli. Ağ ayarlarını sıfırlamak kodu geri getirmez. Yardım için destek ekibiyle iletişime geç.';

  @override
  String get installNetworkResetGuide => 'Ağ sıfırlama adımları';

  @override
  String get installNetworkResetWarning =>
      'Ağ Ayarlarını Sıfırla, kayıtlı eSIM’leri silmez. Kayıtlı Wi-Fi şifrelerini siler; hücresel, VPN ve APN ayarlarını sıfırlar, bu yüzden bağlantın geçici olarak kesilebilir. Tüm eSIM’leri silme seçeneğini seçme.';

  @override
  String get installNetworkResetSettingsHint =>
      'iPhone’da bu, Waysim ayarlarını açar. Sol üstteki Ayarlar’a, ardından Genel → iPhone’u Aktar veya Sıfırla → Sıfırla → Ağ Ayarlarını Sıfırla’ya dokun.';

  @override
  String get installResetStep1 => 'iPhone’da Ayarlar uygulamasını aç';

  @override
  String get installResetStep2 => 'Genel';

  @override
  String get installResetStep3 => 'iPhone’u Aktar veya Sıfırla';

  @override
  String get installResetStep4 => 'Sıfırla';

  @override
  String get installResetStep5 => 'Ağ Ayarlarını Sıfırla';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'eSIM kuruldu mu? Takıldıysa çözüm adımları için uygulamayı aç.';

  @override
  String get installOpenSettings => 'Ayarlar’ı aç';

  @override
  String get installOpenSettingsHint => 'Telefonunun Ayarlar’ını açar.';

  @override
  String get cardWaitingTitle => 'Ödemen onaylanıyor';

  @override
  String get cardWaitingBody =>
      'Bu genellikle birkaç saniye sürer. Ekran kendiliğinden güncellenir.';

  @override
  String get cardProcessingTitle => 'Ödeme işleniyor';

  @override
  String get cardProcessingBody =>
      'Bu, normalden uzun sürüyor. Bu ekranı kapatabilirsin; ödeme tamamlandığında bildirim göndereceğiz.';

  @override
  String get cardFailedBody =>
      'Ödeme gerçekleşmedi. Yeniden dene veya başka bir kart kullan.';

  @override
  String get cardOnBalanceBody =>
      'Siparişi veremedik, bu yüzden ödemen bakiyene eklendi. Paketi yeniden seçip bakiyenle öde.';

  @override
  String get paymentRefunded => 'İade edildi';

  @override
  String get paymentCardRefund => 'Karta iade';

  @override
  String get paymentOrderTitle => 'eSIM satın alımı';

  @override
  String get orderTopUpTitle => 'Bakiye yükleme';

  @override
  String get onboardingLandedTitle => 'Siz indiniz.\nİnternet inmedi.';

  @override
  String get onboardingLandedBody =>
      'Harita yüklenmiyor, taksi çağrılmıyor, havalimanı Wi-Fi’ı yine kayıt istiyor.';

  @override
  String get onboardingLandedAction => 'Tanıdık. Ne yapmalı?';

  @override
  String get onboardingWhereTitle => 'Nereye uçuyoruz?';

  @override
  String get onboardingWhereBody =>
      '200’den fazla ülke ve bölge. Birkaç dokunuşla yerinizi ve paketinizi seçin.';

  @override
  String get onboardingEsimTitle => 'Plastik kart yok.\nAtaş yok.';

  @override
  String get onboardingEsimBody =>
      'eSIM, uygulamadan birkaç dakikada kurulur. En rahatı evde, Wi-Fi ile kurmak.';

  @override
  String get onboardingOnlineTitle => 'İndiniz\nve hemen çevrimiçisiniz';

  @override
  String get onboardingOnlineBody =>
      'Waysim eSIM’inizi açın; haritalar, sohbetler ve taksi hemen çalışsın.';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get onboardingStart => 'Başlayalım';

  @override
  String topUpStorePrice(String price) {
    return 'Ödenecek $price';
  }

  @override
  String get topUpUnavailable =>
      'Bakiye yükleme şu anda kullanılamıyor. Daha sonra tekrar deneyin.';

  @override
  String get achievements => 'Başarılar';

  @override
  String get friends => 'Arkadaşlar';

  @override
  String get myTickets => 'Biletlerim';

  @override
  String levelLabel(int level) {
    return 'Seviye $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coin',
      one: '$count coin',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Yılınız $date tarihinde bitiyor. Kalan süre: $days. Sonra seviyeler baştan başlar.';
  }

  @override
  String levelToNext(int level, int count) {
    return '$level. seviye için kalan eSIM: $count';
  }

  @override
  String get levelTop => 'Tüm rotayı tamamladınız';

  @override
  String levelNeed(int count) {
    return 'Kurulacak eSIM: $count';
  }

  @override
  String get levelsTitle => 'Seviyeler';

  @override
  String get ticketsEmpty =>
      'Bir eSIM kurduğunuzda bilet oluşur. Biletler hiç sıfırlanmaz.';

  @override
  String get allTickets => 'Tüm biletler';

  @override
  String get statTrips => 'Seyahatler';

  @override
  String get statData => 'Veri';

  @override
  String get statDays => 'Çevrimiçi gün';

  @override
  String get rulesTitle => 'Neler sayılır';

  @override
  String ruleLevel(String price) {
    return 'Parayla satın alıp kurduğunuz, $price ve üzeri eSIM\'ler seviyenize sayılır.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Arkadaşınız $price ve üzeri hediyenizi kurduğunda: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Davet ettiğiniz arkadaş, $price ve üzeri ilk eSIM\'inden sonra: size $inviter, ona $invitee. Yıllık ödüllü davet: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Son seviyeden sonra yeni bir ülke için $price ve üzeri eSIM $coins kazandırır. Her ülke yılda bir kez.';
  }

  @override
  String ruleCoins(String price) {
    return '1 coin = $price. Coinler yalnızca eSIM içindir: nakde çevrilemez ve gönderilemez.';
  }

  @override
  String get ruleOrder =>
      'Coin ile ödenen sipariş seviyenize sayılmaz ve yeni coin kazandırmaz.';

  @override
  String get ruleRefund =>
      'İadede harcanan coinler geri gelir, o eSIM\'le kazanılan ödüller geri alınır.';

  @override
  String get ruleReset =>
      'Seviyeler yılda bir baştan başlar. Coinler ve biletler kalır.';

  @override
  String get coinHistory => 'Geçmiş';

  @override
  String get coinHistoryEmpty => 'Henüz coin yok';

  @override
  String get coinSpend => 'eSIM için harca';

  @override
  String get coinKindLevel => 'Yeni seviye';

  @override
  String get coinKindGift => 'Hediye kuruldu';

  @override
  String get coinKindReferral => 'Davet';

  @override
  String get coinKindCountry => 'Yeni ülke';

  @override
  String get coinKindSpend => 'Coin ile ödendi';

  @override
  String get coinKindReturn => 'Coin iadesi';

  @override
  String get coinKindClawback => 'Ödül geri alındı';

  @override
  String get coinKindAdjustment => 'Düzeltme';

  @override
  String get yourFriendId => 'Arkadaşlar için kimliğiniz';

  @override
  String get addFriend => 'Arkadaş ekle';

  @override
  String get friendIdHint =>
      'Arkadaşınızın kimliğini girin. Profilinin üst kısmında yazar.';

  @override
  String get friendIdField => 'Arkadaşın kimliği';

  @override
  String get actionFind => 'Bul';

  @override
  String get friendNotFound =>
      'Böyle bir kimlik yok. Kontrol edip tekrar deneyin.';

  @override
  String get sendRequest => 'İstek gönder';

  @override
  String get requestSent => 'İstek gönderildi';

  @override
  String get friendRequestIncoming => 'sizi arkadaş olarak eklemek istiyor';

  @override
  String get alreadyFriends => 'Zaten arkadaşsınız';

  @override
  String get thisIsYou => 'Bu sizin kimliğiniz';

  @override
  String get actionAccept => 'Kabul et';

  @override
  String get actionDecline => 'Reddet';

  @override
  String get actionCancelRequest => 'İsteği iptal et';

  @override
  String get friendsEmptyTitle => 'Birlikte seyahat edin';

  @override
  String get friendsEmptyBody =>
      'Arkadaşlarınızı kimlikle ekleyin, seviyelerini görün ve onlara eSIM hediye edin.';

  @override
  String get friendRemove => 'Arkadaşlıktan çıkar';

  @override
  String get friendBlock => 'Engelle';

  @override
  String get friendUnblock => 'Engeli kaldır';

  @override
  String friendRemoveBody(String name) {
    return '$name arkadaşlarınızdan silinecek.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name size istek veya hediye gönderemeyecek.';
  }

  @override
  String get blockedTitle => 'Engellenenler';

  @override
  String get blockedEmpty => 'Kimseyi engellemediniz';

  @override
  String get giveEsim => 'eSIM hediye et';

  @override
  String get myGifts => 'Hediyelerim';

  @override
  String get giftsSent => 'Gönderilen';

  @override
  String get giftsReceived => 'Alınan';

  @override
  String get giftsEmpty => 'Henüz hediye yok';

  @override
  String giftTo(String name) {
    return 'alıcı: $name';
  }

  @override
  String giftFrom(String name) {
    return 'Hediye eden: $name';
  }

  @override
  String get giftStatusPending => 'Bekliyor';

  @override
  String giftSentYou(String name) {
    return '$name size bir hediye gönderdi';
  }

  @override
  String get giftOpen => 'Hediyeyi aç';

  @override
  String get giftDaysStart => 'Günler orada bağlandığınızda başlar.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$name kurduğunda $coins';
  }

  @override
  String get giftOnTheWay => 'Hediye yolda';

  @override
  String giftNotified(String name) {
    return '$name az önce bilgilendirildi.';
  }

  @override
  String giftSentTo(String name) {
    return '$name için hediye gönderildi';
  }

  @override
  String get someFriend => 'bir arkadaş';

  @override
  String get checkoutForFriend => 'Bu eSIM bir arkadaşım için';

  @override
  String get checkoutOneMore => 'Arkadaşıma da bir tane';

  @override
  String get checkoutChooseFriend => 'Arkadaş seçin';

  @override
  String get checkoutNoFriends =>
      'Hediye göndermek için önce bir arkadaş ekleyin.';

  @override
  String giftPaper(int number) {
    return 'Hediye kâğıdı $number';
  }

  @override
  String get giftMessage => 'Not ekleyin';

  @override
  String checkoutUseCoins(int count) {
    return 'Coin kullan: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return '$price tutarının $value kadarını karşılar';
  }

  @override
  String get checkoutYourEsim => 'Sizin eSIM\'iniz';

  @override
  String checkoutGiftLine(String name) {
    return '$name için hediye';
  }

  @override
  String get checkoutToPay => 'Ödenecek';

  @override
  String checkoutPayCoins(int count) {
    return 'Coin ile öde: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return '$name adlı arkadaşınızın telefonu eSIM desteklemeyebilir.';
  }

  @override
  String get checkoutLevelStep => 'Kurulumdan sonra seviyenize +1';

  @override
  String get checkoutTooCheap =>
      'Bu eSIM seviye ve coin için sayılamayacak kadar ucuz';

  @override
  String get errorNotFriends =>
      'Yalnızca arkadaşlarınıza hediye gönderebilirsiniz.';

  @override
  String get errorFriendBlocked => 'Bu kişi engellenmiş.';

  @override
  String get errorFriendLimit => 'Arkadaş sınırına ulaştınız.';

  @override
  String get errorGiftUnavailable => 'Bu hediye kullanılamıyor.';

  @override
  String get errorInsufficientCoins => 'Yeterli Way Coin yok.';

  @override
  String eventLevelUpBody(String name) {
    return 'Artık: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Yeni bilet: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name hediyenizi kurdu';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Artık $coins var.';
  }

  @override
  String get eventSeasonTitle => 'Yeni yıl, yeni rota';

  @override
  String eventSeasonBody(int level) {
    return '$level. seviyede bitirdiniz. Seviyeler ve ödüller baştan başlıyor.';
  }

  @override
  String get eventSeasonKeep => 'Coinleriniz ve biletleriniz kalır.';

  @override
  String referralCoinsHero(String coins) {
    return 'Arkadaş başına $coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Arkadaşınız $coins alır. $price ve üzeri ilk eSIM\'i kurulunca ikiniz de coin kazanırsınız.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Yıllık ödüllü davet: $count';
  }

  @override
  String get scanQr => 'QR kodu tara';

  @override
  String get scanQrNoCamera =>
      'Kameraya erişim yok. Telefon ayarlarından izin verin ya da kimliği yazın.';

  @override
  String get friendQrHint =>
      'Arkadaşınız sizi eklemek için bu kodu tarayabilir';

  @override
  String get photoTitle => 'Profil fotoğrafı';

  @override
  String get photoVisible => 'Arkadaşlarınız görür.';

  @override
  String get photoChoose => 'Fotoğraf seç';

  @override
  String get photoRemove => 'Fotoğrafı kaldır';

  @override
  String get photoFailed => 'Fotoğraf açılamadı. Başka bir tane deneyin.';
}
