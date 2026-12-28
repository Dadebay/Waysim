// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Hjem';

  @override
  String get tabMyEsim => 'Mitt eSIM';

  @override
  String get tabProfile => 'Profil';

  @override
  String greetingNamed(String name) {
    return 'Hei, $name!';
  }

  @override
  String get greeting => 'Hei!';

  @override
  String get signIn => 'Logg inn';

  @override
  String get searchHint => 'Hvor trenger du eSIM?';

  @override
  String get supportFabLabel => 'Kundestøtte';

  @override
  String get homeLocal => 'Lokalt';

  @override
  String get homeRegional => 'Regionalt';

  @override
  String priceFrom(String price) {
    return 'fra $price';
  }

  @override
  String get myEsimTitle => 'Mitt eSIM';

  @override
  String get myEsimCurrent => 'Gjeldende';

  @override
  String get myEsimArchive => 'Arkiv';

  @override
  String get myEsimEmptyTitle => 'Ingen eSIM ennå';

  @override
  String get myEsimEmptyBody =>
      'Kjøp en pakke til reisen – det tar bare et par minutter.';

  @override
  String get buyEsim => 'Skaff eSIM';

  @override
  String get howEsimWorks => 'Slik fungerer eSIM';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGuestTitle => 'Logg inn for å kjøpe eSIM';

  @override
  String get profileGuestBody => 'Kjøp, saldo og eSIM lagres på kontoen din.';

  @override
  String get signUp => 'Registrer deg';

  @override
  String get settings => 'Innstillinger';

  @override
  String get more => 'Mer';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeLight => 'Lyst';

  @override
  String get themeDark => 'Mørkt';

  @override
  String get actionRetry => 'Prøv igjen';

  @override
  String get offlineBanner => 'Ingen tilkobling';

  @override
  String get errorNetwork =>
      'Ingen internettforbindelse. Sjekk nettverket og prøv igjen.';

  @override
  String get errorTimeout => 'Forespørselen tok for lang tid. Prøv igjen.';

  @override
  String get errorServer => 'Noe gikk galt hos oss. Prøv igjen senere.';

  @override
  String get errorUnauthorized => 'Økten er utløpt. Logg inn på nytt.';

  @override
  String get signedOutOnDevice =>
      'Du ble logget ut på denne enheten. Logg inn på nytt.';

  @override
  String get errorNotFound => 'Vi fant ikke det du lette etter.';

  @override
  String get errorUnknown => 'Noe gikk galt. Prøv igjen.';

  @override
  String get actionCopy => 'Kopier';

  @override
  String get toastCopied => 'Kopiert';

  @override
  String get actionContinue => 'Fortsett';

  @override
  String get actionCancel => 'Avbryt';

  @override
  String get actionClose => 'Lukk';

  @override
  String get actionGotIt => 'Skjønner';

  @override
  String get actionLater => 'Senere';

  @override
  String get actionPasteCode => 'Lim inn kode';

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
      other: '$count dager',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Ubegrenset';

  @override
  String dailyAllowance(String size) {
    return '$size per dag';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Ubegrenset · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count land',
      one: '$count land',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Hva er eSIM?';

  @override
  String get bannerEsimBody =>
      'Et digitalt SIM-kort: klart på få minutter, uten plast';

  @override
  String get bannerEsimAction => 'Slik fungerer det →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Inviter en venn – få $reward';
  }

  @override
  String get bannerInviteAction => 'Inviter →';

  @override
  String get bannerTravelTitle => 'På nett på hver reise';

  @override
  String get bannerTravelBody => 'Lokale pakker til populære reisemål';

  @override
  String get bannerTravelAction => 'Se land →';

  @override
  String get catalogEmpty => 'Ingen reisemål ennå';

  @override
  String get searchRecent => 'Siste søk';

  @override
  String get searchClear => 'Tøm';

  @override
  String get searchCountries => 'Land';

  @override
  String get searchRegions => 'Regioner';

  @override
  String searchNoResults(String query) {
    return 'Ingen treff på «$query»';
  }

  @override
  String get searchNoResultsHint =>
      'Prøv et landnavn eller en landkode, som «Tyrkia» eller «US».';

  @override
  String get searchBack => 'Tilbake';

  @override
  String get compatSheetTitle => 'Støtter telefonen min eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim kan ikke kontrollere eSIM-maskinvaren på denne iPhonen automatisk. Noen regionale modeller bruker to fysiske SIM-kort, så en eSIM-pakke fungerer kanskje ikke på denne telefonen.';

  @override
  String get compatSheetAndroid =>
      'Waysim kunne ikke bekrefte at denne enheten har eSIM. Sjekk produsentens spesifikasjoner før du kjøper en pakke.';

  @override
  String get compatUnverifiedRow => 'eSIM-støtte er ikke bekreftet';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro støtter eSIM i de fleste regioner';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro-modellene A2341, A2406 og A2407 støtter eSIM. Modellen A2408 som selges i Fastlands-Kina, Hongkong og Macao, bruker to fysiske SIM-kort. iOS deler ikke dette modellnummeret med Waysim.';

  @override
  String get compatWarningTitle => 'Telefonen din støtter kanskje ikke eSIM';

  @override
  String get compatWarningBody =>
      'Du kan fortsatt kjøpe pakken, men eSIM fungerer ikke på en telefon uten eSIM-støtte. Vil du fortsette?';

  @override
  String get actionContinueAnyway => 'Fortsett likevel';

  @override
  String get packagesUnlimited => 'Ubegrenset';

  @override
  String get packagesLimited => 'Begrenset';

  @override
  String get packagesChoose => 'Velg en pakke';

  @override
  String get esimActivatingNote =>
      'I noen land aktiveres eSIM først når du er framme og telefonen finner et lokalt nettverk. Inntil da kan det stå «Aktiverer…» i Innstillinger. Det er normalt: ikke slett eSIM.';

  @override
  String get packagesEmpty => 'Ingen pakker i denne kategorien';

  @override
  String get packageDetailsLink => 'Pakkedetaljer';

  @override
  String buyFor(String price) {
    return 'Kjøp for $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Når du bestiller, bekrefter du at enheten støtter eSIM og ikke er låst til en operatør.';

  @override
  String get oneTimePurchase =>
      'Engangskjøp – ikke abonnement og ingen automatisk fornyelse.';

  @override
  String get detailCoverage => 'Dekning';

  @override
  String get detailData => 'Data';

  @override
  String detailDataFull(String size) {
    return '$size i full hastighet';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Ubegrenset, $size per dag i full hastighet';
  }

  @override
  String get detailValidity => 'Gyldighet';

  @override
  String get detailValidityNote =>
      'Starter når eSIM kobler seg til et nettverk på reisemålet for første gang';

  @override
  String get detailNetwork => 'Nettverk';

  @override
  String get detailHotspot => 'Internettdeling';

  @override
  String get detailTopUp => 'Påfyll';

  @override
  String get detailCalls => 'Samtaler og SMS';

  @override
  String get detailInstall => 'Installasjon';

  @override
  String get detailAvailable => 'Tilgjengelig';

  @override
  String get detailUnavailable => 'Ikke tilgjengelig';

  @override
  String get detailDataOnly => 'Kun data';

  @override
  String get detailCallsIncluded => 'Inkludert';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Innen $count dager',
      one: 'Innen $count dag',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Land som dekkes';

  @override
  String get confirmTitle => 'Bekreft kjøp';

  @override
  String get confirmPrice => 'Pris';

  @override
  String get confirmBalanceNow => 'Saldo nå';

  @override
  String get confirmBalanceAfter => 'Saldo etter kjøpet';

  @override
  String get confirmConsent =>
      'Jeg vil ha eSIM utstedt med en gang og forstår at kjøpet ikke kan angres etter at det er installert. Engangskjøp – ikke abonnement og ingen automatisk fornyelse.';

  @override
  String confirmPay(String price) {
    return 'Betal $price';
  }

  @override
  String get insufficientTitle => 'Ikke nok på saldoen';

  @override
  String insufficientBody(String missing) {
    return 'Du mangler $missing for å kjøpe denne pakken.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Fyll på $amount';
  }

  @override
  String get orderPreparing => 'Gjør eSIM klart…';

  @override
  String get orderPreparingHint => 'Dette tar vanligvis noen sekunder.';

  @override
  String get orderSlow =>
      'Dette tar lengre tid enn vanlig. Vi sender et varsel når eSIM er klart.';

  @override
  String get orderFailedTitle => 'Kunne ikke fullføre bestillingen';

  @override
  String get orderFailedBody =>
      'Hvis du ble belastet, er pengene tilbakeført til saldoen din.';

  @override
  String orderPriceChanged(String price) {
    return 'Prisen er endret til $price. Se over og prøv igjen.';
  }

  @override
  String get orderBackToPlans => 'Tilbake til pakkene';

  @override
  String get actionGoToMyEsim => 'Gå til Mitt eSIM';

  @override
  String get esimReadyTitle => 'eSIM er klart!';

  @override
  String get esimReadyBody =>
      'Installer det nå mens du har Wi-Fi. Dagene i pakken begynner først å telle når du kobler til på reisemålet.';

  @override
  String get esimInstall => 'Installer eSIM';

  @override
  String get maintenanceBanner =>
      'Kjøp og påfyll er midlertidig satt på pause.';

  @override
  String get errorMaintenance =>
      'Kjøp er midlertidig satt på pause. Prøv igjen senere.';

  @override
  String get errorPackageUnavailable =>
      'Denne pakken er ikke lenger tilgjengelig.';

  @override
  String get errorOrderFailed =>
      'Bestillingen kunne ikke fullføres. Hvis du ble belastet, er pengene tilbakeført til saldoen din.';

  @override
  String get errorTooManyRequests => 'For mange forespørsler. Vent litt.';

  @override
  String get errorOtpDailyLimit =>
      'Du har nådd dagens grense for innloggingskoder til denne e-posten. Prøv igjen i morgen.';

  @override
  String get errorAppCheckFailed =>
      'Vi kunne ikke bekrefte denne kopien av appen. Oppdater Waysim eller prøv igjen senere.';

  @override
  String get errorBoundToOtherDevice =>
      'Dette eSIM er allerede knyttet til en annen enhet.';

  @override
  String get agoJustNow => 'akkurat nå';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count min siden',
      one: 'for $count min siden',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count t siden',
      one: 'for $count t siden',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count dager siden',
      one: 'for $count dag siden',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'Behandles';

  @override
  String get statusNotInstalled => 'Ikke installert';

  @override
  String get statusInstalled => 'Installert';

  @override
  String get statusActive => 'Aktiv';

  @override
  String get statusUsedUp => 'Brukt opp';

  @override
  String get statusExpired => 'Utløpt';

  @override
  String get statusFailedRefunded => 'Mislyktes, refundert';

  @override
  String get myEsimArchiveEmpty => 'Arkivet er tomt';

  @override
  String esimLeftOf(String left, String total) {
    return '$left av $total igjen';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager igjen',
      one: '$count dag igjen',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Installer innen $date';
  }

  @override
  String get esimValidityFromFirst =>
      'Gyldigheten starter ved første tilkobling';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Oppdatert $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Oppdatert $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count land',
      one: '$count land',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Installer';

  @override
  String get howTitle => 'Slik fungerer eSIM';

  @override
  String get howStep1Title => 'Velg en pakke';

  @override
  String get howStep1Body =>
      'Finn reisemålet ditt og velg datamengden og antall dager du trenger.';

  @override
  String get howStep2Title => 'Betal for pakken';

  @override
  String get howStep2Body =>
      'Betal med kort eller fra saldoen – med ett trykk.';

  @override
  String get howStep3Title => 'Installer før du reiser';

  @override
  String get howStep3Body =>
      'Skann QR-koden eller installer med ett trykk mens du har Wi-Fi. Ikke slett eSIM etterpå.';

  @override
  String get howStep4Title => 'Slå det på når du lander';

  @override
  String get howStep4Body =>
      'Velg Waysim-eSIM for mobildata og slå på dataroaming for det.';

  @override
  String get esimDetailTitle => 'eSIM-detaljer';

  @override
  String get installOneTap => 'Installer med ett trykk';

  @override
  String installOneTapNote(String date) {
    return 'For iPhone med iOS 17.4 eller nyere · Installer innen $date';
  }

  @override
  String get installByQr => 'Installer med QR-kode';

  @override
  String get installQrNote =>
      'Skann QR-koden med kameraet på telefonen du skal reise med: åpne denne skjermen på en annen enhet eller skriv ut koden.';

  @override
  String get installQrRetryNote =>
      'Hvis installasjonen mislykkes uten melding om ugyldig kode, vent 5 minutter og prøv én gang til. Hvis koden ikke lenger er gyldig, kontakt kundestøtte for å få en ny.';

  @override
  String get installArrivalNote =>
      'eSIM kobler til når du kommer fram og telefonen finner et lokalt nettverk.';

  @override
  String get installStuckNote =>
      'Har installasjonen stoppet på «Kobler til»? Lukk den og sjekk Innstillinger → Mobilnett. Hvis eSIM ligger der, ikke slett det. Hvis iPhone sier at koden ikke lenger er gyldig, ikke prøv den igjen, men kontakt kundestøtte for å få en ny.';

  @override
  String get installAlreadyIssued =>
      'Dette eSIM er allerede merket som installert eller aktivt. Sjekk Innstillinger → Mobilnett. Hvis det mangler, kan koden være brukt; kontakt kundestøtte for å få en ny. Ikke slett et eSIM som allerede er på telefonen.';

  @override
  String get installLinkFailed =>
      'Kunne ikke åpne installasjonen. Bruk QR-koden eller manuell installasjon nedenfor.';

  @override
  String get installManual => 'Manuell installasjon';

  @override
  String get esimSmdp => 'SM-DP+-adresse';

  @override
  String get esimActivationCode => 'Aktiveringskode';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Fullstendig aktiveringskode';

  @override
  String get esimFullActivationCodeHint =>
      'På Samsung/Android: velg Legg til eSIM → Skann QR-kode → Skriv inn aktiveringskode manuelt, og lim inn hele koden ovenfor, som starter med LPA:1\$. Menynavnene kan variere mellom telefoner.';

  @override
  String get installManualIosHint =>
      'På iPhone: åpne Innstillinger → Mobilnett → Legg til eSIM → Bruk QR-kode → Angi detaljer manuelt. Lim inn SM-DP+-adressen og aktiveringskoden ovenfor, og la bekreftelseskoden stå tom.';

  @override
  String get esimKeepWarning =>
      'Ikke slett eSIM fra telefonen mens pakken er aktiv. Du kan bare installere det på nytt på samme telefon.';

  @override
  String get esimRoamingWarning =>
      'Slå av dataroaming på hoved-SIM-et for å unngå roaminggebyrer fra operatøren hjemme.';

  @override
  String get instructionsTitle => 'Veiledning';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Koble til Wi-Fi.';

  @override
  String get iosStep2 => 'Åpne Innstillinger → Mobilnett → Legg til eSIM.';

  @override
  String get iosStep3 => 'Velg «Bruk QR-kode» eller «Angi detaljer manuelt».';

  @override
  String get iosStep4 =>
      'Kall linjen «Waysim». Behold hovednummeret ditt til samtaler og iMessage.';

  @override
  String get iosStep5 =>
      'Når du lander, slår du på Waysim-linjen og Dataroaming og velger den for mobildata.';

  @override
  String get androidStep1 => 'Koble til Wi-Fi.';

  @override
  String get androidStep2 =>
      'Finn SIM-behandling eller SIM-kort i Innstillinger, og velg Legg til eSIM (menynavn varierer).';

  @override
  String get androidStep3 =>
      'Velg «Skann QR-kode». Hvis du ikke kan skanne, trykk på manuell inntasting under skanneren og lim inn hele aktiveringskoden ovenfor.';

  @override
  String get androidStep4 =>
      'Kall linjen «Waysim» og behold hoved-SIM-et til samtaler.';

  @override
  String get androidStep5 =>
      'Når du lander, slår du på Waysim-linjen og Dataroaming og bruker den til mobildata.';

  @override
  String get usageTitle => 'Databruk';

  @override
  String get usageUnlimitedNote =>
      'Ubegrenset pakke – bruken vises av operatøren';

  @override
  String get topUpPackage => 'Fyll på pakken';

  @override
  String get topUpPlansTitle => 'Legg til data';

  @override
  String get topUpPlansSubtitle =>
      'Velg en pakke som skal legges til dette eSIM';

  @override
  String get topUpPlansEmpty =>
      'Det finnes ingen tilleggspakker for dette eSIM.';

  @override
  String get topUpAddedTitle => 'Pakke lagt til';

  @override
  String get topUpAddedBody =>
      'De nye dataene og dagene er nå på eSIM-et ditt.';

  @override
  String get loginTitle => 'Logg inn eller registrer deg';

  @override
  String get loginBody =>
      'Vi sender en 6-sifret kode til e-posten din. Du trenger ikke passord.';

  @override
  String get emailLabel => 'E-post';

  @override
  String get emailHint => 'navn@example.com';

  @override
  String get demoAccounts => 'Testkontoer';

  @override
  String get demoNewAccount => 'Ny konto';

  @override
  String get demoExistingAccount => 'Konto med historikk';

  @override
  String demoCodeHint(String code) {
    return 'Testkode: $code (ingen e-post sendes)';
  }

  @override
  String get inviteLabel => 'Invitasjonskode (valgfritt)';

  @override
  String get termsConsent =>
      'Jeg er 18 år eller eldre og godtar Bruksvilkårene. Hvordan vi behandler data, står i Personvernerklæringen.';

  @override
  String get termsConsentStart => 'Jeg er 18 år eller eldre og godtar ';

  @override
  String get termsOfUseLink => 'Bruksvilkårene';

  @override
  String get termsConsentMiddle => '. Hvordan vi behandler data, står i ';

  @override
  String get privacyPolicyLink => 'Personvernerklæringen';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Skriv inn en gyldig e-postadresse';

  @override
  String get loginErrorTerms => 'Godta vilkårene for å fortsette';

  @override
  String get codeTitle => 'Skriv inn koden';

  @override
  String get codeInstructions =>
      'Skriv inn den 6-sifrede koden for å fortsette.';

  @override
  String get codeLabel => 'Kode fra e-posten';

  @override
  String resendIn(String time) {
    return 'Send på nytt om $time';
  }

  @override
  String get resendNow => 'Send på nytt';

  @override
  String get changeEmail => 'Endre e-post';

  @override
  String get checkSpam => 'Ingen e-post? Sjekk søppelposten.';

  @override
  String get codeErrorWrong => 'Feil kode. Prøv igjen.';

  @override
  String get codeErrorExpired => 'Koden er utløpt. Be om en ny.';

  @override
  String get codeErrorTooMany => 'For mange forsøk. Prøv igjen senere.';

  @override
  String get nameTitle => 'Hva skal vi kalle deg?';

  @override
  String get nameBody => 'Valgfritt – vi bruker det når vi hilser på deg.';

  @override
  String get nameHint => 'Navnet ditt';

  @override
  String get actionSkip => 'Hopp over';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Fyll på';

  @override
  String get orders => 'Bestillinger';

  @override
  String get inviteFriends => 'Inviter venner';

  @override
  String get myDevices => 'Mine enheter';

  @override
  String get deleteAccount => 'Slett konto';

  @override
  String get signOut => 'Logg ut';

  @override
  String get signOutConfirmTitle => 'Logge ut?';

  @override
  String get signOutConfirmBody =>
      'Er du sikker på at du vil logge ut av kontoen din?';

  @override
  String get settingsNotifications => 'Varsler';

  @override
  String get notifEsimTitle => 'Varsler';

  @override
  String get notifEsimBody => 'eSIM-status, saldo og databruk';

  @override
  String get notifNewsTitle => 'Nyheter og tilbud';

  @override
  String get notifNewsBody => 'Rabatter og nye land';

  @override
  String aboutVersion(String version, String build) {
    return 'Versjon $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobilt internett til reisen';

  @override
  String get aboutApp => 'Om appen';

  @override
  String get devicesTitle => 'Mine enheter';

  @override
  String get devicesNote =>
      'Administrer enhetene som er logget inn på kontoen din.';

  @override
  String get deviceRemove => 'Fjern enhet';

  @override
  String get deviceRemoveTitle => 'Fjerne denne enheten?';

  @override
  String deviceRemoveBody(String device) {
    return 'Logge ut av Waysim på $device? Du kan logge inn igjen på enheten.';
  }

  @override
  String get deviceRemoved => 'Enhet fjernet.';

  @override
  String get deviceThis => 'Denne enheten';

  @override
  String deviceLastSeen(String ago) {
    return 'Sist aktiv $ago';
  }

  @override
  String get deleteTitle => 'Slett konto';

  @override
  String get deleteWarnTitle => 'Dette kan ikke angres';

  @override
  String deleteBullet1(String balance) {
    return 'Saldoen din ($balance) og bonusene går tapt.';
  }

  @override
  String get deleteBullet2 =>
      'Pakker som ikke er installert ennå, kanselleres uten refusjon.';

  @override
  String get deleteBullet3 =>
      'eSIM som allerede er installert, virker til pakken er slutt.';

  @override
  String get deleteBullet4 =>
      'Personopplysninger anonymiseres innen 30 dager. Betalingsopplysninger lagres så lenge loven krever det.';

  @override
  String get deleteRefundNote =>
      'Vil du ha refundert et ubrukt påfyll? Kontakt kundestøtte før du sletter.';

  @override
  String get deleteSupportLink => 'Kontakt kundestøtte';

  @override
  String deleteCodeBody(String email) {
    return 'Bekreft med den 6-sifrede koden vi sendte til $email.';
  }

  @override
  String get deleteConfirm => 'Slett kontoen min';

  @override
  String get deleteDone => 'Konto slettet';

  @override
  String get topUpTitle => 'Fyll på saldo';

  @override
  String get topUpCurrentBalance => 'Nåværende saldo';

  @override
  String get topUpChooseAmount => 'Velg beløp';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Skriv inn et beløp fra $min til $max';
  }

  @override
  String get topUpMethod => 'Betalingsmåte';

  @override
  String get topUpNote =>
      'Saldoen kan bare brukes på eSIM-pakker og kan ikke tas ut. Et ubrukt påfyll kan refunderes etter refusjonsreglene. Betalingstjenesten kan ta et gebyr.';

  @override
  String topUpButton(String amount) {
    return 'Fyll på $amount';
  }

  @override
  String get contactsTitle => 'Kontakt oss';

  @override
  String get topUpDoneTitle => 'Saldo fylt på';

  @override
  String topUpDoneBody(String amount) {
    return '$amount er lagt til saldoen din.';
  }

  @override
  String get actionDone => 'Ferdig';

  @override
  String get topUpExpiredTitle => 'Betalingen er utløpt';

  @override
  String get topUpExpiredBody =>
      'Betalingen ble ikke fullført. Start på nytt for å betale.';

  @override
  String get actionTryAgain => 'Prøv igjen';

  @override
  String get ordersTitle => 'Bestillinger';

  @override
  String get ordersTabPurchases => 'Kjøp';

  @override
  String get ordersTabTopUps => 'Påfyll';

  @override
  String get ordersTabActivity => 'Aktivitet';

  @override
  String get ordersEmptyPurchases => 'Ingen kjøp ennå';

  @override
  String get ordersEmptyTopUps => 'Ingen påfyll ennå';

  @override
  String get ordersEmptyActivity => 'Ingen saldoaktivitet ennå';

  @override
  String get paymentDetailTitle => 'Betalingsdetaljer';

  @override
  String get paymentDetailTransaction => 'Transaksjonsdetaljer';

  @override
  String get orderDetailTitle => 'Bestillingsdetaljer';

  @override
  String get activityDetailTitle => 'Aktivitetsdetaljer';

  @override
  String get detailOrderNumber => 'Bestillingsnummer';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Pakke';

  @override
  String get detailFailureReason => 'Årsak til feil';

  @override
  String get detailCompletedAt => 'Fullført';

  @override
  String get detailEsimId => 'eSIM-ID';

  @override
  String get detailOrderId => 'Bestillings-ID';

  @override
  String get detailViewEsim => 'Vis eSIM';

  @override
  String get detailType => 'Type';

  @override
  String get detailNote => 'Merknad';

  @override
  String get detailBalanceAfter => 'Saldo etter';

  @override
  String get detailReference => 'Relatert oppføring';

  @override
  String get detailEntryId => 'Aktivitets-ID';

  @override
  String get detailViewReference => 'Vis relaterte detaljer';

  @override
  String get paymentDetailTopUpAmount => 'Påfyllingsbeløp';

  @override
  String get paymentDetailNumber => 'Betalingsnummer';

  @override
  String get paymentDetailDate => 'Opprettet';

  @override
  String get paymentDetailCredited => 'Lagt til saldoen';

  @override
  String get paymentDetailCreditedAt => 'Kreditert';

  @override
  String get paymentDetailId => 'Betalings-ID';

  @override
  String get paymentDetailReview =>
      'Betalingen må kontrolleres manuelt før saldoen kan oppdateres.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Bestilling $number · $date';
  }

  @override
  String get orderCompleted => 'Fullført';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Pakkepåfyll · $place +$plan';
  }

  @override
  String get referralTitle => 'Inviter venner';

  @override
  String referralHeroTitle(String reward) {
    return 'Få $reward for hver venn';
  }

  @override
  String referralHeroBody(String reward) {
    return 'En venn registrerer seg med koden din – du får $reward på saldoen.';
  }

  @override
  String get referralYourCode => 'Din kode';

  @override
  String get referralShare => 'Del invitasjon';

  @override
  String referralShareText(String code) {
    return 'Skal du snart ut å reise? Se eSIM-pakkene hos Waysim. Bruk invitasjonskoden min når du registrerer deg:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Skal du snart ut å reise? Se eSIM-pakkene hos Waysim. Registrer deg med invitasjonslenken min:\n$link\n\nInvitasjonskode: $code';
  }

  @override
  String get referralStatInvited => 'Invitert';

  @override
  String get referralStatCredited => 'Kreditert';

  @override
  String get referralStatPending => 'Til kontroll';

  @override
  String get referralStatRejected => 'Avvist';

  @override
  String get referralRulesTitle => 'Regler';

  @override
  String get referralRule1 =>
      'Bonusen kan bare brukes på eSIM-pakker og kan ikke tas ut.';

  @override
  String get referralRule2 =>
      'Bare nye Waysim-brukere teller – én bonus per enhet.';

  @override
  String get referralRule3 => 'Maks 10 bonuser i måneden.';

  @override
  String get referralRule4 =>
      'Invitasjoner kontrolleres automatisk. Invitasjoner til deg selv og falske kontoer avvises.';

  @override
  String get referralRule5 =>
      'Bonusbeløpet låses når vennen din registrerer seg.';

  @override
  String get referralFullTerms => 'Fullstendige vilkår';

  @override
  String get referralYourInvites => 'Dine invitasjoner';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward kreditert';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Registrert: $date';
  }

  @override
  String get referralEmpty => 'Ingen invitasjoner ennå';

  @override
  String get supportSheetTitle => 'Hva kan vi hjelpe med?';

  @override
  String get supportAiTitle => 'AI-chat på nett';

  @override
  String get supportAiBody => 'Svar med en gang, døgnet rundt';

  @override
  String get supportMailTitle => 'Skriv til oss';

  @override
  String get supportMailBody => 'Et menneske svarer på e-post';

  @override
  String supportMailSubject(String id) {
    return 'Waysim – henvendelse, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Beskriv spørsmålet ditt her.\n\n— Tekniske detaljer —\nID: $id\nApp: $app\nSystem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Fant ingen e-postapp. Adressen vår er $email.';
  }

  @override
  String get actionCopyAddress => 'Kopier adresse';

  @override
  String get chatTitle => 'Waysim-assistent';

  @override
  String get chatBadge => 'Drevet av AI';

  @override
  String get chatDisclaimer =>
      'AI kan gjøre feil. Den kan ikke se betalingene dine eller endre saldoen. Ikke send passord eller kortopplysninger.';

  @override
  String get chatGreeting =>
      'Hei! Jeg er AI-assistenten til Waysim. Spør meg om valg av pakke, installasjon av eSIM eller tilkobling i utlandet.';

  @override
  String get chatChipInstall => 'Hvordan installerer jeg eSIM?';

  @override
  String get chatChipChoose => 'Hvilken pakke bør jeg velge?';

  @override
  String get chatChipNetwork => 'eSIM-et kobler ikke til';

  @override
  String get chatNotHelped => 'Hjalp det ikke?';

  @override
  String get chatContactHuman => 'Kontakt kundestøtte';

  @override
  String get chatInputHint => 'Skriv en melding';

  @override
  String get chatHistoryNote => 'Chathistorikken lagres i 30 dager';

  @override
  String get updateRequiredTitle => 'Oppdater appen';

  @override
  String get updateRequiredBody =>
      'Denne versjonen støttes ikke lenger. Oppdater Waysim for å fortsette å kjøpe og bruke eSIM.';

  @override
  String get updateRequiredAction => 'Oppdater';

  @override
  String get integrityWarningTitle => 'Denne enheten kan ikke tjene vervebonus';

  @override
  String get integrityWarningBody =>
      'Telefonen ser ut til å være modifisert (root, jailbreak eller emulator). Alt annet fungerer som vanlig.';

  @override
  String get noConnectionTitle => 'Du er frakoblet';

  @override
  String get noConnectionBody =>
      'Waysim trenger internett for å laste inn pakker og eSIM. Sjekk Wi‑Fi eller mobildata og prøv igjen.';

  @override
  String get noConnectionWaiting => 'Venter på tilkobling…';

  @override
  String get noConnectionContinue => 'Fortsett frakoblet';

  @override
  String get statusSuspended => 'Suspendert';

  @override
  String get statusCancelled => 'Kansellert';

  @override
  String get statusRevoked => 'Tilbakekalt';

  @override
  String get statusFailed => 'Mislyktes';

  @override
  String get paymentReview => 'Betaling til kontroll';

  @override
  String get paymentPending => 'Venter';

  @override
  String get supportTeam => 'Kundestøtte';

  @override
  String get supportLiveDisclaimer =>
      'Meldingene dine går til kundestøtten i Waysim.';

  @override
  String get supportLiveGreeting =>
      'Send oss spørsmålet ditt om Waysim eller eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Ugyldig invitasjonskode. Sjekk den og prøv igjen.';

  @override
  String get paymentFailed => 'Betalingen ble ikke fullført';

  @override
  String get paymentFailedBody =>
      'Betalingen ble ikke fullført. Kontakt kundestøtte hvis du ble belastet.';

  @override
  String get activationOnInstall => 'Starter når eSIM installeres.';

  @override
  String get notifPromptTitle =>
      'Tillat varsler for å få mest mulig ut av Waysim';

  @override
  String get notifPromptBody =>
      'Få beskjed blant annet når du har lite data igjen. Vi sender også tilbud av og til – du kan endre dette når som helst i profilen.';

  @override
  String get notifPromptLater => 'Kanskje senere';

  @override
  String get notifPromptEnable => 'Slå på';

  @override
  String get compatNoRow => 'Enheten din støtter ikke eSIM';

  @override
  String get compatNoSheetTitle => 'Sjekk enheten';

  @override
  String get compatNoBody =>
      'Du kan kanskje ikke bruke Waysim på denne enheten.';

  @override
  String get compatNoOtherLead => 'Hvis du kjøper til en annen enhet, ';

  @override
  String get compatNoOtherBold =>
      'må du passe på at den støtter eSIM og ikke er låst til en operatør eller et nettverk.';

  @override
  String get compatYesRow => 'Enheten din støtter eSIM';

  @override
  String get compatYesLead =>
      'Flott! Hvis du fikk enheten gjennom en mobiloperatør, ';

  @override
  String get compatYesBold =>
      'må du passe på at den ikke er låst til en operatør eller et nettverk.';

  @override
  String get compatLockTitle =>
      'Slik sjekker du om enheten er låst til en operatør eller et nettverk';

  @override
  String get compatLockIos =>
      'Åpne Innstillinger → Generelt → Om. Ved operatørlås skal det stå «Ingen SIM-begrensninger». En operatørlås kan hindre at et reise-eSIM fungerer.';

  @override
  String get compatLockAndroid =>
      'Åpne innstillingene på enheten og se etter SIM-, operatør- eller nettverkslås (for eksempel Innstillinger → Tilkoblinger → SIM-behandling). Hvis det ikke vises noen lås eller begrensning, er alt klart!';

  @override
  String get compatLockTip =>
      'Hvis det vises en lås eller begrensning, må du kanskje kontakte mobiloperatøren.';

  @override
  String get compatNoCheckDevices => 'Se støttede enheter';

  @override
  String get installTroubleTitle => 'Fungerer ikke installasjonen?';

  @override
  String get installTroubleStep1 => 'Bruk et stabilt Wi-Fi og slå av VPN.';

  @override
  String get installTroubleStep2 =>
      'Sjekk Innstillinger → Mobilnett først. Hvis eSIM allerede ligger der, ikke slett det. Hvis det ikke er der, og det ikke kom feil om ugyldig kode, start telefonen på nytt og prøv én gang til.';

  @override
  String get installTroubleStepResetIos =>
      'Bare hvis selve Wi-Fi eller mobildata svikter: Innstillinger → Generelt → Overfør eller nullstill iPhone → Nullstill → Nullstill nettverksinnstillinger. Dette fjerner lagrede Wi-Fi-passord. Det kan ikke rette en ugyldig eSIM-kode.';

  @override
  String get installTroubleStepResetAndroid =>
      'Bare hvis selve Wi-Fi eller mobildata svikter: Innstillinger → System → Alternativer for tilbakestilling → Tilbakestill Wi-Fi, mobil og Bluetooth. Dette fjerner lagrede Wi-Fi-passord. Det kan ikke rette en ugyldig eSIM-kode.';

  @override
  String get installTroubleStep4 =>
      'Hvis telefonen sier at koden ikke lenger er gyldig, ikke prøv samme QR-kode eller manuelle kode igjen. Kontakt kundestøtte for å få en ny; ikke slett et eSIM som allerede er på telefonen.';

  @override
  String get installTroubleStep5 =>
      'Går det fortsatt ikke? Kontakt kundestøtte fra appen.';

  @override
  String installStuckTitle(int minutes) {
    return 'Har installert i $minutes min';
  }

  @override
  String get installStuckBody =>
      'Lukk installasjonen og sjekk Innstillinger → Mobilnett. Hvis telefonen sier at koden ikke lenger er gyldig, kontakt kundestøtte for å få en ny. Nullstilling av nettverket fornyer ikke koden.';

  @override
  String get installStuckRestart => 'Start tidtakeren på nytt';

  @override
  String get installCancelledByProvider =>
      'Dette eSIM er merket som kansellert. Nullstilling av nettverket kan ikke gjenopprette koden. Kontakt kundestøtte for hjelp.';

  @override
  String get installNetworkResetGuide => 'Trinn for nettverksnullstilling';

  @override
  String get installNetworkResetWarning =>
      'Nullstill nettverksinnstillinger sletter ikke lagrede eSIM. Det fjerner lagrede Wi-Fi-passord og nullstiller mobil-, VPN- og APN-innstillinger, så forbindelsen kan bli brutt en kort stund. Ikke velg Slett alle eSIM.';

  @override
  String get installNetworkResetSettingsHint =>
      'På iPhone åpner dette Waysim-innstillingene. Trykk på Innstillinger øverst til venstre, og deretter Generelt → Overfør eller nullstill iPhone → Nullstill → Nullstill nettverksinnstillinger.';

  @override
  String get installResetStep1 => 'Åpne Innstillinger på iPhone';

  @override
  String get installResetStep2 => 'Generelt';

  @override
  String get installResetStep3 => 'Overfør eller nullstill iPhone';

  @override
  String get installResetStep4 => 'Nullstill';

  @override
  String get installResetStep5 => 'Nullstill nettverksinnstillinger';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Er eSIM installert? Hvis det har stoppet opp, åpne appen for å se hva du kan gjøre.';

  @override
  String get installOpenSettings => 'Åpne Innstillinger';

  @override
  String get installOpenSettingsHint => 'Åpner Innstillinger på telefonen.';

  @override
  String get cardWaitingTitle => 'Bekrefter betalingen';

  @override
  String get cardWaitingBody =>
      'Dette tar vanligvis noen sekunder. Skjermen oppdateres av seg selv.';

  @override
  String get cardProcessingTitle => 'Betalingen behandles';

  @override
  String get cardProcessingBody =>
      'Dette tar lengre tid enn vanlig. Du kan lukke denne skjermen – vi sender et varsel når betalingen er gått gjennom.';

  @override
  String get cardFailedBody =>
      'Betalingen gikk ikke gjennom. Prøv igjen eller bruk et annet kort.';

  @override
  String get cardOnBalanceBody =>
      'Vi kunne ikke fullføre bestillingen, så betalingen er lagt til saldoen din. Velg en pakke på nytt og betal med saldoen.';

  @override
  String get paymentRefunded => 'Refundert';

  @override
  String get paymentCardRefund => 'Refusjon til kort';

  @override
  String get paymentOrderTitle => 'eSIM-kjøp';

  @override
  String get orderTopUpTitle => 'Påfyll av saldo';

  @override
  String get onboardingLandedTitle => 'Du har landet.\nDet har ikke internett.';

  @override
  String get onboardingLandedBody =>
      'Kartet laster ikke, du får ikke bestilt taxi, og Wi-Fi på flyplassen ber deg registrere deg igjen.';

  @override
  String get onboardingLandedAction => 'Kjent. Hva nå?';

  @override
  String get onboardingWhereTitle => 'Hvor går turen?';

  @override
  String get onboardingWhereBody =>
      'Over 200 land og regioner. Velg reisemål og pakke med noen få trykk.';

  @override
  String get onboardingEsimTitle => 'Ingen plast.\nIngen binders.';

  @override
  String get onboardingEsimBody =>
      'eSIM-et installeres rett fra appen på et par minutter. Enklest hjemme på Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'Landet –\nog allerede på nett';

  @override
  String get onboardingOnlineBody =>
      'Slå på Waysim-eSIM-et, så virker kart, chat og taxi med en gang.';

  @override
  String get onboardingNext => 'Neste';

  @override
  String get onboardingStart => 'Kom i gang';

  @override
  String topUpStorePrice(String price) {
    return 'Du betaler $price';
  }

  @override
  String get topUpUnavailable =>
      'Påfylling er midlertidig utilgjengelig. Prøv igjen senere.';

  @override
  String get achievements => 'Prestasjoner';

  @override
  String get friends => 'Venner';

  @override
  String get myTickets => 'Mine billetter';

  @override
  String levelLabel(int level) {
    return 'Nivå $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mynter',
      one: '$count mynt',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Året ditt slutter $date. Tid igjen: $days. Deretter starter nivåene på nytt.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'eSIM som mangler til nivå $level: $count';
  }

  @override
  String get levelTop => 'Du har fullført hele ruten';

  @override
  String levelNeed(int count) {
    return 'eSIM som skal installeres: $count';
  }

  @override
  String get levelsTitle => 'Nivåer';

  @override
  String get ticketsEmpty =>
      'En billett dukker opp når du installerer et eSIM. Billetter nullstilles aldri.';

  @override
  String get allTickets => 'Alle billetter';

  @override
  String get statTrips => 'Reiser';

  @override
  String get statData => 'Data';

  @override
  String get statDays => 'Dager på nett';

  @override
  String get rulesTitle => 'Hva som teller';

  @override
  String ruleLevel(String price) {
    return 'eSIM fra $price, kjøpt med penger og installert, teller mot nivået ditt.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Når en venn installerer gaven din fra $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Invitert venn etter første eSIM fra $price: $inviter til deg, $invitee til vennen. Belønnede invitasjoner per år: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Etter siste nivå gir et eSIM fra $price til et nytt land $coins. Hvert land én gang i året.';
  }

  @override
  String ruleCoins(String price) {
    return '1 mynt = $price. Mynter gjelder bare eSIM: de kan ikke tas ut eller sendes.';
  }

  @override
  String get ruleOrder =>
      'En bestilling betalt med mynter teller ikke mot nivået og gir ingen nye mynter.';

  @override
  String get ruleRefund =>
      'Ved refusjon får du brukte mynter tilbake, og belønninger for det eSIM-et trekkes tilbake.';

  @override
  String get ruleReset =>
      'Nivåene starter på nytt én gang i året. Mynter og billetter beholdes.';

  @override
  String get coinHistory => 'Historikk';

  @override
  String get coinHistoryEmpty => 'Ingen mynter ennå';

  @override
  String get coinSpend => 'Bruk på et eSIM';

  @override
  String get coinKindLevel => 'Nytt nivå';

  @override
  String get coinKindGift => 'Gave installert';

  @override
  String get coinKindReferral => 'Invitasjon';

  @override
  String get coinKindCountry => 'Nytt land';

  @override
  String get coinKindSpend => 'Betalt med mynter';

  @override
  String get coinKindReturn => 'Mynter tilbake';

  @override
  String get coinKindClawback => 'Belønning trukket tilbake';

  @override
  String get coinKindAdjustment => 'Justering';

  @override
  String get yourFriendId => 'Din ID for venner';

  @override
  String get addFriend => 'Legg til venn';

  @override
  String get friendIdHint =>
      'Skriv inn vennens ID. Den står øverst på profilen.';

  @override
  String get friendIdField => 'Vennens ID';

  @override
  String get actionFind => 'Finn';

  @override
  String get friendNotFound => 'Den ID-en finnes ikke. Sjekk og prøv igjen.';

  @override
  String get sendRequest => 'Send forespørsel';

  @override
  String get requestSent => 'Forespørsel sendt';

  @override
  String get friendRequestIncoming => 'vil legge deg til som venn';

  @override
  String get alreadyFriends => 'Dere er allerede venner';

  @override
  String get thisIsYou => 'Dette er din egen ID';

  @override
  String get actionAccept => 'Godta';

  @override
  String get actionDecline => 'Avslå';

  @override
  String get actionCancelRequest => 'Avbryt forespørsel';

  @override
  String get friendsEmptyTitle => 'Reis sammen';

  @override
  String get friendsEmptyBody =>
      'Legg til venner med ID, se nivåene deres og gi dem eSIM i gave.';

  @override
  String get friendRemove => 'Fjern fra venner';

  @override
  String get friendBlock => 'Blokker';

  @override
  String get friendUnblock => 'Opphev blokkering';

  @override
  String friendRemoveBody(String name) {
    return '$name forsvinner fra vennene dine.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name kan ikke sende deg forespørsler eller gaver.';
  }

  @override
  String get blockedTitle => 'Blokkerte';

  @override
  String get blockedEmpty => 'Du har ikke blokkert noen';

  @override
  String get giveEsim => 'Gi et eSIM';

  @override
  String get myGifts => 'Mine gaver';

  @override
  String get giftsSent => 'Sendt';

  @override
  String get giftsReceived => 'Mottatt';

  @override
  String get giftsEmpty => 'Ingen gaver ennå';

  @override
  String giftTo(String name) {
    return 'til $name';
  }

  @override
  String giftFrom(String name) {
    return 'Gave fra $name';
  }

  @override
  String get giftStatusPending => 'Venter';

  @override
  String giftSentYou(String name) {
    return '$name har sendt deg en gave';
  }

  @override
  String get giftOpen => 'Åpne gaven';

  @override
  String get giftDaysStart => 'Dagene starter når du kobler til der.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins når $name installerer den';
  }

  @override
  String get giftOnTheWay => 'Gaven er på vei';

  @override
  String giftNotified(String name) {
    return '$name har nettopp fått beskjed.';
  }

  @override
  String giftSentTo(String name) {
    return 'Gave til $name er sendt';
  }

  @override
  String get someFriend => 'en venn';

  @override
  String get checkoutForFriend => 'Dette eSIM-et er til en venn';

  @override
  String get checkoutOneMore => 'Ett til for en venn';

  @override
  String get checkoutChooseFriend => 'Velg en venn';

  @override
  String get checkoutNoFriends => 'Legg til en venn først for å sende en gave.';

  @override
  String giftPaper(int number) {
    return 'Gavepapir $number';
  }

  @override
  String get giftMessage => 'Legg til en hilsen';

  @override
  String checkoutUseCoins(int count) {
    return 'Bruk mynter: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Dekker $value av $price';
  }

  @override
  String get checkoutYourEsim => 'Ditt eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Gave til $name';
  }

  @override
  String get checkoutToPay => 'Å betale';

  @override
  String checkoutPayCoins(int count) {
    return 'Betal med mynter: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Telefonen til $name støtter kanskje ikke eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 på nivået etter installasjon';

  @override
  String get checkoutTooCheap =>
      'Dette eSIM-et er for billig til å telle for nivåer og mynter';

  @override
  String get errorNotFriends => 'Du kan bare sende gaver til venner.';

  @override
  String get errorFriendBlocked => 'Denne personen er blokkert.';

  @override
  String get errorFriendLimit => 'Du har nådd grensen for venner.';

  @override
  String get errorGiftUnavailable => 'Denne gaven er ikke tilgjengelig.';

  @override
  String get errorInsufficientCoins => 'Ikke nok Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'Du er nå: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Ny billett: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name har installert gaven din';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Du har nå $coins.';
  }

  @override
  String get eventSeasonTitle => 'Nytt år, ny rute';

  @override
  String eventSeasonBody(int level) {
    return 'Du endte på nivå $level. Nivåer og belønninger starter på nytt.';
  }

  @override
  String get eventSeasonKeep => 'Mynter og billetter beholdes.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins for en venn';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Vennen din får $coins. Dere får begge når vennens første eSIM fra $price er installert.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Belønnede invitasjoner per år: $count';
  }

  @override
  String get scanQr => 'Skann QR-kode';

  @override
  String get scanQrNoCamera =>
      'Ingen tilgang til kameraet. Tillat det i telefonens innstillinger, eller skriv inn ID-en.';

  @override
  String get friendQrHint =>
      'Vennen din kan skanne denne koden for å legge deg til';

  @override
  String get photoTitle => 'Profilbilde';

  @override
  String get photoVisible => 'Vennene dine ser det.';

  @override
  String get photoChoose => 'Velg et bilde';

  @override
  String get photoRemove => 'Fjern bildet';

  @override
  String get photoFailed => 'Bildet kunne ikke åpnes. Prøv et annet.';
}
