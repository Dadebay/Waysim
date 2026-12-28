// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Hem';

  @override
  String get tabMyEsim => 'Mitt eSIM';

  @override
  String get tabProfile => 'Profil';

  @override
  String greetingNamed(String name) {
    return 'Hej, $name!';
  }

  @override
  String get greeting => 'Hej!';

  @override
  String get signIn => 'Logga in';

  @override
  String get searchHint => 'Var behöver du ett eSIM?';

  @override
  String get supportFabLabel => 'Support';

  @override
  String get homeLocal => 'Lokalt';

  @override
  String get homeRegional => 'Regionalt';

  @override
  String priceFrom(String price) {
    return 'från $price';
  }

  @override
  String get myEsimTitle => 'Mitt eSIM';

  @override
  String get myEsimCurrent => 'Aktuella';

  @override
  String get myEsimArchive => 'Arkiv';

  @override
  String get myEsimEmptyTitle => 'Inga eSIM än';

  @override
  String get myEsimEmptyBody =>
      'Köp ett paket till resan – det tar bara ett par minuter.';

  @override
  String get buyEsim => 'Skaffa eSIM';

  @override
  String get howEsimWorks => 'Så fungerar eSIM';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGuestTitle => 'Logga in för att köpa eSIM';

  @override
  String get profileGuestBody => 'Köp, saldo och eSIM sparas på ditt konto.';

  @override
  String get signUp => 'Skapa konto';

  @override
  String get settings => 'Inställningar';

  @override
  String get more => 'Mer';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeLight => 'Ljust';

  @override
  String get themeDark => 'Mörkt';

  @override
  String get actionRetry => 'Försök igen';

  @override
  String get offlineBanner => 'Ingen anslutning';

  @override
  String get errorNetwork =>
      'Ingen internetanslutning. Kontrollera nätverket och försök igen.';

  @override
  String get errorTimeout => 'Begäran tog för lång tid. Försök igen.';

  @override
  String get errorServer => 'Något gick fel hos oss. Försök igen senare.';

  @override
  String get errorUnauthorized => 'Din session har gått ut. Logga in igen.';

  @override
  String get signedOutOnDevice =>
      'Du har loggats ut på den här enheten. Logga in igen.';

  @override
  String get errorNotFound => 'Vi hittade inte det du sökte.';

  @override
  String get errorUnknown => 'Något gick fel. Försök igen.';

  @override
  String get actionCopy => 'Kopiera';

  @override
  String get toastCopied => 'Kopierat';

  @override
  String get actionContinue => 'Fortsätt';

  @override
  String get actionCancel => 'Avbryt';

  @override
  String get actionClose => 'Stäng';

  @override
  String get actionGotIt => 'Jag förstår';

  @override
  String get actionLater => 'Senare';

  @override
  String get actionPasteCode => 'Klistra in kod';

  @override
  String get settingsGallery => 'Designgalleri (debug)';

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
      other: '$count dagar',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Obegränsat';

  @override
  String dailyAllowance(String size) {
    return '$size per dag';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Obegränsat · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count länder',
      one: '$count land',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Vad är eSIM?';

  @override
  String get bannerEsimBody =>
      'Ett digitalt SIM-kort: klart på några minuter, utan plast';

  @override
  String get bannerEsimAction => 'Så fungerar det →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Bjud in en vän – få $reward';
  }

  @override
  String get bannerInviteAction => 'Bjud in →';

  @override
  String get bannerTravelTitle => 'Uppkopplad på varje resa';

  @override
  String get bannerTravelBody => 'Lokala paket till populära resmål';

  @override
  String get bannerTravelAction => 'Visa länder →';

  @override
  String get catalogEmpty => 'Inga resmål än';

  @override
  String get searchRecent => 'Senaste sökningar';

  @override
  String get searchClear => 'Rensa';

  @override
  String get searchCountries => 'Länder';

  @override
  String get searchRegions => 'Regioner';

  @override
  String searchNoResults(String query) {
    return 'Inga träffar för ”$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Prova ett landsnamn eller en landskod, som ”Turkiet” eller ”US”.';

  @override
  String get searchBack => 'Tillbaka';

  @override
  String get compatSheetTitle => 'Har min telefon stöd för eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim kan inte kontrollera eSIM-hårdvaran i den här iPhonen automatiskt. Vissa regionala modeller använder två fysiska SIM-kort, så ett eSIM-paket kanske inte fungerar i telefonen.';

  @override
  String get compatSheetAndroid =>
      'Waysim kunde inte bekräfta att enheten har eSIM. Kontrollera tillverkarens specifikationer innan du köper ett paket.';

  @override
  String get compatUnverifiedRow => 'eSIM-stöd ej bekräftat';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro har stöd för eSIM i de flesta regioner';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro-modellerna A2341, A2406 och A2407 har stöd för eSIM. Modellen A2408, som säljs i Fastlandskina, Hongkong och Macao, använder två fysiska SIM-kort. iOS delar inte det här modellnumret med Waysim.';

  @override
  String get compatWarningTitle => 'Din telefon kanske inte har stöd för eSIM';

  @override
  String get compatWarningBody =>
      'Du kan ändå köpa paketet, men eSIM fungerar inte i en telefon utan eSIM-stöd. Vill du fortsätta?';

  @override
  String get actionContinueAnyway => 'Fortsätt ändå';

  @override
  String get packagesUnlimited => 'Obegränsat';

  @override
  String get packagesLimited => 'Begränsat';

  @override
  String get packagesChoose => 'Välj ett paket';

  @override
  String get esimActivatingNote =>
      'I vissa länder aktiveras eSIM först när du är framme och telefonen hittar ett lokalt nät. Tills dess kan det stå ”Aktiverar…” i Inställningar. Det är normalt: radera inte eSIM.';

  @override
  String get packagesEmpty => 'Inga paket i den här kategorin';

  @override
  String get packageDetailsLink => 'Paketinformation';

  @override
  String buyFor(String price) {
    return 'Köp för $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Genom att beställa bekräftar du att enheten har stöd för eSIM och inte är låst till en operatör.';

  @override
  String get oneTimePurchase =>
      'Engångsköp – inget abonnemang och ingen automatisk förnyelse.';

  @override
  String get detailCoverage => 'Täckning';

  @override
  String get detailData => 'Data';

  @override
  String detailDataFull(String size) {
    return '$size i full hastighet';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Obegränsat, $size per dag i full hastighet';
  }

  @override
  String get detailValidity => 'Giltighet';

  @override
  String get detailValidityNote =>
      'Börjar när eSIM för första gången ansluter till ett nät på resmålet';

  @override
  String get detailNetwork => 'Nätverk';

  @override
  String get detailHotspot => 'Internetdelning';

  @override
  String get detailTopUp => 'Påfyllning';

  @override
  String get detailCalls => 'Samtal och sms';

  @override
  String get detailInstall => 'Installation';

  @override
  String get detailAvailable => 'Tillgängligt';

  @override
  String get detailUnavailable => 'Inte tillgängligt';

  @override
  String get detailDataOnly => 'Endast data';

  @override
  String get detailCallsIncluded => 'Ingår';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inom $count dagar',
      one: 'Inom $count dag',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Länder som täcks';

  @override
  String get confirmTitle => 'Bekräfta köp';

  @override
  String get confirmPrice => 'Pris';

  @override
  String get confirmBalanceNow => 'Saldo nu';

  @override
  String get confirmBalanceAfter => 'Saldo efter köpet';

  @override
  String get confirmConsent =>
      'Jag vill att eSIM utfärdas direkt och förstår att köpet inte kan ångras när det är installerat. Engångsköp – inget abonnemang och ingen automatisk förnyelse.';

  @override
  String confirmPay(String price) {
    return 'Betala $price';
  }

  @override
  String get insufficientTitle => 'För lågt saldo';

  @override
  String insufficientBody(String missing) {
    return 'Du behöver $missing till för att köpa paketet.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Fyll på $amount';
  }

  @override
  String get orderPreparing => 'Gör i ordning ditt eSIM…';

  @override
  String get orderPreparingHint => 'Det tar oftast några sekunder.';

  @override
  String get orderSlow =>
      'Det tar längre tid än vanligt. Vi skickar en notis när ditt eSIM är klart.';

  @override
  String get orderFailedTitle => 'Beställningen kunde inte slutföras';

  @override
  String get orderFailedBody =>
      'Om du debiterades har pengarna återförts till ditt saldo.';

  @override
  String orderPriceChanged(String price) {
    return 'Priset har ändrats till $price. Kontrollera det och försök igen.';
  }

  @override
  String get orderBackToPlans => 'Tillbaka till paketen';

  @override
  String get actionGoToMyEsim => 'Gå till Mitt eSIM';

  @override
  String get esimReadyTitle => 'Ditt eSIM är klart!';

  @override
  String get esimReadyBody =>
      'Installera det nu medan du har wifi. Paketets dagar börjar räknas först när du ansluter på resmålet.';

  @override
  String get esimInstall => 'Installera eSIM';

  @override
  String get maintenanceBanner =>
      'Köp och påfyllningar är tillfälligt pausade.';

  @override
  String get errorMaintenance =>
      'Köp är tillfälligt pausade. Försök igen senare.';

  @override
  String get errorPackageUnavailable => 'Paketet är inte längre tillgängligt.';

  @override
  String get errorOrderFailed =>
      'Beställningen kunde inte slutföras. Om du debiterades har pengarna återförts till ditt saldo.';

  @override
  String get errorTooManyRequests => 'För många förfrågningar. Vänta en stund.';

  @override
  String get errorOtpDailyLimit =>
      'Du har nått dagens gräns för inloggningskoder till den här e-postadressen. Försök igen i morgon.';

  @override
  String get errorAppCheckFailed =>
      'Vi kunde inte verifiera den här kopian av appen. Uppdatera Waysim eller försök igen senare.';

  @override
  String get errorBoundToOtherDevice =>
      'Det här eSIM:et är redan kopplat till en annan enhet.';

  @override
  String get agoJustNow => 'nyss';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'för $count min sedan',
      one: 'för $count min sedan',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'för $count tim sedan',
      one: 'för $count tim sedan',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'för $count dagar sedan',
      one: 'för $count dag sedan',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'Behandlas';

  @override
  String get statusNotInstalled => 'Inte installerat';

  @override
  String get statusInstalled => 'Installerat';

  @override
  String get statusActive => 'Aktivt';

  @override
  String get statusUsedUp => 'Förbrukat';

  @override
  String get statusExpired => 'Utgånget';

  @override
  String get statusFailedRefunded => 'Misslyckades, återbetalt';

  @override
  String get myEsimArchiveEmpty => 'Arkivet är tomt';

  @override
  String esimLeftOf(String left, String total) {
    return '$left av $total kvar';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar kvar',
      one: '$count dag kvar',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Installera senast $date';
  }

  @override
  String get esimValidityFromFirst =>
      'Giltigheten börjar vid första anslutningen';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Uppdaterat $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Uppdaterat $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count länder',
      one: '$count land',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Installera';

  @override
  String get howTitle => 'Så fungerar eSIM';

  @override
  String get howStep1Title => 'Välj ett paket';

  @override
  String get howStep1Body =>
      'Hitta ditt resmål och välj hur mycket data och hur många dagar du behöver.';

  @override
  String get howStep2Title => 'Betala paketet';

  @override
  String get howStep2Body =>
      'Betala med kort eller från saldot – med ett tryck.';

  @override
  String get howStep3Title => 'Installera före resan';

  @override
  String get howStep3Body =>
      'Skanna QR-koden eller installera med ett tryck medan du har wifi. Radera sedan inte eSIM.';

  @override
  String get howStep4Title => 'Slå på när du landar';

  @override
  String get howStep4Body =>
      'Välj Waysim-eSIM för mobildata och slå på dataroaming för det.';

  @override
  String get esimDetailTitle => 'eSIM-information';

  @override
  String get installOneTap => 'Installera med ett tryck';

  @override
  String installOneTapNote(String date) {
    return 'För iPhone med iOS 17.4 eller senare · Installera senast $date';
  }

  @override
  String get installByQr => 'Installera med QR-kod';

  @override
  String get installQrNote =>
      'Skanna QR-koden med kameran på telefonen du ska resa med: öppna den här skärmen på en annan enhet eller skriv ut koden.';

  @override
  String get installQrRetryNote =>
      'Om installationen misslyckas utan meddelande om ogiltig kod, vänta 5 minuter och försök en gång till. Om koden inte längre gäller, be supporten om en ny.';

  @override
  String get installArrivalNote =>
      'eSIM ansluter när du kommer fram till resmålet och telefonen hittar ett lokalt nät.';

  @override
  String get installStuckNote =>
      'Har installationen fastnat på ”Ansluter”? Stäng den och titta i Inställningar → Mobilnät. Om eSIM finns där, radera det inte. Om iPhone säger att koden inte längre gäller, försök inte igen utan be supporten om en ny.';

  @override
  String get installAlreadyIssued =>
      'Det här eSIM:et är redan markerat som installerat eller aktivt. Titta i Inställningar → Mobilnät. Om det saknas kan koden vara använd; be supporten om en ny. Radera inte ett eSIM som redan finns i telefonen.';

  @override
  String get installLinkFailed =>
      'Installationen kunde inte öppnas. Använd QR-koden eller manuell installation nedan.';

  @override
  String get installManual => 'Manuell installation';

  @override
  String get esimSmdp => 'SM-DP+-adress';

  @override
  String get esimActivationCode => 'Aktiveringskod';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Fullständig aktiveringskod';

  @override
  String get esimFullActivationCodeHint =>
      'På Samsung/Android: välj Lägg till eSIM → Skanna QR-kod → Ange aktiveringskod manuellt och klistra in hela koden ovan, som börjar med LPA:1\$. Menynamnen kan variera mellan telefoner.';

  @override
  String get installManualIosHint =>
      'På iPhone: öppna Inställningar → Mobilnät → Lägg till eSIM → Använd QR-kod → Ange uppgifter manuellt. Klistra in SM-DP+-adressen och aktiveringskoden ovan och lämna bekräftelsekoden tom.';

  @override
  String get esimKeepWarning =>
      'Radera inte eSIM från telefonen medan paketet är aktivt. Du kan bara installera om det på samma telefon.';

  @override
  String get esimRoamingWarning =>
      'Stäng av dataroaming för ditt vanliga SIM för att slippa roamingavgifter från din operatör.';

  @override
  String get instructionsTitle => 'Instruktioner';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Anslut till wifi.';

  @override
  String get iosStep2 => 'Öppna Inställningar → Mobilnät → Lägg till eSIM.';

  @override
  String get iosStep3 =>
      'Välj ”Använd QR-kod” eller ”Ange uppgifter manuellt”.';

  @override
  String get iosStep4 =>
      'Döp linjen till ”Waysim”. Behåll ditt vanliga nummer för samtal och iMessage.';

  @override
  String get iosStep5 =>
      'När du landar slår du på Waysim-linjen och Dataroaming och väljer den för mobildata.';

  @override
  String get androidStep1 => 'Anslut till wifi.';

  @override
  String get androidStep2 =>
      'Leta upp SIM-hanterare eller SIM-kort i Inställningar och välj Lägg till eSIM (menynamnen varierar).';

  @override
  String get androidStep3 =>
      'Välj ”Skanna QR-kod”. Om det inte går, tryck på manuell inmatning under skannern och klistra in hela aktiveringskoden ovan.';

  @override
  String get androidStep4 =>
      'Döp linjen till ”Waysim” och behåll ditt vanliga SIM för samtal.';

  @override
  String get androidStep5 =>
      'När du landar slår du på Waysim-linjen och Dataroaming och använder den för mobildata.';

  @override
  String get usageTitle => 'Dataförbrukning';

  @override
  String get usageUnlimitedNote =>
      'Obegränsat paket – förbrukningen visas av operatören';

  @override
  String get topUpPackage => 'Fyll på paketet';

  @override
  String get topUpPlansTitle => 'Lägg till data';

  @override
  String get topUpPlansSubtitle =>
      'Välj ett paket att lägga till på det här eSIM:et';

  @override
  String get topUpPlansEmpty =>
      'Det finns inga tilläggspaket för det här eSIM:et.';

  @override
  String get topUpAddedTitle => 'Paket tillagt';

  @override
  String get topUpAddedBody =>
      'Den nya datan och dagarna finns nu på ditt eSIM.';

  @override
  String get loginTitle => 'Logga in eller skapa konto';

  @override
  String get loginBody =>
      'Vi skickar en 6-siffrig kod till din e-post. Inget lösenord behövs.';

  @override
  String get emailLabel => 'E-post';

  @override
  String get emailHint => 'namn@example.com';

  @override
  String get demoAccounts => 'Testkonton';

  @override
  String get demoNewAccount => 'Nytt konto';

  @override
  String get demoExistingAccount => 'Konto med historik';

  @override
  String demoCodeHint(String code) {
    return 'Testkod: $code (inget mejl skickas)';
  }

  @override
  String get inviteLabel => 'Inbjudningskod (valfritt)';

  @override
  String get termsConsent =>
      'Jag är 18 år eller äldre och godkänner Användarvillkoren. Hur vi behandlar data står i Integritetspolicyn.';

  @override
  String get termsConsentStart => 'Jag är 18 år eller äldre och godkänner ';

  @override
  String get termsOfUseLink => 'Användarvillkoren';

  @override
  String get termsConsentMiddle => '. Hur vi behandlar data står i ';

  @override
  String get privacyPolicyLink => 'Integritetspolicyn';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Ange en giltig e-postadress';

  @override
  String get loginErrorTerms => 'Godkänn villkoren för att fortsätta';

  @override
  String get codeTitle => 'Ange koden';

  @override
  String get codeInstructions => 'Ange den 6-siffriga koden för att fortsätta.';

  @override
  String get codeLabel => 'Kod från mejlet';

  @override
  String resendIn(String time) {
    return 'Skicka igen om $time';
  }

  @override
  String get resendNow => 'Skicka igen';

  @override
  String get changeEmail => 'Byt e-post';

  @override
  String get checkSpam => 'Inget mejl? Titta i skräpposten.';

  @override
  String get codeErrorWrong => 'Fel kod. Försök igen.';

  @override
  String get codeErrorExpired => 'Koden har gått ut. Begär en ny.';

  @override
  String get codeErrorTooMany => 'För många försök. Försök igen senare.';

  @override
  String get nameTitle => 'Vad ska vi kalla dig?';

  @override
  String get nameBody => 'Valfritt – vi använder det när vi hälsar på dig.';

  @override
  String get nameHint => 'Ditt namn';

  @override
  String get actionSkip => 'Hoppa över';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Fyll på';

  @override
  String get orders => 'Beställningar';

  @override
  String get inviteFriends => 'Bjud in vänner';

  @override
  String get myDevices => 'Mina enheter';

  @override
  String get deleteAccount => 'Radera konto';

  @override
  String get signOut => 'Logga ut';

  @override
  String get signOutConfirmTitle => 'Logga ut?';

  @override
  String get signOutConfirmBody =>
      'Vill du verkligen logga ut från ditt konto?';

  @override
  String get settingsNotifications => 'Notiser';

  @override
  String get notifEsimTitle => 'Notiser';

  @override
  String get notifEsimBody => 'eSIM-status, saldo och dataförbrukning';

  @override
  String get notifNewsTitle => 'Nyheter och erbjudanden';

  @override
  String get notifNewsBody => 'Rabatter och nya länder';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobilt internet för resan';

  @override
  String get aboutApp => 'Om appen';

  @override
  String get devicesTitle => 'Mina enheter';

  @override
  String get devicesNote => 'Hantera enheterna som är inloggade på ditt konto.';

  @override
  String get deviceRemove => 'Ta bort enhet';

  @override
  String get deviceRemoveTitle => 'Ta bort den här enheten?';

  @override
  String deviceRemoveBody(String device) {
    return 'Logga ut från Waysim på $device? Du kan logga in igen på enheten.';
  }

  @override
  String get deviceRemoved => 'Enheten har tagits bort.';

  @override
  String get deviceThis => 'Den här enheten';

  @override
  String deviceLastSeen(String ago) {
    return 'Senast aktiv $ago';
  }

  @override
  String get deleteTitle => 'Radera konto';

  @override
  String get deleteWarnTitle => 'Det här går inte att ångra';

  @override
  String deleteBullet1(String balance) {
    return 'Ditt saldo ($balance) och dina bonusar går förlorade.';
  }

  @override
  String get deleteBullet2 =>
      'Paket som inte är installerade än avbryts utan återbetalning.';

  @override
  String get deleteBullet3 =>
      'eSIM som redan är installerade fungerar tills paketet tar slut.';

  @override
  String get deleteBullet4 =>
      'Personuppgifter anonymiseras inom 30 dagar. Betalningsuppgifter sparas så länge lagen kräver.';

  @override
  String get deleteRefundNote =>
      'Vill du få tillbaka en oanvänd påfyllning? Kontakta supporten innan du raderar.';

  @override
  String get deleteSupportLink => 'Kontakta supporten';

  @override
  String deleteCodeBody(String email) {
    return 'Bekräfta med den 6-siffriga koden vi skickade till $email.';
  }

  @override
  String get deleteConfirm => 'Radera mitt konto';

  @override
  String get deleteDone => 'Kontot har raderats';

  @override
  String get topUpTitle => 'Fyll på saldo';

  @override
  String get topUpCurrentBalance => 'Nuvarande saldo';

  @override
  String get topUpChooseAmount => 'Välj belopp';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Ange ett belopp från $min till $max';
  }

  @override
  String get topUpMethod => 'Betalningssätt';

  @override
  String get topUpNote =>
      'Saldot kan bara användas till eSIM-paket och kan inte tas ut. En oanvänd påfyllning kan återbetalas enligt återbetalningspolicyn. Betaltjänsten kan ta ut en avgift.';

  @override
  String topUpButton(String amount) {
    return 'Fyll på $amount';
  }

  @override
  String get contactsTitle => 'Kontakta oss';

  @override
  String get topUpDoneTitle => 'Saldot är påfyllt';

  @override
  String topUpDoneBody(String amount) {
    return '$amount har lagts till på ditt saldo.';
  }

  @override
  String get actionDone => 'Klar';

  @override
  String get topUpExpiredTitle => 'Betalningen har gått ut';

  @override
  String get topUpExpiredBody =>
      'Betalningen slutfördes inte. Börja om för att betala.';

  @override
  String get actionTryAgain => 'Försök igen';

  @override
  String get ordersTitle => 'Beställningar';

  @override
  String get ordersTabPurchases => 'Köp';

  @override
  String get ordersTabTopUps => 'Påfyllningar';

  @override
  String get ordersTabActivity => 'Aktivitet';

  @override
  String get ordersEmptyPurchases => 'Inga köp än';

  @override
  String get ordersEmptyTopUps => 'Inga påfyllningar än';

  @override
  String get ordersEmptyActivity => 'Ingen saldoaktivitet än';

  @override
  String get paymentDetailTitle => 'Betalningsinformation';

  @override
  String get paymentDetailTransaction => 'Transaktionsinformation';

  @override
  String get orderDetailTitle => 'Beställningsinformation';

  @override
  String get activityDetailTitle => 'Aktivitetsinformation';

  @override
  String get detailOrderNumber => 'Beställningsnummer';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Paket';

  @override
  String get detailFailureReason => 'Orsak till felet';

  @override
  String get detailCompletedAt => 'Slutfört';

  @override
  String get detailEsimId => 'eSIM-ID';

  @override
  String get detailOrderId => 'Beställnings-ID';

  @override
  String get detailViewEsim => 'Visa eSIM';

  @override
  String get detailType => 'Typ';

  @override
  String get detailNote => 'Anteckning';

  @override
  String get detailBalanceAfter => 'Saldo efter';

  @override
  String get detailReference => 'Relaterad post';

  @override
  String get detailEntryId => 'Aktivitets-ID';

  @override
  String get detailViewReference => 'Visa relaterad information';

  @override
  String get paymentDetailTopUpAmount => 'Påfyllningsbelopp';

  @override
  String get paymentDetailNumber => 'Betalningsnummer';

  @override
  String get paymentDetailDate => 'Skapad';

  @override
  String get paymentDetailCredited => 'Tillagt på saldot';

  @override
  String get paymentDetailCreditedAt => 'Krediterat';

  @override
  String get paymentDetailId => 'Betalnings-ID';

  @override
  String get paymentDetailReview =>
      'Betalningen måste granskas manuellt innan saldot kan uppdateras.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Beställning $number · $date';
  }

  @override
  String get orderCompleted => 'Slutfört';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Paketpåfyllning · $place +$plan';
  }

  @override
  String get referralTitle => 'Bjud in vänner';

  @override
  String referralHeroTitle(String reward) {
    return 'Få $reward för varje vän';
  }

  @override
  String referralHeroBody(String reward) {
    return 'En vän skapar konto med din kod – du får $reward på saldot.';
  }

  @override
  String get referralYourCode => 'Din kod';

  @override
  String get referralShare => 'Dela inbjudan';

  @override
  String referralShareText(String code) {
    return 'Ska du snart ut och resa? Kolla in eSIM-paketen hos Waysim. Använd min inbjudningskod när du skapar konto:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Ska du snart ut och resa? Kolla in eSIM-paketen hos Waysim. Skapa konto via min inbjudningslänk:\n$link\n\nInbjudningskod: $code';
  }

  @override
  String get referralStatInvited => 'Inbjudna';

  @override
  String get referralStatCredited => 'Krediterade';

  @override
  String get referralStatPending => 'Granskas';

  @override
  String get referralStatRejected => 'Avvisade';

  @override
  String get referralRulesTitle => 'Regler';

  @override
  String get referralRule1 =>
      'Bonusen kan bara användas till eSIM-paket och kan inte tas ut.';

  @override
  String get referralRule2 =>
      'Bara nya Waysim-användare räknas – en bonus per enhet.';

  @override
  String get referralRule3 => 'Högst 10 bonusar i månaden.';

  @override
  String get referralRule4 =>
      'Inbjudningar kontrolleras automatiskt. Inbjudningar till dig själv och falska konton avvisas.';

  @override
  String get referralRule5 => 'Bonusbeloppet låses när din vän skapar konto.';

  @override
  String get referralFullTerms => 'Fullständiga villkor';

  @override
  String get referralYourInvites => 'Dina inbjudningar';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward krediterat';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Konto skapat: $date';
  }

  @override
  String get referralEmpty => 'Inga inbjudningar än';

  @override
  String get supportSheetTitle => 'Hur kan vi hjälpa dig?';

  @override
  String get supportAiTitle => 'AI-chatt online';

  @override
  String get supportAiBody => 'Svar direkt, dygnet runt';

  @override
  String get supportMailTitle => 'Skriv till oss';

  @override
  String get supportMailBody => 'En människa svarar via e-post';

  @override
  String supportMailSubject(String id) {
    return 'Waysim – ärende, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Beskriv din fråga här.\n\n— Teknisk information —\nID: $id\nApp: $app\nSystem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Ingen e-postapp hittades. Vår adress är $email.';
  }

  @override
  String get actionCopyAddress => 'Kopiera adress';

  @override
  String get chatTitle => 'Waysim-assistent';

  @override
  String get chatBadge => 'Drivs av AI';

  @override
  String get chatDisclaimer =>
      'AI kan göra misstag. Den kan inte se dina betalningar eller ändra ditt saldo. Skicka inte lösenord eller kortuppgifter.';

  @override
  String get chatGreeting =>
      'Hej! Jag är Waysims AI-assistent. Fråga mig om att välja paket, installera eSIM eller ansluta utomlands.';

  @override
  String get chatChipInstall => 'Hur installerar jag ett eSIM?';

  @override
  String get chatChipChoose => 'Vilket paket ska jag välja?';

  @override
  String get chatChipNetwork => 'Mitt eSIM ansluter inte';

  @override
  String get chatNotHelped => 'Hjälpte det inte?';

  @override
  String get chatContactHuman => 'Kontakta supporten';

  @override
  String get chatInputHint => 'Skriv ett meddelande';

  @override
  String get chatHistoryNote => 'Chatthistoriken sparas i 30 dagar';

  @override
  String get updateRequiredTitle => 'Uppdatera appen';

  @override
  String get updateRequiredBody =>
      'Den här versionen stöds inte längre. Uppdatera Waysim för att fortsätta köpa och använda dina eSIM.';

  @override
  String get updateRequiredAction => 'Uppdatera';

  @override
  String get integrityWarningTitle =>
      'Den här enheten kan inte få inbjudningsbonusar';

  @override
  String get integrityWarningBody =>
      'Telefonen verkar vara modifierad (root, jailbreak eller emulator). Allt annat fungerar som vanligt.';

  @override
  String get noConnectionTitle => 'Du är offline';

  @override
  String get noConnectionBody =>
      'Waysim behöver internet för att hämta paket och dina eSIM. Kontrollera wifi eller mobildata och försök igen.';

  @override
  String get noConnectionWaiting => 'Väntar på anslutning…';

  @override
  String get noConnectionContinue => 'Fortsätt offline';

  @override
  String get statusSuspended => 'Pausat';

  @override
  String get statusCancelled => 'Avbrutet';

  @override
  String get statusRevoked => 'Återkallat';

  @override
  String get statusFailed => 'Misslyckades';

  @override
  String get paymentReview => 'Betalningen granskas';

  @override
  String get paymentPending => 'Väntar';

  @override
  String get supportTeam => 'Supportteam';

  @override
  String get supportLiveDisclaimer =>
      'Dina meddelanden går till Waysims supportteam.';

  @override
  String get supportLiveGreeting =>
      'Skicka din fråga om Waysim eller ditt eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Ogiltig inbjudningskod. Kontrollera den och försök igen.';

  @override
  String get paymentFailed => 'Betalningen slutfördes inte';

  @override
  String get paymentFailedBody =>
      'Betalningen slutfördes inte. Kontakta supporten om du debiterades.';

  @override
  String get activationOnInstall => 'Börjar när eSIM installeras.';

  @override
  String get notifPromptTitle => 'Tillåt notiser för att få ut mest av Waysim';

  @override
  String get notifPromptBody =>
      'Få meddelanden, till exempel när datan börjar ta slut. Vi skickar också erbjudanden ibland – du kan ändra det när som helst i din profil.';

  @override
  String get notifPromptLater => 'Kanske senare';

  @override
  String get notifPromptEnable => 'Slå på';

  @override
  String get compatNoRow => 'Din enhet har inte stöd för eSIM';

  @override
  String get compatNoSheetTitle => 'Kontrollera enheten';

  @override
  String get compatNoBody =>
      'Du kanske inte kan använda Waysim på den här enheten.';

  @override
  String get compatNoOtherLead => 'Om du köper till en annan enhet, ';

  @override
  String get compatNoOtherBold =>
      'se till att den har stöd för eSIM och inte är låst till en operatör eller ett nät.';

  @override
  String get compatYesRow => 'Din enhet har stöd för eSIM';

  @override
  String get compatYesLead => 'Bra! Om du har fått enheten via en operatör, ';

  @override
  String get compatYesBold =>
      'se till att den inte är låst till en operatör eller ett nät.';

  @override
  String get compatLockTitle =>
      'Så kontrollerar du om enheten är låst till en operatör eller ett nät';

  @override
  String get compatLockIos =>
      'Öppna Inställningar → Allmänt → Om. Vid operatörslås ska det stå ”Inga SIM-begränsningar”. Ett operatörslås kan hindra ett rese-eSIM från att fungera.';

  @override
  String get compatLockAndroid =>
      'Öppna enhetens inställningar och leta efter SIM-, operatörs- eller nätverkslås (till exempel Inställningar → Anslutningar → SIM-hanterare). Om inget lås eller någon begränsning visas är allt klart!';

  @override
  String get compatLockTip =>
      'Om ett lås eller en begränsning visas kan du behöva kontakta din operatör.';

  @override
  String get compatNoCheckDevices => 'Se enheter som stöds';

  @override
  String get installTroubleTitle => 'Fungerar inte installationen?';

  @override
  String get installTroubleStep1 => 'Använd ett stabilt wifi och stäng av VPN.';

  @override
  String get installTroubleStep2 =>
      'Titta först i Inställningar → Mobilnät. Om eSIM redan finns där, radera det inte. Om det inte finns där och inget fel om ogiltig kod visades, starta om telefonen och försök en gång till.';

  @override
  String get installTroubleStepResetIos =>
      'Endast om själva wifi eller mobildata inte fungerar: Inställningar → Allmänt → Överför eller nollställ iPhone → Nollställ → Nollställ nätverksinställningar. Sparade wifi-lösenord tas bort. Det kan inte rätta en ogiltig eSIM-kod.';

  @override
  String get installTroubleStepResetAndroid =>
      'Endast om själva wifi eller mobildata inte fungerar: Inställningar → System → Återställningsalternativ → Återställ wifi, mobildata och Bluetooth. Sparade wifi-lösenord tas bort. Det kan inte rätta en ogiltig eSIM-kod.';

  @override
  String get installTroubleStep4 =>
      'Om telefonen säger att koden inte längre gäller, försök inte igen med samma QR-kod eller manuella kod. Be supporten om en ny; radera inte ett eSIM som redan finns i telefonen.';

  @override
  String get installTroubleStep5 =>
      'Fungerar det fortfarande inte? Kontakta supporten i appen.';

  @override
  String installStuckTitle(int minutes) {
    return 'Har installerat i $minutes min';
  }

  @override
  String get installStuckBody =>
      'Stäng installationen och titta i Inställningar → Mobilnät. Om telefonen säger att koden inte längre gäller, be supporten om en ny. Att nollställa nätverket förnyar inte koden.';

  @override
  String get installStuckRestart => 'Starta om timern';

  @override
  String get installCancelledByProvider =>
      'Det här eSIM:et är markerat som avbrutet. Koden går inte att återställa genom att nollställa nätverket. Kontakta supporten för hjälp.';

  @override
  String get installNetworkResetGuide => 'Steg för nätverksnollställning';

  @override
  String get installNetworkResetWarning =>
      'Nollställ nätverksinställningar raderar inte sparade eSIM. Det tar bort wifi-lösenord och nollställer inställningar för mobilnät, VPN och APN, så anslutningen kan brytas en stund. Välj inte Radera alla eSIM.';

  @override
  String get installNetworkResetSettingsHint =>
      'På iPhone öppnas Waysims inställningar. Tryck på Inställningar längst upp till vänster och sedan Allmänt → Överför eller nollställ iPhone → Nollställ → Nollställ nätverksinställningar.';

  @override
  String get installResetStep1 => 'Öppna appen Inställningar på iPhone';

  @override
  String get installResetStep2 => 'Allmänt';

  @override
  String get installResetStep3 => 'Överför eller nollställ iPhone';

  @override
  String get installResetStep4 => 'Nollställ';

  @override
  String get installResetStep5 => 'Nollställ nätverksinställningar';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Är eSIM installerat? Om det har fastnat, öppna appen och se vad du kan göra.';

  @override
  String get installOpenSettings => 'Öppna Inställningar';

  @override
  String get installOpenSettingsHint => 'Öppnar telefonens Inställningar.';

  @override
  String get cardWaitingTitle => 'Bekräftar din betalning';

  @override
  String get cardWaitingBody =>
      'Det tar oftast några sekunder. Skärmen uppdateras av sig själv.';

  @override
  String get cardProcessingTitle => 'Betalningen behandlas';

  @override
  String get cardProcessingBody =>
      'Det tar längre tid än vanligt. Du kan stänga den här skärmen – vi skickar en notis när betalningen har gått igenom.';

  @override
  String get cardFailedBody =>
      'Betalningen gick inte igenom. Försök igen eller använd ett annat kort.';

  @override
  String get cardOnBalanceBody =>
      'Beställningen kunde inte göras, så betalningen har lagts till på ditt saldo. Välj ett paket igen och betala med saldot.';

  @override
  String get paymentRefunded => 'Återbetalt';

  @override
  String get paymentCardRefund => 'Återbetalning till kort';

  @override
  String get paymentOrderTitle => 'eSIM-köp';

  @override
  String get orderTopUpTitle => 'Saldopåfyllning';

  @override
  String get onboardingLandedTitle => 'Du har landat.\nDet har inte internet.';

  @override
  String get onboardingLandedBody =>
      'Kartan laddas inte, det går inte att boka taxi och flygplatsens wifi vill att du registrerar dig igen.';

  @override
  String get onboardingLandedAction => 'Känns igen. Vad gör jag?';

  @override
  String get onboardingWhereTitle => 'Vart ska vi?';

  @override
  String get onboardingWhereBody =>
      'Över 200 länder och regioner. Välj resmål och paket med några tryck.';

  @override
  String get onboardingEsimTitle => 'Ingen plast.\nInget gem.';

  @override
  String get onboardingEsimBody =>
      'eSIM-kortet installeras direkt i appen på ett par minuter. Enklast hemma på wifi.';

  @override
  String get onboardingOnlineTitle => 'Landat –\noch redan online';

  @override
  String get onboardingOnlineBody =>
      'Slå på ditt Waysim-eSIM så fungerar kartor, chattar och taxi direkt.';

  @override
  String get onboardingNext => 'Nästa';

  @override
  String get onboardingStart => 'Nu kör vi';

  @override
  String topUpStorePrice(String price) {
    return 'Du betalar $price';
  }

  @override
  String get topUpUnavailable =>
      'Påfyllning är tillfälligt otillgänglig. Försök igen senare.';

  @override
  String get achievements => 'Prestationer';

  @override
  String get friends => 'Vänner';

  @override
  String get myTickets => 'Mina biljetter';

  @override
  String levelLabel(int level) {
    return 'Nivå $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mynt',
      one: '$count mynt',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Ditt år slutar $date. Tid kvar: $days. Sedan börjar nivåerna om.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'eSIM som saknas till nivå $level: $count';
  }

  @override
  String get levelTop => 'Du har klarat hela rutten';

  @override
  String levelNeed(int count) {
    return 'eSIM att installera: $count';
  }

  @override
  String get levelsTitle => 'Nivåer';

  @override
  String get ticketsEmpty =>
      'En biljett dyker upp när du installerar ett eSIM. Biljetter nollställs aldrig.';

  @override
  String get allTickets => 'Alla biljetter';

  @override
  String get statTrips => 'Resor';

  @override
  String get statData => 'Data';

  @override
  String get statDays => 'Dagar uppkopplad';

  @override
  String get rulesTitle => 'Vad som räknas';

  @override
  String ruleLevel(String price) {
    return 'eSIM från $price som du köpt för pengar och installerat räknas till din nivå.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'När en vän installerar din present från $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Inbjuden vän efter första eSIM från $price: $inviter till dig, $invitee till vännen. Belönade inbjudningar per år: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Efter sista nivån ger ett eSIM från $price till ett nytt land $coins. Varje land en gång per år.';
  }

  @override
  String ruleCoins(String price) {
    return '1 mynt = $price. Mynt gäller bara eSIM: de kan inte tas ut eller skickas.';
  }

  @override
  String get ruleOrder =>
      'En order betald med mynt räknas inte till nivån och ger inga nya mynt.';

  @override
  String get ruleRefund =>
      'Vid återbetalning får du tillbaka mynten, och belöningar för det eSIM:et dras tillbaka.';

  @override
  String get ruleReset =>
      'Nivåerna börjar om en gång per år. Mynt och biljetter finns kvar.';

  @override
  String get coinHistory => 'Historik';

  @override
  String get coinHistoryEmpty => 'Inga mynt än';

  @override
  String get coinSpend => 'Använd på ett eSIM';

  @override
  String get coinKindLevel => 'Ny nivå';

  @override
  String get coinKindGift => 'Present installerad';

  @override
  String get coinKindReferral => 'Inbjudan';

  @override
  String get coinKindCountry => 'Nytt land';

  @override
  String get coinKindSpend => 'Betalt med mynt';

  @override
  String get coinKindReturn => 'Mynt tillbaka';

  @override
  String get coinKindClawback => 'Belöning återtagen';

  @override
  String get coinKindAdjustment => 'Justering';

  @override
  String get yourFriendId => 'Ditt ID för vänner';

  @override
  String get addFriend => 'Lägg till vän';

  @override
  String get friendIdHint =>
      'Ange din väns ID. Det står högst upp i vännens profil.';

  @override
  String get friendIdField => 'Vännens ID';

  @override
  String get actionFind => 'Sök';

  @override
  String get friendNotFound =>
      'Det ID:t finns inte. Kontrollera och försök igen.';

  @override
  String get sendRequest => 'Skicka förfrågan';

  @override
  String get requestSent => 'Förfrågan skickad';

  @override
  String get friendRequestIncoming => 'vill lägga till dig som vän';

  @override
  String get alreadyFriends => 'Ni är redan vänner';

  @override
  String get thisIsYou => 'Det här är ditt eget ID';

  @override
  String get actionAccept => 'Godkänn';

  @override
  String get actionDecline => 'Avvisa';

  @override
  String get actionCancelRequest => 'Avbryt förfrågan';

  @override
  String get friendsEmptyTitle => 'Res tillsammans';

  @override
  String get friendsEmptyBody =>
      'Lägg till vänner med ID, se deras nivåer och ge dem eSIM i present.';

  @override
  String get friendRemove => 'Ta bort från vänner';

  @override
  String get friendBlock => 'Blockera';

  @override
  String get friendUnblock => 'Avblockera';

  @override
  String friendRemoveBody(String name) {
    return '$name försvinner från dina vänner.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name kan inte skicka förfrågningar eller presenter till dig.';
  }

  @override
  String get blockedTitle => 'Blockerade';

  @override
  String get blockedEmpty => 'Du har inte blockerat någon';

  @override
  String get giveEsim => 'Ge ett eSIM';

  @override
  String get myGifts => 'Mina presenter';

  @override
  String get giftsSent => 'Skickade';

  @override
  String get giftsReceived => 'Mottagna';

  @override
  String get giftsEmpty => 'Inga presenter än';

  @override
  String giftTo(String name) {
    return 'till $name';
  }

  @override
  String giftFrom(String name) {
    return 'Present från $name';
  }

  @override
  String get giftStatusPending => 'Väntar';

  @override
  String giftSentYou(String name) {
    return '$name har skickat en present till dig';
  }

  @override
  String get giftOpen => 'Öppna presenten';

  @override
  String get giftDaysStart => 'Dagarna börjar när du ansluter där.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins när $name installerar den';
  }

  @override
  String get giftOnTheWay => 'Presenten är på väg';

  @override
  String giftNotified(String name) {
    return '$name har precis fått ett meddelande.';
  }

  @override
  String giftSentTo(String name) {
    return 'Presenten till $name är skickad';
  }

  @override
  String get someFriend => 'en vän';

  @override
  String get checkoutForFriend => 'Det här eSIM:et är till en vän';

  @override
  String get checkoutOneMore => 'Ett till en vän';

  @override
  String get checkoutChooseFriend => 'Välj en vän';

  @override
  String get checkoutNoFriends =>
      'Lägg först till en vän för att skicka en present.';

  @override
  String giftPaper(int number) {
    return 'Presentpapper $number';
  }

  @override
  String get giftMessage => 'Skriv en hälsning';

  @override
  String checkoutUseCoins(int count) {
    return 'Använd mynt: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Täcker $value av $price';
  }

  @override
  String get checkoutYourEsim => 'Ditt eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Present till $name';
  }

  @override
  String get checkoutToPay => 'Att betala';

  @override
  String checkoutPayCoins(int count) {
    return 'Betala med mynt: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Telefonen hos $name kanske inte stöder eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 på din nivå efter installation';

  @override
  String get checkoutTooCheap =>
      'Det här eSIM:et är för billigt för att räknas till nivåer och mynt';

  @override
  String get errorNotFriends => 'Du kan bara skicka presenter till vänner.';

  @override
  String get errorFriendBlocked => 'Den här personen är blockerad.';

  @override
  String get errorFriendLimit => 'Du har nått gränsen för vänner.';

  @override
  String get errorGiftUnavailable => 'Den här presenten är inte tillgänglig.';

  @override
  String get errorInsufficientCoins => 'Inte tillräckligt med Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'Du är nu: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Ny biljett: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name har installerat din present';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Du har nu $coins.';
  }

  @override
  String get eventSeasonTitle => 'Nytt år, ny rutt';

  @override
  String eventSeasonBody(int level) {
    return 'Du slutade på nivå $level. Nivåer och belöningar börjar om.';
  }

  @override
  String get eventSeasonKeep => 'Mynt och biljetter finns kvar.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins för en vän';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Din vän får $coins. Ni får båda mynten när vännens första eSIM från $price har installerats.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Belönade inbjudningar per år: $count';
  }

  @override
  String get scanQr => 'Skanna QR-kod';

  @override
  String get scanQrNoCamera =>
      'Ingen åtkomst till kameran. Tillåt det i telefonens inställningar eller ange ID:t.';

  @override
  String get friendQrHint => 'Din vän kan skanna koden för att lägga till dig';

  @override
  String get photoTitle => 'Profilbild';

  @override
  String get photoVisible => 'Dina vänner ser den.';

  @override
  String get photoChoose => 'Välj en bild';

  @override
  String get photoRemove => 'Ta bort bilden';

  @override
  String get photoFailed => 'Bilden kunde inte öppnas. Prova en annan.';
}
