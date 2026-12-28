// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Hjem';

  @override
  String get tabMyEsim => 'Mit eSIM';

  @override
  String get tabProfile => 'Profil';

  @override
  String greetingNamed(String name) {
    return 'Hej, $name!';
  }

  @override
  String get greeting => 'Hej!';

  @override
  String get signIn => 'Log ind';

  @override
  String get searchHint => 'Hvor skal du bruge et eSIM?';

  @override
  String get supportFabLabel => 'Support';

  @override
  String get homeLocal => 'Lokalt';

  @override
  String get homeRegional => 'Regionalt';

  @override
  String priceFrom(String price) {
    return 'fra $price';
  }

  @override
  String get myEsimTitle => 'Mit eSIM';

  @override
  String get myEsimCurrent => 'Aktuelle';

  @override
  String get myEsimArchive => 'Arkiv';

  @override
  String get myEsimEmptyTitle => 'Ingen eSIM endnu';

  @override
  String get myEsimEmptyBody =>
      'Køb en pakke til din rejse – det tager kun et par minutter.';

  @override
  String get buyEsim => 'Få et eSIM';

  @override
  String get howEsimWorks => 'Sådan virker eSIM';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGuestTitle => 'Log ind for at købe eSIM';

  @override
  String get profileGuestBody => 'Køb, saldo og eSIM gemmes på din konto.';

  @override
  String get signUp => 'Opret konto';

  @override
  String get settings => 'Indstillinger';

  @override
  String get more => 'Mere';

  @override
  String get settingsLanguage => 'Sprog';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeLight => 'Lyst';

  @override
  String get themeDark => 'Mørkt';

  @override
  String get actionRetry => 'Prøv igen';

  @override
  String get offlineBanner => 'Ingen forbindelse';

  @override
  String get errorNetwork =>
      'Ingen internetforbindelse. Tjek dit netværk, og prøv igen.';

  @override
  String get errorTimeout => 'Anmodningen tog for lang tid. Prøv igen.';

  @override
  String get errorServer => 'Der gik noget galt hos os. Prøv igen senere.';

  @override
  String get errorUnauthorized => 'Din session er udløbet. Log ind igen.';

  @override
  String get signedOutOnDevice =>
      'Du er blevet logget ud på denne enhed. Log ind igen.';

  @override
  String get errorNotFound => 'Vi kunne ikke finde det, du ledte efter.';

  @override
  String get errorUnknown => 'Noget gik galt. Prøv igen.';

  @override
  String get actionCopy => 'Kopiér';

  @override
  String get toastCopied => 'Kopieret';

  @override
  String get actionContinue => 'Fortsæt';

  @override
  String get actionCancel => 'Annuller';

  @override
  String get actionClose => 'Luk';

  @override
  String get actionGotIt => 'Forstået';

  @override
  String get actionLater => 'Senere';

  @override
  String get actionPasteCode => 'Indsæt kode';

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
      other: '$count dage',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Ubegrænset';

  @override
  String dailyAllowance(String size) {
    return '$size om dagen';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Ubegrænset · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lande',
      one: '$count land',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Hvad er eSIM?';

  @override
  String get bannerEsimBody =>
      'Et digitalt SIM-kort: klar på få minutter, uden plastik';

  @override
  String get bannerEsimAction => 'Sådan virker det →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Inviter en ven – få $reward';
  }

  @override
  String get bannerInviteAction => 'Inviter →';

  @override
  String get bannerTravelTitle => 'Online på hver rejse';

  @override
  String get bannerTravelBody => 'Lokale pakker til populære rejsemål';

  @override
  String get bannerTravelAction => 'Se lande →';

  @override
  String get catalogEmpty => 'Ingen rejsemål endnu';

  @override
  String get searchRecent => 'Seneste søgninger';

  @override
  String get searchClear => 'Ryd';

  @override
  String get searchCountries => 'Lande';

  @override
  String get searchRegions => 'Regioner';

  @override
  String searchNoResults(String query) {
    return 'Intet fundet for “$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Prøv et landenavn eller en kode, f.eks. “Tyrkiet” eller “US”.';

  @override
  String get searchBack => 'Tilbage';

  @override
  String get compatSheetTitle => 'Understøtter min telefon eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim kan ikke automatisk kontrollere eSIM-hardwaren på denne iPhone. Nogle regionale modeller bruger to fysiske SIM-kort, så en eSIM-pakke virker måske ikke på denne telefon.';

  @override
  String get compatSheetAndroid =>
      'Waysim kunne ikke bekræfte, at denne enhed har eSIM. Tjek producentens specifikationer, før du køber en pakke.';

  @override
  String get compatUnverifiedRow => 'eSIM-understøttelse ikke bekræftet';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro understøtter eSIM i de fleste regioner';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro-modellerne A2341, A2406 og A2407 understøtter eSIM. Modellen A2408, der sælges i Kina (fastlandet), Hongkong og Macao, bruger to fysiske SIM-kort. iOS deler ikke dette modelnummer med Waysim.';

  @override
  String get compatWarningTitle => 'Din telefon understøtter måske ikke eSIM';

  @override
  String get compatWarningBody =>
      'Du kan stadig købe pakken, men eSIM virker ikke på en telefon uden eSIM-understøttelse. Vil du fortsætte?';

  @override
  String get actionContinueAnyway => 'Fortsæt alligevel';

  @override
  String get packagesUnlimited => 'Ubegrænset';

  @override
  String get packagesLimited => 'Begrænset';

  @override
  String get packagesChoose => 'Vælg en pakke';

  @override
  String get esimActivatingNote =>
      'I nogle lande aktiveres eSIM først, når du er ankommet, og telefonen finder et lokalt netværk. Indtil da kan der stå “Aktiverer…” i Indstillinger. Det er normalt: slet ikke eSIM.';

  @override
  String get packagesEmpty => 'Ingen pakker i denne kategori';

  @override
  String get packageDetailsLink => 'Pakkedetaljer';

  @override
  String buyFor(String price) {
    return 'Køb for $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Når du bestiller, bekræfter du, at din enhed understøtter eSIM og ikke er låst til et teleselskab.';

  @override
  String get oneTimePurchase =>
      'Engangskøb – intet abonnement og ingen automatisk fornyelse.';

  @override
  String get detailCoverage => 'Dækning';

  @override
  String get detailData => 'Data';

  @override
  String detailDataFull(String size) {
    return '$size ved fuld hastighed';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Ubegrænset, $size om dagen ved fuld hastighed';
  }

  @override
  String get detailValidity => 'Gyldighed';

  @override
  String get detailValidityNote =>
      'Starter, når eSIM første gang får forbindelse til et netværk på dit rejsemål';

  @override
  String get detailNetwork => 'Netværk';

  @override
  String get detailHotspot => 'Hotspot';

  @override
  String get detailTopUp => 'Tankning';

  @override
  String get detailCalls => 'Opkald og SMS';

  @override
  String get detailInstall => 'Installation';

  @override
  String get detailAvailable => 'Tilgængelig';

  @override
  String get detailUnavailable => 'Ikke tilgængelig';

  @override
  String get detailDataOnly => 'Kun data';

  @override
  String get detailCallsIncluded => 'Inkluderet';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inden for $count dage',
      one: 'Inden for $count dag',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Dækkede lande';

  @override
  String get confirmTitle => 'Bekræft køb';

  @override
  String get confirmPrice => 'Pris';

  @override
  String get confirmBalanceNow => 'Saldo nu';

  @override
  String get confirmBalanceAfter => 'Saldo efter køb';

  @override
  String get confirmConsent =>
      'Jeg vil have eSIM udstedt med det samme og forstår, at købet ikke kan annulleres, når det er installeret. Engangskøb – intet abonnement og ingen automatisk fornyelse.';

  @override
  String confirmPay(String price) {
    return 'Betal $price';
  }

  @override
  String get insufficientTitle => 'Ikke nok på saldoen';

  @override
  String insufficientBody(String missing) {
    return 'Du mangler $missing for at købe denne pakke.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Tank $amount op';
  }

  @override
  String get orderPreparing => 'Gør dit eSIM klar…';

  @override
  String get orderPreparingHint => 'Det tager normalt et par sekunder.';

  @override
  String get orderSlow =>
      'Det tager længere tid end normalt. Vi sender en notifikation, når dit eSIM er klar.';

  @override
  String get orderFailedTitle => 'Bestillingen kunne ikke gennemføres';

  @override
  String get orderFailedBody =>
      'Hvis du blev trukket for penge, er de ført tilbage til din saldo.';

  @override
  String orderPriceChanged(String price) {
    return 'Prisen er ændret til $price. Se den igennem, og prøv igen.';
  }

  @override
  String get orderBackToPlans => 'Tilbage til pakker';

  @override
  String get actionGoToMyEsim => 'Gå til Mit eSIM';

  @override
  String get esimReadyTitle => 'eSIM er klar!';

  @override
  String get esimReadyBody =>
      'Installer det nu, mens du har wi-fi. Pakkens dage tæller først, når du får forbindelse på rejsemålet.';

  @override
  String get esimInstall => 'Installer eSIM';

  @override
  String get maintenanceBanner =>
      'Køb og optankning er midlertidigt sat på pause.';

  @override
  String get errorMaintenance =>
      'Køb er midlertidigt sat på pause. Prøv igen senere.';

  @override
  String get errorPackageUnavailable =>
      'Denne pakke er ikke længere tilgængelig.';

  @override
  String get errorOrderFailed =>
      'Bestillingen kunne ikke gennemføres. Hvis du blev trukket for penge, er de ført tilbage til din saldo.';

  @override
  String get errorTooManyRequests => 'For mange anmodninger. Vent et øjeblik.';

  @override
  String get errorOtpDailyLimit =>
      'Du har nået dagens grænse for loginkoder til denne e-mail. Prøv igen i morgen.';

  @override
  String get errorAppCheckFailed =>
      'Vi kunne ikke bekræfte denne kopi af appen. Opdater Waysim, eller prøv igen senere.';

  @override
  String get errorBoundToOtherDevice =>
      'Dette eSIM er allerede knyttet til en anden enhed.';

  @override
  String get agoJustNow => 'lige nu';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count min. siden',
      one: 'for $count min. siden',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count t. siden',
      one: 'for $count t. siden',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'for $count dage siden',
      one: 'for $count dag siden',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'Behandles';

  @override
  String get statusNotInstalled => 'Ikke installeret';

  @override
  String get statusInstalled => 'Installeret';

  @override
  String get statusActive => 'Aktiv';

  @override
  String get statusUsedUp => 'Brugt op';

  @override
  String get statusExpired => 'Udløbet';

  @override
  String get statusFailedRefunded => 'Mislykket, refunderet';

  @override
  String get myEsimArchiveEmpty => 'Arkivet er tomt';

  @override
  String esimLeftOf(String left, String total) {
    return '$left af $total tilbage';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dage tilbage',
      one: '$count dag tilbage',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Installer senest $date';
  }

  @override
  String get esimValidityFromFirst =>
      'Gyldigheden starter ved første forbindelse';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Opdateret $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Opdateret $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lande',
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
  String get howTitle => 'Sådan virker eSIM';

  @override
  String get howStep1Title => 'Vælg en pakke';

  @override
  String get howStep1Body =>
      'Find dit rejsemål, og vælg den datamængde og det antal dage, du har brug for.';

  @override
  String get howStep2Title => 'Betal for pakken';

  @override
  String get howStep2Body =>
      'Betal med kort eller fra din saldo – med et enkelt tryk.';

  @override
  String get howStep3Title => 'Installer før afrejse';

  @override
  String get howStep3Body =>
      'Scan QR-koden, eller installer med ét tryk, mens du har wi-fi. Slet derefter ikke eSIM.';

  @override
  String get howStep4Title => 'Slå det til, når du lander';

  @override
  String get howStep4Body =>
      'Vælg Waysim-eSIM til mobildata, og slå dataroaming til for det.';

  @override
  String get esimDetailTitle => 'eSIM-detaljer';

  @override
  String get installOneTap => 'Installer med ét tryk';

  @override
  String installOneTapNote(String date) {
    return 'Til iPhone med iOS 17.4 eller nyere · Installer senest $date';
  }

  @override
  String get installByQr => 'Installer med QR-kode';

  @override
  String get installQrNote =>
      'Scan QR-koden med kameraet på den telefon, du rejser med: åbn denne skærm på en anden enhed, eller udskriv koden.';

  @override
  String get installQrRetryNote =>
      'Hvis installationen mislykkes uden besked om ugyldig kode, så vent 5 minutter og prøv én gang til. Hvis koden ikke længere er gyldig, så kontakt support for at få en ny.';

  @override
  String get installArrivalNote =>
      'eSIM får forbindelse, når du ankommer til rejsemålet, og telefonen finder et lokalt netværk.';

  @override
  String get installStuckNote =>
      'Hænger installationen ved “Opretter forbindelse”? Luk den, og tjek Indstillinger → Mobilnetværk. Hvis eSIM er der, så slet det ikke. Hvis iPhone siger, at koden ikke længere er gyldig, så prøv den ikke igen, og kontakt support for at få en ny.';

  @override
  String get installAlreadyIssued =>
      'Dette eSIM er allerede markeret som installeret eller aktivt. Tjek Indstillinger → Mobilnetværk. Hvis det mangler, kan koden være brugt; kontakt support for at få en ny. Slet ikke et eSIM, der allerede er på telefonen.';

  @override
  String get installLinkFailed =>
      'Installationen kunne ikke åbnes. Brug QR-koden eller manuel installation nedenfor.';

  @override
  String get installManual => 'Manuel installation';

  @override
  String get esimSmdp => 'SM-DP+-adresse';

  @override
  String get esimActivationCode => 'Aktiveringskode';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Fuld aktiveringskode';

  @override
  String get esimFullActivationCodeHint =>
      'På Samsung/Android: vælg Tilføj eSIM → Scan QR-kode → Indtast aktiveringskode manuelt, og indsæt den fulde kode ovenfor, som starter med LPA:1\$. Menunavne kan variere fra telefon til telefon.';

  @override
  String get installManualIosHint =>
      'På iPhone: åbn Indstillinger → Mobilnetværk → Tilføj eSIM → Brug QR-kode → Indtast oplysninger manuelt. Indsæt SM-DP+-adressen og aktiveringskoden ovenfor, og lad bekræftelseskoden være tom.';

  @override
  String get esimKeepWarning =>
      'Slet ikke eSIM fra telefonen, mens pakken er aktiv. Du kan kun geninstallere det på samme telefon.';

  @override
  String get esimRoamingWarning =>
      'Slå dataroaming fra på dit primære SIM for at undgå roaminggebyrer fra dit eget teleselskab.';

  @override
  String get instructionsTitle => 'Vejledning';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Opret forbindelse til wi-fi.';

  @override
  String get iosStep2 => 'Åbn Indstillinger → Mobilnetværk → Tilføj eSIM.';

  @override
  String get iosStep3 =>
      'Vælg “Brug QR-kode” eller “Indtast oplysninger manuelt”.';

  @override
  String get iosStep4 =>
      'Kald linjen “Waysim”. Behold dit normale nummer til opkald og iMessage.';

  @override
  String get iosStep5 =>
      'Når du lander, skal du slå Waysim-linjen og Dataroaming til og vælge linjen til mobildata.';

  @override
  String get androidStep1 => 'Opret forbindelse til wi-fi.';

  @override
  String get androidStep2 =>
      'Find SIM-administration eller SIM-kort i Indstillinger, og vælg Tilføj eSIM (menunavne varierer).';

  @override
  String get androidStep3 =>
      'Vælg “Scan QR-kode”. Hvis du ikke kan scanne den, så tryk på manuel indtastning under scanneren, og indsæt den fulde aktiveringskode ovenfor.';

  @override
  String get androidStep4 =>
      'Kald linjen “Waysim”, og behold dit primære SIM til opkald.';

  @override
  String get androidStep5 =>
      'Når du lander, skal du slå Waysim-linjen og Dataroaming til og bruge den til mobildata.';

  @override
  String get usageTitle => 'Dataforbrug';

  @override
  String get usageUnlimitedNote =>
      'Ubegrænset pakke – forbruget vises af teleselskabet';

  @override
  String get topUpPackage => 'Tank pakken op';

  @override
  String get topUpPlansTitle => 'Tilføj data';

  @override
  String get topUpPlansSubtitle =>
      'Vælg en pakke, der skal føjes til dette eSIM';

  @override
  String get topUpPlansEmpty => 'Der er ingen tillægspakker til dette eSIM.';

  @override
  String get topUpAddedTitle => 'Pakke tilføjet';

  @override
  String get topUpAddedBody => 'De nye data og dage er nu på dit eSIM.';

  @override
  String get loginTitle => 'Log ind eller opret konto';

  @override
  String get loginBody =>
      'Vi sender en 6-cifret kode til din e-mail. Ingen adgangskode nødvendig.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'navn@example.com';

  @override
  String get demoAccounts => 'Testkonti';

  @override
  String get demoNewAccount => 'Ny konto';

  @override
  String get demoExistingAccount => 'Konto med historik';

  @override
  String demoCodeHint(String code) {
    return 'Testkode: $code (der sendes ingen e-mail)';
  }

  @override
  String get inviteLabel => 'Invitationskode (valgfri)';

  @override
  String get termsConsent =>
      'Jeg er 18 år eller derover og accepterer Brugsvilkårene. Hvordan vi behandler data, står i Privatlivspolitikken.';

  @override
  String get termsConsentStart => 'Jeg er 18 år eller derover og accepterer ';

  @override
  String get termsOfUseLink => 'Brugsvilkårene';

  @override
  String get termsConsentMiddle => '. Hvordan vi behandler data, står i ';

  @override
  String get privacyPolicyLink => 'Privatlivspolitikken';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Indtast en gyldig e-mailadresse';

  @override
  String get loginErrorTerms => 'Accepter vilkårene for at fortsætte';

  @override
  String get codeTitle => 'Indtast koden';

  @override
  String get codeInstructions => 'Indtast den 6-cifrede kode for at fortsætte.';

  @override
  String get codeLabel => 'Kode fra e-mailen';

  @override
  String resendIn(String time) {
    return 'Send igen om $time';
  }

  @override
  String get resendNow => 'Send igen';

  @override
  String get changeEmail => 'Skift e-mail';

  @override
  String get checkSpam => 'Ingen e-mail? Tjek din spammappe.';

  @override
  String get codeErrorWrong => 'Forkert kode. Prøv igen.';

  @override
  String get codeErrorExpired => 'Koden er udløbet. Bed om en ny.';

  @override
  String get codeErrorTooMany => 'For mange forsøg. Prøv igen senere.';

  @override
  String get nameTitle => 'Hvad skal vi kalde dig?';

  @override
  String get nameBody => 'Valgfrit – vi bruger det, når vi hilser på dig.';

  @override
  String get nameHint => 'Dit navn';

  @override
  String get actionSkip => 'Spring over';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Tank op';

  @override
  String get orders => 'Ordrer';

  @override
  String get inviteFriends => 'Inviter venner';

  @override
  String get myDevices => 'Mine enheder';

  @override
  String get deleteAccount => 'Slet konto';

  @override
  String get signOut => 'Log ud';

  @override
  String get signOutConfirmTitle => 'Log ud?';

  @override
  String get signOutConfirmBody =>
      'Er du sikker på, at du vil logge ud af din konto?';

  @override
  String get settingsNotifications => 'Notifikationer';

  @override
  String get notifEsimTitle => 'Notifikationer';

  @override
  String get notifEsimBody => 'eSIM-status, saldo og dataforbrug';

  @override
  String get notifNewsTitle => 'Nyheder og tilbud';

  @override
  String get notifNewsBody => 'Rabatter og nye lande';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobilt internet til rejsen';

  @override
  String get aboutApp => 'Om appen';

  @override
  String get devicesTitle => 'Mine enheder';

  @override
  String get devicesNote =>
      'Administrer de enheder, der er logget ind på din konto.';

  @override
  String get deviceRemove => 'Fjern enhed';

  @override
  String get deviceRemoveTitle => 'Fjern denne enhed?';

  @override
  String deviceRemoveBody(String device) {
    return 'Log ud af Waysim på $device? Du kan logge ind igen på enheden.';
  }

  @override
  String get deviceRemoved => 'Enhed fjernet.';

  @override
  String get deviceThis => 'Denne enhed';

  @override
  String deviceLastSeen(String ago) {
    return 'Senest aktiv $ago';
  }

  @override
  String get deleteTitle => 'Slet konto';

  @override
  String get deleteWarnTitle => 'Dette kan ikke fortrydes';

  @override
  String deleteBullet1(String balance) {
    return 'Din saldo ($balance) og dine bonusser går tabt.';
  }

  @override
  String get deleteBullet2 =>
      'Pakker, der endnu ikke er installeret, annulleres uden refusion.';

  @override
  String get deleteBullet3 =>
      'eSIM, der allerede er installeret, virker, indtil pakken udløber.';

  @override
  String get deleteBullet4 =>
      'Personoplysninger anonymiseres inden for 30 dage. Betalingsoplysninger gemmes, så længe loven kræver det.';

  @override
  String get deleteRefundNote =>
      'Vil du have en ubrugt optankning refunderet? Kontakt support, før du sletter.';

  @override
  String get deleteSupportLink => 'Kontakt support';

  @override
  String deleteCodeBody(String email) {
    return 'Indtast den 6-cifrede kode, vi sendte til $email, for at bekræfte.';
  }

  @override
  String get deleteConfirm => 'Slet min konto';

  @override
  String get deleteDone => 'Konto slettet';

  @override
  String get topUpTitle => 'Tank saldo op';

  @override
  String get topUpCurrentBalance => 'Aktuel saldo';

  @override
  String get topUpChooseAmount => 'Vælg beløb';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Indtast et beløb fra $min til $max';
  }

  @override
  String get topUpMethod => 'Betalingsmetode';

  @override
  String get topUpNote =>
      'Din saldo kan kun bruges på eSIM-pakker og kan ikke udbetales. En ubrugt optankning kan refunderes efter refusionspolitikken. Betalingstjenesten kan opkræve et gebyr.';

  @override
  String topUpButton(String amount) {
    return 'Tank $amount op';
  }

  @override
  String get contactsTitle => 'Kontakt os';

  @override
  String get topUpDoneTitle => 'Saldo tanket op';

  @override
  String topUpDoneBody(String amount) {
    return '$amount er føjet til din saldo.';
  }

  @override
  String get actionDone => 'Færdig';

  @override
  String get topUpExpiredTitle => 'Betaling udløbet';

  @override
  String get topUpExpiredBody =>
      'Betalingen blev ikke gennemført. Start forfra for at betale.';

  @override
  String get actionTryAgain => 'Prøv igen';

  @override
  String get ordersTitle => 'Ordrer';

  @override
  String get ordersTabPurchases => 'Køb';

  @override
  String get ordersTabTopUps => 'Optankninger';

  @override
  String get ordersTabActivity => 'Aktivitet';

  @override
  String get ordersEmptyPurchases => 'Ingen køb endnu';

  @override
  String get ordersEmptyTopUps => 'Ingen optankninger endnu';

  @override
  String get ordersEmptyActivity => 'Ingen saldoaktivitet endnu';

  @override
  String get paymentDetailTitle => 'Betalingsdetaljer';

  @override
  String get paymentDetailTransaction => 'Transaktionsdetaljer';

  @override
  String get orderDetailTitle => 'Ordredetaljer';

  @override
  String get activityDetailTitle => 'Aktivitetsdetaljer';

  @override
  String get detailOrderNumber => 'Ordrenummer';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Pakke';

  @override
  String get detailFailureReason => 'Årsag til fejl';

  @override
  String get detailCompletedAt => 'Gennemført';

  @override
  String get detailEsimId => 'eSIM-ID';

  @override
  String get detailOrderId => 'Ordre-ID';

  @override
  String get detailViewEsim => 'Vis eSIM';

  @override
  String get detailType => 'Type';

  @override
  String get detailNote => 'Note';

  @override
  String get detailBalanceAfter => 'Saldo efter';

  @override
  String get detailReference => 'Relateret post';

  @override
  String get detailEntryId => 'Aktivitets-ID';

  @override
  String get detailViewReference => 'Vis relaterede detaljer';

  @override
  String get paymentDetailTopUpAmount => 'Optankningsbeløb';

  @override
  String get paymentDetailNumber => 'Betalingsnummer';

  @override
  String get paymentDetailDate => 'Oprettet';

  @override
  String get paymentDetailCredited => 'Føjet til saldo';

  @override
  String get paymentDetailCreditedAt => 'Krediteret';

  @override
  String get paymentDetailId => 'Betalings-ID';

  @override
  String get paymentDetailReview =>
      'Betalingen skal gennemgås manuelt, før saldoen kan opdateres.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Ordre $number · $date';
  }

  @override
  String get orderCompleted => 'Gennemført';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Pakketankning · $place +$plan';
  }

  @override
  String get referralTitle => 'Inviter venner';

  @override
  String referralHeroTitle(String reward) {
    return 'Få $reward for hver ven';
  }

  @override
  String referralHeroBody(String reward) {
    return 'En ven opretter sig med din kode – du får $reward på din saldo.';
  }

  @override
  String get referralYourCode => 'Din kode';

  @override
  String get referralShare => 'Del invitation';

  @override
  String referralShareText(String code) {
    return 'Skal du snart ud at rejse? Se eSIM-pakkerne hos Waysim. Brug min invitationskode, når du opretter dig:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Skal du snart ud at rejse? Se eSIM-pakkerne hos Waysim. Opret dig via mit invitationslink:\n$link\n\nInvitationskode: $code';
  }

  @override
  String get referralStatInvited => 'Inviteret';

  @override
  String get referralStatCredited => 'Krediteret';

  @override
  String get referralStatPending => 'Under kontrol';

  @override
  String get referralStatRejected => 'Afvist';

  @override
  String get referralRulesTitle => 'Regler';

  @override
  String get referralRule1 =>
      'Bonussen kan kun bruges på eSIM-pakker og kan ikke udbetales.';

  @override
  String get referralRule2 =>
      'Kun nye Waysim-brugere tæller – én bonus pr. enhed.';

  @override
  String get referralRule3 => 'Højst 10 bonusser om måneden.';

  @override
  String get referralRule4 =>
      'Invitationer kontrolleres automatisk. Invitationer til dig selv og falske konti afvises.';

  @override
  String get referralRule5 => 'Bonusbeløbet låses, når din ven opretter sig.';

  @override
  String get referralFullTerms => 'Fulde vilkår';

  @override
  String get referralYourInvites => 'Dine invitationer';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward krediteret';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Oprettet: $date';
  }

  @override
  String get referralEmpty => 'Ingen invitationer endnu';

  @override
  String get supportSheetTitle => 'Hvordan kan vi hjælpe?';

  @override
  String get supportAiTitle => 'AI-chat online';

  @override
  String get supportAiBody => 'Svar med det samme, døgnet rundt';

  @override
  String get supportMailTitle => 'Skriv til os';

  @override
  String get supportMailBody => 'Et menneske svarer på e-mail';

  @override
  String supportMailSubject(String id) {
    return 'Waysim – henvendelse, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Beskriv dit spørgsmål her.\n\n— Tekniske oplysninger —\nID: $id\nApp: $app\nSystem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Ingen mailapp fundet. Vores adresse er $email.';
  }

  @override
  String get actionCopyAddress => 'Kopiér adresse';

  @override
  String get chatTitle => 'Waysim-assistent';

  @override
  String get chatBadge => 'Drevet af AI';

  @override
  String get chatDisclaimer =>
      'AI kan tage fejl. Den kan ikke se dine betalinger eller ændre din saldo. Send ikke adgangskoder eller kortoplysninger.';

  @override
  String get chatGreeting =>
      'Hej! Jeg er Waysims AI-assistent. Spørg mig om valg af pakke, installation af eSIM eller forbindelse i udlandet.';

  @override
  String get chatChipInstall => 'Hvordan installerer jeg et eSIM?';

  @override
  String get chatChipChoose => 'Hvilken pakke skal jeg vælge?';

  @override
  String get chatChipNetwork => 'Mit eSIM får ikke forbindelse';

  @override
  String get chatNotHelped => 'Hjalp det ikke?';

  @override
  String get chatContactHuman => 'Kontakt support';

  @override
  String get chatInputHint => 'Skriv en besked';

  @override
  String get chatHistoryNote => 'Chathistorik gemmes i 30 dage';

  @override
  String get updateRequiredTitle => 'Opdater appen';

  @override
  String get updateRequiredBody =>
      'Denne version understøttes ikke længere. Opdater Waysim for fortsat at købe og bruge dine eSIM.';

  @override
  String get updateRequiredAction => 'Opdater';

  @override
  String get integrityWarningTitle =>
      'Denne enhed kan ikke optjene invitationsbonus';

  @override
  String get integrityWarningBody =>
      'Din telefon ser ud til at være ændret (root, jailbreak eller emulator). Alt andet virker som normalt.';

  @override
  String get noConnectionTitle => 'Du er offline';

  @override
  String get noConnectionBody =>
      'Waysim skal bruge internet for at hente pakker og dine eSIM. Tjek wi-fi eller mobildata, og prøv igen.';

  @override
  String get noConnectionWaiting => 'Venter på forbindelse…';

  @override
  String get noConnectionContinue => 'Fortsæt offline';

  @override
  String get statusSuspended => 'Suspenderet';

  @override
  String get statusCancelled => 'Annulleret';

  @override
  String get statusRevoked => 'Tilbagekaldt';

  @override
  String get statusFailed => 'Mislykket';

  @override
  String get paymentReview => 'Betaling under kontrol';

  @override
  String get paymentPending => 'Afventer';

  @override
  String get supportTeam => 'Supportteam';

  @override
  String get supportLiveDisclaimer =>
      'Dine beskeder går til Waysims supportteam.';

  @override
  String get supportLiveGreeting =>
      'Send os dit spørgsmål om Waysim eller dit eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Ugyldig invitationskode. Tjek den, og prøv igen.';

  @override
  String get paymentFailed => 'Betaling ikke gennemført';

  @override
  String get paymentFailedBody =>
      'Betalingen blev ikke gennemført. Kontakt support, hvis du blev trukket for penge.';

  @override
  String get activationOnInstall => 'Starter, når eSIM installeres.';

  @override
  String get notifPromptTitle =>
      'Tillad notifikationer, og få mest ud af Waysim';

  @override
  String get notifPromptBody =>
      'Få besked, f.eks. når du er ved at løbe tør for data. Vi sender også af og til tilbud – du kan altid ændre det i din profil.';

  @override
  String get notifPromptLater => 'Måske senere';

  @override
  String get notifPromptEnable => 'Slå til';

  @override
  String get compatNoRow => 'Din enhed understøtter ikke eSIM';

  @override
  String get compatNoSheetTitle => 'Tjek din enhed';

  @override
  String get compatNoBody =>
      'Du kan muligvis ikke bruge Waysim på denne enhed.';

  @override
  String get compatNoOtherLead => 'Køber du til en anden enhed, så ';

  @override
  String get compatNoOtherBold =>
      'sørg for, at den understøtter eSIM og ikke er låst til et teleselskab eller netværk.';

  @override
  String get compatYesRow => 'Din enhed understøtter eSIM';

  @override
  String get compatYesLead =>
      'Godt! Hvis du har fået enheden gennem et teleselskab, så ';

  @override
  String get compatYesBold =>
      'sørg for, at den ikke er låst til et teleselskab eller netværk.';

  @override
  String get compatLockTitle =>
      'Sådan tjekker du, om enheden er låst til et teleselskab eller netværk';

  @override
  String get compatLockIos =>
      'Åbn Indstillinger → Generelt → Om. Ved operatørlås skal der stå “Ingen SIM-begrænsninger”. En operatørlås kan forhindre et rejse-eSIM i at virke.';

  @override
  String get compatLockAndroid =>
      'Åbn enhedens indstillinger, og find SIM-, operatør- eller netværkslås (f.eks. Indstillinger → Forbindelser → SIM-administration). Hvis der ikke er lås eller begrænsninger, er du klar!';

  @override
  String get compatLockTip =>
      'Hvis der er en lås eller begrænsninger, skal du måske kontakte dit teleselskab.';

  @override
  String get compatNoCheckDevices => 'Se understøttede enheder';

  @override
  String get installTroubleTitle => 'Virker installationen ikke?';

  @override
  String get installTroubleStep1 => 'Brug et stabilt wi-fi, og slå VPN fra.';

  @override
  String get installTroubleStep2 =>
      'Tjek først Indstillinger → Mobilnetværk. Hvis eSIM allerede er der, så slet det ikke. Hvis det ikke er der, og der ikke kom fejl om ugyldig kode, så genstart telefonen og prøv én gang til.';

  @override
  String get installTroubleStepResetIos =>
      'Kun hvis wi-fi eller mobildata selv svigter: Indstillinger → Generelt → Overfør eller nulstil iPhone → Nulstil → Nulstil netværksindstillinger. Det fjerner gemte wi-fi-adgangskoder. Det kan ikke rette en ugyldig eSIM-kode.';

  @override
  String get installTroubleStepResetAndroid =>
      'Kun hvis wi-fi eller mobildata selv svigter: Indstillinger → System → Nulstilling → Nulstil wi-fi, mobil og Bluetooth. Det fjerner gemte wi-fi-adgangskoder. Det kan ikke rette en ugyldig eSIM-kode.';

  @override
  String get installTroubleStep4 =>
      'Hvis telefonen siger, at koden ikke længere er gyldig, så prøv ikke samme QR-kode eller manuelle kode igen. Kontakt support for at få en ny; slet ikke et eSIM, der allerede er på telefonen.';

  @override
  String get installTroubleStep5 =>
      'Virker det stadig ikke? Kontakt support fra appen.';

  @override
  String installStuckTitle(int minutes) {
    return 'Har installeret i $minutes min. indtil nu';
  }

  @override
  String get installStuckBody =>
      'Luk installationen, og tjek Indstillinger → Mobilnetværk. Hvis telefonen siger, at koden ikke længere er gyldig, så kontakt support for at få en ny. Nulstilling af netværket fornyer ikke koden.';

  @override
  String get installStuckRestart => 'Genstart timer';

  @override
  String get installCancelledByProvider =>
      'Dette eSIM er markeret som annulleret. Nulstilling af netværket kan ikke gendanne koden. Kontakt support for hjælp.';

  @override
  String get installNetworkResetGuide => 'Trin til netværksnulstilling';

  @override
  String get installNetworkResetWarning =>
      'Nulstil netværksindstillinger sletter ikke gemte eSIM. Det fjerner gemte wi-fi-adgangskoder og nulstiller mobil-, VPN- og APN-indstillinger, så forbindelsen kan blive afbrudt kortvarigt. Vælg ikke Slet alle eSIM.';

  @override
  String get installNetworkResetSettingsHint =>
      'På iPhone åbner dette Waysims indstillinger. Tryk på Indstillinger øverst til venstre og derefter Generelt → Overfør eller nulstil iPhone → Nulstil → Nulstil netværksindstillinger.';

  @override
  String get installResetStep1 => 'Åbn appen Indstillinger på iPhone';

  @override
  String get installResetStep2 => 'Generelt';

  @override
  String get installResetStep3 => 'Overfør eller nulstil iPhone';

  @override
  String get installResetStep4 => 'Nulstil';

  @override
  String get installResetStep5 => 'Nulstil netværksindstillinger';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Er eSIM installeret? Hvis det hænger, så åbn appen og se, hvad du kan gøre.';

  @override
  String get installOpenSettings => 'Åbn Indstillinger';

  @override
  String get installOpenSettingsHint => 'Åbner telefonens Indstillinger.';

  @override
  String get cardWaitingTitle => 'Bekræfter din betaling';

  @override
  String get cardWaitingBody =>
      'Det tager normalt et par sekunder. Skærmen opdateres af sig selv.';

  @override
  String get cardProcessingTitle => 'Betalingen behandles';

  @override
  String get cardProcessingBody =>
      'Det tager længere tid end normalt. Du kan lukke denne skærm – vi sender en notifikation, når betalingen er gået igennem.';

  @override
  String get cardFailedBody =>
      'Betalingen gik ikke igennem. Prøv igen, eller brug et andet kort.';

  @override
  String get cardOnBalanceBody =>
      'Vi kunne ikke gennemføre bestillingen, så din betaling er føjet til din saldo. Vælg en pakke igen, og betal med saldoen.';

  @override
  String get paymentRefunded => 'Refunderet';

  @override
  String get paymentCardRefund => 'Refusion til kort';

  @override
  String get paymentOrderTitle => 'eSIM-køb';

  @override
  String get orderTopUpTitle => 'Optankning af saldo';

  @override
  String get onboardingLandedTitle => 'Du er landet.\nDet er internettet ikke.';

  @override
  String get onboardingLandedBody =>
      'Kortet indlæses ikke, du kan ikke bestille en taxa, og lufthavnens Wi-Fi beder dig registrere dig igen.';

  @override
  String get onboardingLandedAction => 'Det kender jeg. Hvad nu?';

  @override
  String get onboardingWhereTitle => 'Hvor går turen hen?';

  @override
  String get onboardingWhereBody =>
      'Over 200 lande og regioner. Vælg destination og pakke med et par tryk.';

  @override
  String get onboardingEsimTitle => 'Ingen plastik.\nIngen papirclips.';

  @override
  String get onboardingEsimBody =>
      'eSIM’et installeres direkte fra appen på et par minutter. Nemmest derhjemme på Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'Landet –\nog allerede online';

  @override
  String get onboardingOnlineBody =>
      'Slå dit Waysim-eSIM til, så virker kort, chats og taxaer med det samme.';

  @override
  String get onboardingNext => 'Næste';

  @override
  String get onboardingStart => 'Kom i gang';

  @override
  String topUpStorePrice(String price) {
    return 'Du betaler $price';
  }

  @override
  String get topUpUnavailable =>
      'Optankning er midlertidigt utilgængelig. Prøv igen senere.';

  @override
  String get achievements => 'Præstationer';

  @override
  String get friends => 'Venner';

  @override
  String get myTickets => 'Mine billetter';

  @override
  String levelLabel(int level) {
    return 'Niveau $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mønter',
      one: '$count mønt',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Dit år slutter $date. Tid tilbage: $days. Derefter starter niveauerne forfra.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'Manglende eSIM til niveau $level: $count';
  }

  @override
  String get levelTop => 'Du har gennemført hele ruten';

  @override
  String levelNeed(int count) {
    return 'eSIM, der skal installeres: $count';
  }

  @override
  String get levelsTitle => 'Niveauer';

  @override
  String get ticketsEmpty =>
      'Der kommer en billet, når du installerer et eSIM. Billetter nulstilles aldrig.';

  @override
  String get allTickets => 'Alle billetter';

  @override
  String get statTrips => 'Rejser';

  @override
  String get statData => 'Data';

  @override
  String get statDays => 'Dage online';

  @override
  String get rulesTitle => 'Hvad tæller';

  @override
  String ruleLevel(String price) {
    return 'eSIM fra $price, købt for penge og installeret, tæller med til dit niveau.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Når en ven installerer din gave fra $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Inviteret ven efter det første eSIM fra $price: $inviter til dig, $invitee til vennen. Belønnede invitationer pr. år: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Efter sidste niveau giver et eSIM fra $price til et nyt land $coins. Hvert land én gang om året.';
  }

  @override
  String ruleCoins(String price) {
    return '1 mønt = $price. Mønter gælder kun til eSIM: de kan ikke udbetales eller sendes.';
  }

  @override
  String get ruleOrder =>
      'En ordre betalt med mønter tæller ikke til dit niveau og giver ingen nye mønter.';

  @override
  String get ruleRefund =>
      'Ved refusion får du brugte mønter tilbage, og belønninger for det eSIM trækkes tilbage.';

  @override
  String get ruleReset =>
      'Niveauerne starter forfra én gang om året. Mønter og billetter bliver.';

  @override
  String get coinHistory => 'Historik';

  @override
  String get coinHistoryEmpty => 'Ingen mønter endnu';

  @override
  String get coinSpend => 'Brug på et eSIM';

  @override
  String get coinKindLevel => 'Nyt niveau';

  @override
  String get coinKindGift => 'Gave installeret';

  @override
  String get coinKindReferral => 'Invitation';

  @override
  String get coinKindCountry => 'Nyt land';

  @override
  String get coinKindSpend => 'Betalt med mønter';

  @override
  String get coinKindReturn => 'Mønter retur';

  @override
  String get coinKindClawback => 'Belønning trukket tilbage';

  @override
  String get coinKindAdjustment => 'Justering';

  @override
  String get yourFriendId => 'Dit ID til venner';

  @override
  String get addFriend => 'Tilføj ven';

  @override
  String get friendIdHint =>
      'Indtast din vens ID. Det står øverst på vennens profil.';

  @override
  String get friendIdField => 'Vennens ID';

  @override
  String get actionFind => 'Find';

  @override
  String get friendNotFound => 'Det ID findes ikke. Tjek det, og prøv igen.';

  @override
  String get sendRequest => 'Send anmodning';

  @override
  String get requestSent => 'Anmodning sendt';

  @override
  String get friendRequestIncoming => 'vil tilføje dig som ven';

  @override
  String get alreadyFriends => 'I er allerede venner';

  @override
  String get thisIsYou => 'Det er dit eget ID';

  @override
  String get actionAccept => 'Accepter';

  @override
  String get actionDecline => 'Afvis';

  @override
  String get actionCancelRequest => 'Annuller anmodning';

  @override
  String get friendsEmptyTitle => 'Rejs sammen';

  @override
  String get friendsEmptyBody =>
      'Tilføj venner med ID, se deres niveauer, og giv dem eSIM i gave.';

  @override
  String get friendRemove => 'Fjern fra venner';

  @override
  String get friendBlock => 'Bloker';

  @override
  String get friendUnblock => 'Fjern blokering';

  @override
  String friendRemoveBody(String name) {
    return '$name forsvinder fra dine venner.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name kan ikke sende dig anmodninger eller gaver.';
  }

  @override
  String get blockedTitle => 'Blokerede';

  @override
  String get blockedEmpty => 'Du har ikke blokeret nogen';

  @override
  String get giveEsim => 'Giv et eSIM';

  @override
  String get myGifts => 'Mine gaver';

  @override
  String get giftsSent => 'Sendt';

  @override
  String get giftsReceived => 'Modtaget';

  @override
  String get giftsEmpty => 'Ingen gaver endnu';

  @override
  String giftTo(String name) {
    return 'til $name';
  }

  @override
  String giftFrom(String name) {
    return 'Gave fra $name';
  }

  @override
  String get giftStatusPending => 'Afventer';

  @override
  String giftSentYou(String name) {
    return '$name har sendt dig en gave';
  }

  @override
  String get giftOpen => 'Åbn gaven';

  @override
  String get giftDaysStart =>
      'Dagene starter, når du opretter forbindelse dér.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins, når $name installerer den';
  }

  @override
  String get giftOnTheWay => 'Gaven er på vej';

  @override
  String giftNotified(String name) {
    return '$name har lige fået besked.';
  }

  @override
  String giftSentTo(String name) {
    return 'Gave til $name er sendt';
  }

  @override
  String get someFriend => 'en ven';

  @override
  String get checkoutForFriend => 'Dette eSIM er til en ven';

  @override
  String get checkoutOneMore => 'Et mere til en ven';

  @override
  String get checkoutChooseFriend => 'Vælg en ven';

  @override
  String get checkoutNoFriends => 'Tilføj først en ven for at sende en gave.';

  @override
  String giftPaper(int number) {
    return 'Gavepapir $number';
  }

  @override
  String get giftMessage => 'Skriv en hilsen';

  @override
  String checkoutUseCoins(int count) {
    return 'Brug mønter: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Dækker $value af $price';
  }

  @override
  String get checkoutYourEsim => 'Dit eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Gave til $name';
  }

  @override
  String get checkoutToPay => 'At betale';

  @override
  String checkoutPayCoins(int count) {
    return 'Betal med mønter: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return '$name har måske en telefon uden eSIM-understøttelse.';
  }

  @override
  String get checkoutLevelStep => '+1 til dit niveau efter installation';

  @override
  String get checkoutTooCheap =>
      'Dette eSIM er for billigt til at tælle til niveauer og mønter';

  @override
  String get errorNotFriends => 'Du kan kun sende gaver til venner.';

  @override
  String get errorFriendBlocked => 'Denne person er blokeret.';

  @override
  String get errorFriendLimit => 'Du har nået grænsen for venner.';

  @override
  String get errorGiftUnavailable => 'Denne gave er ikke tilgængelig.';

  @override
  String get errorInsufficientCoins => 'Ikke nok Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'Du er nu: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Ny billet: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name har installeret din gave';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Du har nu $coins.';
  }

  @override
  String get eventSeasonTitle => 'Nyt år, ny rute';

  @override
  String eventSeasonBody(int level) {
    return 'Du sluttede på niveau $level. Niveauer og belønninger starter forfra.';
  }

  @override
  String get eventSeasonKeep => 'Dine mønter og billetter bliver.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins for en ven';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Din ven får $coins. I får dem begge, når vennens første eSIM fra $price er installeret.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Belønnede invitationer pr. år: $count';
  }

  @override
  String get scanQr => 'Scan QR-kode';

  @override
  String get scanQrNoCamera =>
      'Ingen adgang til kameraet. Tillad det i telefonens indstillinger, eller indtast ID’et.';

  @override
  String get friendQrHint => 'Din ven kan scanne denne kode for at tilføje dig';

  @override
  String get photoTitle => 'Profilbillede';

  @override
  String get photoVisible => 'Dine venner kan se det.';

  @override
  String get photoChoose => 'Vælg et billede';

  @override
  String get photoRemove => 'Fjern billedet';

  @override
  String get photoFailed => 'Billedet kunne ikke åbnes. Prøv et andet.';
}
