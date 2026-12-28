// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Home';

  @override
  String get tabMyEsim => 'Mijn eSIM';

  @override
  String get tabProfile => 'Profiel';

  @override
  String greetingNamed(String name) {
    return 'Hoi $name!';
  }

  @override
  String get greeting => 'Hoi!';

  @override
  String get signIn => 'Inloggen';

  @override
  String get searchHint => 'Waar heb je een eSIM nodig?';

  @override
  String get supportFabLabel => 'Support';

  @override
  String get homeLocal => 'Lokaal';

  @override
  String get homeRegional => 'Regionaal';

  @override
  String priceFrom(String price) {
    return 'vanaf $price';
  }

  @override
  String get myEsimTitle => 'Mijn eSIM';

  @override
  String get myEsimCurrent => 'Huidig';

  @override
  String get myEsimArchive => 'Archief';

  @override
  String get myEsimEmptyTitle => 'Nog geen eSIM’s';

  @override
  String get myEsimEmptyBody =>
      'Koop een bundel voor je reis – het kost maar een paar minuten.';

  @override
  String get buyEsim => 'eSIM kopen';

  @override
  String get howEsimWorks => 'Zo werkt eSIM';

  @override
  String get profileTitle => 'Profiel';

  @override
  String get profileGuestTitle => 'Log in om eSIM’s te kopen';

  @override
  String get profileGuestBody =>
      'Aankopen, saldo en eSIM’s worden in je account bewaard.';

  @override
  String get signUp => 'Registreren';

  @override
  String get settings => 'Instellingen';

  @override
  String get more => 'Meer';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsTheme => 'Thema';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get actionRetry => 'Opnieuw';

  @override
  String get offlineBanner => 'Geen verbinding';

  @override
  String get errorNetwork =>
      'Geen internetverbinding. Controleer je netwerk en probeer het opnieuw.';

  @override
  String get errorTimeout => 'De aanvraag duurde te lang. Probeer het opnieuw.';

  @override
  String get errorServer =>
      'Er ging iets mis aan onze kant. Probeer het later opnieuw.';

  @override
  String get errorUnauthorized => 'Je sessie is verlopen. Log opnieuw in.';

  @override
  String get signedOutOnDevice =>
      'Je bent op dit apparaat uitgelogd. Log opnieuw in.';

  @override
  String get errorNotFound => 'We konden niet vinden wat je zocht.';

  @override
  String get errorUnknown => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get actionCopy => 'Kopiëren';

  @override
  String get toastCopied => 'Gekopieerd';

  @override
  String get actionContinue => 'Doorgaan';

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get actionClose => 'Sluiten';

  @override
  String get actionGotIt => 'Begrepen';

  @override
  String get actionLater => 'Later';

  @override
  String get actionPasteCode => 'Code plakken';

  @override
  String get settingsGallery => 'Ontwerpgalerij (debug)';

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
      other: '$count dagen',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Onbeperkt';

  @override
  String dailyAllowance(String size) {
    return '$size per dag';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Onbeperkt · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count landen',
      one: '$count land',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Wat is een eSIM?';

  @override
  String get bannerEsimBody =>
      'Een digitale simkaart: in een paar minuten klaar, zonder plastic';

  @override
  String get bannerEsimAction => 'Zo werkt het →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Nodig een vriend uit – ontvang $reward';
  }

  @override
  String get bannerInviteAction => 'Uitnodigen →';

  @override
  String get bannerTravelTitle => 'Online op elke reis';

  @override
  String get bannerTravelBody => 'Lokale bundels voor populaire bestemmingen';

  @override
  String get bannerTravelAction => 'Bekijk landen →';

  @override
  String get catalogEmpty => 'Nog geen bestemmingen';

  @override
  String get searchRecent => 'Recente zoekopdrachten';

  @override
  String get searchClear => 'Wissen';

  @override
  String get searchCountries => 'Landen';

  @override
  String get searchRegions => 'Regio’s';

  @override
  String searchNoResults(String query) {
    return 'Niets gevonden voor ‘$query’';
  }

  @override
  String get searchNoResultsHint =>
      'Probeer een landnaam of landcode, zoals ‘Turkije’ of ‘US’.';

  @override
  String get searchBack => 'Terug';

  @override
  String get compatSheetTitle => 'Ondersteunt mijn telefoon eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim kan de eSIM-hardware van deze iPhone niet automatisch controleren. Sommige regionale versies gebruiken twee fysieke simkaarten, dus een eSIM-bundel werkt mogelijk niet op deze telefoon.';

  @override
  String get compatSheetAndroid =>
      'Waysim kon niet controleren of dit apparaat eSIM ondersteunt. Bekijk de specificaties van de fabrikant voordat je een bundel koopt.';

  @override
  String get compatUnverifiedRow => 'eSIM-ondersteuning niet bevestigd';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro ondersteunt eSIM in de meeste regio’s';

  @override
  String get compat12ProSheet =>
      'De iPhone 12 Pro-modellen A2341, A2406 en A2407 ondersteunen eSIM. De versie A2408 voor het Chinese vasteland, Hongkong en Macau gebruikt twee fysieke simkaarten. iOS deelt dit modelnummer niet met Waysim.';

  @override
  String get compatWarningTitle =>
      'Je telefoon ondersteunt eSIM misschien niet';

  @override
  String get compatWarningBody =>
      'Je kunt deze bundel toch kopen, maar de eSIM werkt niet op een telefoon zonder eSIM-ondersteuning. Toch doorgaan?';

  @override
  String get actionContinueAnyway => 'Toch doorgaan';

  @override
  String get packagesUnlimited => 'Onbeperkt';

  @override
  String get packagesLimited => 'Beperkt';

  @override
  String get packagesChoose => 'Kies een bundel';

  @override
  String get esimActivatingNote =>
      'In sommige landen wordt de eSIM pas actief als je bent aangekomen en je telefoon een lokaal netwerk vindt. Tot die tijd kan er ‘Activeren…’ staan bij Instellingen. Dat is normaal: verwijder de eSIM niet.';

  @override
  String get packagesEmpty => 'Geen bundels in deze categorie';

  @override
  String get packageDetailsLink => 'Bundelgegevens';

  @override
  String buyFor(String price) {
    return 'Kopen voor $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Door te bestellen bevestig je dat je apparaat eSIM ondersteunt en geen simlock heeft.';

  @override
  String get oneTimePurchase =>
      'Eenmalige aankoop – geen abonnement en geen automatische verlenging.';

  @override
  String get detailCoverage => 'Dekking';

  @override
  String get detailData => 'Data';

  @override
  String detailDataFull(String size) {
    return '$size op volle snelheid';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Onbeperkt, $size per dag op volle snelheid';
  }

  @override
  String get detailValidity => 'Geldigheid';

  @override
  String get detailValidityNote =>
      'Gaat in zodra de eSIM op je bestemming voor het eerst verbinding maakt met een netwerk';

  @override
  String get detailNetwork => 'Netwerk';

  @override
  String get detailHotspot => 'Hotspot';

  @override
  String get detailTopUp => 'Opwaarderen';

  @override
  String get detailCalls => 'Bellen en sms';

  @override
  String get detailInstall => 'Installatie';

  @override
  String get detailAvailable => 'Beschikbaar';

  @override
  String get detailUnavailable => 'Niet beschikbaar';

  @override
  String get detailDataOnly => 'Alleen data';

  @override
  String get detailCallsIncluded => 'Inbegrepen';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Binnen $count dagen',
      one: 'Binnen $count dag',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Landen met dekking';

  @override
  String get confirmTitle => 'Aankoop bevestigen';

  @override
  String get confirmPrice => 'Prijs';

  @override
  String get confirmBalanceNow => 'Saldo nu';

  @override
  String get confirmBalanceAfter => 'Saldo na aankoop';

  @override
  String get confirmConsent =>
      'Ik wil dat de eSIM direct wordt geleverd en begrijp dat ik de aankoop na installatie niet kan annuleren. Eenmalige aankoop – geen abonnement en geen automatische verlenging.';

  @override
  String confirmPay(String price) {
    return '$price betalen';
  }

  @override
  String get insufficientTitle => 'Niet genoeg saldo';

  @override
  String insufficientBody(String missing) {
    return 'Je hebt nog $missing nodig om deze bundel te kopen.';
  }

  @override
  String insufficientAction(String amount) {
    return '$amount opwaarderen';
  }

  @override
  String get orderPreparing => 'Je eSIM wordt klaargezet…';

  @override
  String get orderPreparingHint => 'Dit duurt meestal een paar seconden.';

  @override
  String get orderSlow =>
      'Dit duurt langer dan normaal. We sturen een melding als je eSIM klaar is.';

  @override
  String get orderFailedTitle => 'De bestelling is niet gelukt';

  @override
  String get orderFailedBody =>
      'Als er geld is afgeschreven, staat het weer op je saldo.';

  @override
  String orderPriceChanged(String price) {
    return 'De prijs is gewijzigd naar $price. Bekijk de prijs en probeer het opnieuw.';
  }

  @override
  String get orderBackToPlans => 'Terug naar bundels';

  @override
  String get actionGoToMyEsim => 'Naar Mijn eSIM';

  @override
  String get esimReadyTitle => 'Je eSIM is klaar!';

  @override
  String get esimReadyBody =>
      'Installeer hem nu je wifi hebt. De dagen van de bundel gaan pas in als je op je bestemming verbinding maakt.';

  @override
  String get esimInstall => 'eSIM installeren';

  @override
  String get maintenanceBanner =>
      'Aankopen en opwaarderen zijn tijdelijk gepauzeerd.';

  @override
  String get errorMaintenance =>
      'Aankopen zijn tijdelijk gepauzeerd. Probeer het later opnieuw.';

  @override
  String get errorPackageUnavailable => 'Deze bundel is niet meer beschikbaar.';

  @override
  String get errorOrderFailed =>
      'De bestelling is niet gelukt. Als er geld is afgeschreven, staat het weer op je saldo.';

  @override
  String get errorTooManyRequests => 'Te veel aanvragen. Wacht even.';

  @override
  String get errorOtpDailyLimit =>
      'Je hebt de daglimiet voor inlogcodes voor dit e-mailadres bereikt. Probeer het morgen opnieuw.';

  @override
  String get errorAppCheckFailed =>
      'We konden deze versie van de app niet verifiëren. Werk Waysim bij of probeer het later opnieuw.';

  @override
  String get errorBoundToOtherDevice =>
      'Deze eSIM is al aan een ander apparaat gekoppeld.';

  @override
  String get agoJustNow => 'zojuist';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min geleden',
      one: '$count min geleden',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur geleden',
      one: '$count uur geleden',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen geleden',
      one: '$count dag geleden',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'In behandeling';

  @override
  String get statusNotInstalled => 'Niet geïnstalleerd';

  @override
  String get statusInstalled => 'Geïnstalleerd';

  @override
  String get statusActive => 'Actief';

  @override
  String get statusUsedUp => 'Verbruikt';

  @override
  String get statusExpired => 'Verlopen';

  @override
  String get statusFailedRefunded => 'Mislukt, terugbetaald';

  @override
  String get myEsimArchiveEmpty => 'Het archief is leeg';

  @override
  String esimLeftOf(String left, String total) {
    return '$left van $total over';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count dagen',
      one: 'Nog $count dag',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Installeer vóór $date';
  }

  @override
  String get esimValidityFromFirst => 'Geldig vanaf de eerste verbinding';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Bijgewerkt $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Bijgewerkt $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count landen',
      one: '$count land',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Installeren';

  @override
  String get howTitle => 'Zo werkt eSIM';

  @override
  String get howStep1Title => 'Kies een bundel';

  @override
  String get howStep1Body =>
      'Zoek je bestemming en kies hoeveel data en dagen je nodig hebt.';

  @override
  String get howStep2Title => 'Betaal de bundel';

  @override
  String get howStep2Body => 'Betaal met je kaart of saldo – met één tik.';

  @override
  String get howStep3Title => 'Installeer vóór vertrek';

  @override
  String get howStep3Body =>
      'Scan de QR-code of installeer met één tik zolang je wifi hebt. Verwijder de eSIM daarna niet.';

  @override
  String get howStep4Title => 'Zet hem aan na de landing';

  @override
  String get howStep4Body =>
      'Kies de Waysim-eSIM voor mobiele data en zet dataroaming ervoor aan.';

  @override
  String get esimDetailTitle => 'eSIM-gegevens';

  @override
  String get installOneTap => 'Met één tik installeren';

  @override
  String installOneTapNote(String date) {
    return 'Voor iPhone met iOS 17.4 of nieuwer · Installeer vóór $date';
  }

  @override
  String get installByQr => 'Installeren met QR-code';

  @override
  String get installQrNote =>
      'Scan de QR-code met de camera van de telefoon die je meeneemt: open dit scherm op een ander apparaat of print de code.';

  @override
  String get installQrRetryNote =>
      'Mislukt de installatie zonder melding over een ongeldige code? Wacht 5 minuten en probeer het nog één keer. Is de code niet meer geldig, vraag support dan om een nieuwe.';

  @override
  String get installArrivalNote =>
      'De eSIM maakt verbinding als je op je bestemming bent en je telefoon een lokaal netwerk vindt.';

  @override
  String get installStuckNote =>
      'Blijft de installatie hangen op ‘Verbinden’? Sluit het scherm en kijk bij Instellingen → Mobiel netwerk. Staat de eSIM daar, verwijder hem dan niet. Meldt de iPhone dat de code niet meer geldig is, probeer die code dan niet opnieuw en vraag support om een nieuwe.';

  @override
  String get installAlreadyIssued =>
      'Deze eSIM is al als geïnstalleerd of actief gemarkeerd. Kijk bij Instellingen → Mobiel netwerk. Ontbreekt hij, dan is de code misschien al gebruikt; vraag support om een nieuwe. Verwijder geen eSIM die al op je telefoon staat.';

  @override
  String get installLinkFailed =>
      'De installatie kon niet worden geopend. Gebruik de QR-code of handmatige installatie hieronder.';

  @override
  String get installManual => 'Handmatige installatie';

  @override
  String get esimSmdp => 'SM-DP+-adres';

  @override
  String get esimActivationCode => 'Activeringscode';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Volledige activeringscode';

  @override
  String get esimFullActivationCodeHint =>
      'Kies op Samsung/Android eSIM toevoegen → QR-code scannen → Activeringscode handmatig invoeren en plak de volledige code hierboven, die begint met LPA:1\$. Menunamen kunnen per telefoon verschillen.';

  @override
  String get installManualIosHint =>
      'Open op de iPhone Instellingen → Mobiel netwerk → Voeg eSIM toe → Gebruik QR-code → Voer gegevens handmatig in. Plak het SM-DP+-adres en de activeringscode hierboven en laat de bevestigingscode leeg.';

  @override
  String get esimKeepWarning =>
      'Verwijder de eSIM niet van je telefoon zolang de bundel actief is. Je kunt hem alleen op dezelfde telefoon opnieuw installeren.';

  @override
  String get esimRoamingWarning =>
      'Zet dataroaming uit voor je hoofdsim om roamingkosten van je eigen provider te voorkomen.';

  @override
  String get instructionsTitle => 'Instructies';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Maak verbinding met wifi.';

  @override
  String get iosStep2 => 'Open Instellingen → Mobiel netwerk → Voeg eSIM toe.';

  @override
  String get iosStep3 =>
      'Kies ‘Gebruik QR-code’ of ‘Voer gegevens handmatig in’.';

  @override
  String get iosStep4 =>
      'Noem de lijn ‘Waysim’. Houd je hoofdnummer voor bellen en iMessage.';

  @override
  String get iosStep5 =>
      'Zet na de landing de Waysim-lijn en Dataroaming aan en kies deze lijn voor mobiele data.';

  @override
  String get androidStep1 => 'Maak verbinding met wifi.';

  @override
  String get androidStep2 =>
      'Zoek in Instellingen naar Simkaartbeheer of Simkaarten en kies eSIM toevoegen (menunamen verschillen per telefoon).';

  @override
  String get androidStep3 =>
      'Kies ‘QR-code scannen’. Lukt scannen niet, tik dan onder de scanner op handmatig invoeren en plak de volledige activeringscode hierboven.';

  @override
  String get androidStep4 =>
      'Noem de lijn ‘Waysim’ en houd je hoofdsim voor bellen.';

  @override
  String get androidStep5 =>
      'Zet na de landing de Waysim-lijn en Dataroaming aan en gebruik deze lijn voor mobiele data.';

  @override
  String get usageTitle => 'Dataverbruik';

  @override
  String get usageUnlimitedNote =>
      'Onbeperkte bundel – het verbruik wordt door de provider getoond';

  @override
  String get topUpPackage => 'Bundel opwaarderen';

  @override
  String get topUpPlansTitle => 'Data toevoegen';

  @override
  String get topUpPlansSubtitle =>
      'Kies een bundel om aan deze eSIM toe te voegen';

  @override
  String get topUpPlansEmpty => 'Er zijn geen extra bundels voor deze eSIM.';

  @override
  String get topUpAddedTitle => 'Bundel toegevoegd';

  @override
  String get topUpAddedBody => 'De nieuwe data en dagen staan nu op je eSIM.';

  @override
  String get loginTitle => 'Inloggen of registreren';

  @override
  String get loginBody =>
      'We sturen een 6-cijferige code naar je e-mail. Geen wachtwoord nodig.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'naam@example.com';

  @override
  String get demoAccounts => 'Testaccounts';

  @override
  String get demoNewAccount => 'Nieuw account';

  @override
  String get demoExistingAccount => 'Account met geschiedenis';

  @override
  String demoCodeHint(String code) {
    return 'Testcode: $code (er wordt geen e-mail verstuurd)';
  }

  @override
  String get inviteLabel => 'Uitnodigingscode (optioneel)';

  @override
  String get termsConsent =>
      'Ik ben 18 jaar of ouder en ga akkoord met de Gebruiksvoorwaarden. Hoe we gegevens verwerken staat in het Privacybeleid.';

  @override
  String get termsConsentStart =>
      'Ik ben 18 jaar of ouder en ga akkoord met de ';

  @override
  String get termsOfUseLink => 'Gebruiksvoorwaarden';

  @override
  String get termsConsentMiddle => '. Hoe we gegevens verwerken staat in het ';

  @override
  String get privacyPolicyLink => 'Privacybeleid';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Voer een geldig e-mailadres in';

  @override
  String get loginErrorTerms => 'Accepteer de voorwaarden om door te gaan';

  @override
  String get codeTitle => 'Voer de code in';

  @override
  String get codeInstructions => 'Voer de 6-cijferige code in om door te gaan.';

  @override
  String get codeLabel => 'Code uit de e-mail';

  @override
  String resendIn(String time) {
    return 'Opnieuw versturen over $time';
  }

  @override
  String get resendNow => 'Opnieuw versturen';

  @override
  String get changeEmail => 'E-mail wijzigen';

  @override
  String get checkSpam => 'Geen e-mail? Kijk in je spammap.';

  @override
  String get codeErrorWrong => 'Onjuiste code. Probeer het opnieuw.';

  @override
  String get codeErrorExpired => 'Deze code is verlopen. Vraag een nieuwe aan.';

  @override
  String get codeErrorTooMany => 'Te veel pogingen. Probeer het later opnieuw.';

  @override
  String get nameTitle => 'Hoe mogen we je noemen?';

  @override
  String get nameBody => 'Optioneel – we gebruiken het om je te begroeten.';

  @override
  String get nameHint => 'Je naam';

  @override
  String get actionSkip => 'Overslaan';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Opwaarderen';

  @override
  String get orders => 'Bestellingen';

  @override
  String get inviteFriends => 'Vrienden uitnodigen';

  @override
  String get myDevices => 'Mijn apparaten';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get signOutConfirmTitle => 'Uitloggen?';

  @override
  String get signOutConfirmBody => 'Weet je zeker dat je wilt uitloggen?';

  @override
  String get settingsNotifications => 'Meldingen';

  @override
  String get notifEsimTitle => 'Meldingen';

  @override
  String get notifEsimBody => 'eSIM-status, saldo en dataverbruik';

  @override
  String get notifNewsTitle => 'Nieuws en aanbiedingen';

  @override
  String get notifNewsBody => 'Kortingen en nieuwe landen';

  @override
  String aboutVersion(String version, String build) {
    return 'Versie $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobiel internet voor op reis';

  @override
  String get aboutApp => 'Over de app';

  @override
  String get devicesTitle => 'Mijn apparaten';

  @override
  String get devicesNote =>
      'Beheer de apparaten die op je account zijn ingelogd.';

  @override
  String get deviceRemove => 'Apparaat verwijderen';

  @override
  String get deviceRemoveTitle => 'Dit apparaat verwijderen?';

  @override
  String deviceRemoveBody(String device) {
    return 'Uitloggen bij Waysim op $device? Je kunt op dat apparaat opnieuw inloggen.';
  }

  @override
  String get deviceRemoved => 'Apparaat verwijderd.';

  @override
  String get deviceThis => 'Dit apparaat';

  @override
  String deviceLastSeen(String ago) {
    return 'Laatst actief $ago';
  }

  @override
  String get deleteTitle => 'Account verwijderen';

  @override
  String get deleteWarnTitle => 'Dit kan niet ongedaan worden gemaakt';

  @override
  String deleteBullet1(String balance) {
    return 'Je saldo ($balance) en bonussen gaan verloren.';
  }

  @override
  String get deleteBullet2 =>
      'Nog niet geïnstalleerde bundels worden zonder terugbetaling geannuleerd.';

  @override
  String get deleteBullet3 =>
      'Al geïnstalleerde eSIM’s blijven werken tot de bundel afloopt.';

  @override
  String get deleteBullet4 =>
      'Persoonsgegevens worden binnen 30 dagen geanonimiseerd. Betaalgegevens worden bewaard zolang de wet dat vereist.';

  @override
  String get deleteRefundNote =>
      'Wil je een ongebruikte opwaardering terug? Neem contact op met support voordat je verwijdert.';

  @override
  String get deleteSupportLink => 'Contact met support';

  @override
  String deleteCodeBody(String email) {
    return 'Voer ter bevestiging de 6-cijferige code in die we naar $email hebben gestuurd.';
  }

  @override
  String get deleteConfirm => 'Mijn account verwijderen';

  @override
  String get deleteDone => 'Account verwijderd';

  @override
  String get topUpTitle => 'Saldo opwaarderen';

  @override
  String get topUpCurrentBalance => 'Huidig saldo';

  @override
  String get topUpChooseAmount => 'Kies een bedrag';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Voer een bedrag in van $min tot $max';
  }

  @override
  String get topUpMethod => 'Betaalmethode';

  @override
  String get topUpNote =>
      'Je saldo is alleen te gebruiken voor eSIM-bundels en kan niet worden opgenomen. Een ongebruikte opwaardering kan volgens het terugbetalingsbeleid worden terugbetaald. De betaaldienst kan kosten rekenen.';

  @override
  String topUpButton(String amount) {
    return '$amount opwaarderen';
  }

  @override
  String get contactsTitle => 'Contact';

  @override
  String get topUpDoneTitle => 'Saldo opgewaardeerd';

  @override
  String topUpDoneBody(String amount) {
    return '$amount is aan je saldo toegevoegd.';
  }

  @override
  String get actionDone => 'Klaar';

  @override
  String get topUpExpiredTitle => 'Betaling verlopen';

  @override
  String get topUpExpiredBody =>
      'Deze betaling is niet afgerond. Begin opnieuw om te betalen.';

  @override
  String get actionTryAgain => 'Opnieuw proberen';

  @override
  String get ordersTitle => 'Bestellingen';

  @override
  String get ordersTabPurchases => 'Aankopen';

  @override
  String get ordersTabTopUps => 'Opwaarderingen';

  @override
  String get ordersTabActivity => 'Activiteit';

  @override
  String get ordersEmptyPurchases => 'Nog geen aankopen';

  @override
  String get ordersEmptyTopUps => 'Nog geen opwaarderingen';

  @override
  String get ordersEmptyActivity => 'Nog geen saldoactiviteit';

  @override
  String get paymentDetailTitle => 'Betalingsgegevens';

  @override
  String get paymentDetailTransaction => 'Transactiegegevens';

  @override
  String get orderDetailTitle => 'Bestelgegevens';

  @override
  String get activityDetailTitle => 'Activiteitsgegevens';

  @override
  String get detailOrderNumber => 'Bestelnummer';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Bundel';

  @override
  String get detailFailureReason => 'Reden van mislukken';

  @override
  String get detailCompletedAt => 'Voltooid op';

  @override
  String get detailEsimId => 'eSIM-ID';

  @override
  String get detailOrderId => 'Bestel-ID';

  @override
  String get detailViewEsim => 'eSIM bekijken';

  @override
  String get detailType => 'Type';

  @override
  String get detailNote => 'Notitie';

  @override
  String get detailBalanceAfter => 'Saldo erna';

  @override
  String get detailReference => 'Gerelateerd item';

  @override
  String get detailEntryId => 'Activiteits-ID';

  @override
  String get detailViewReference => 'Gerelateerde gegevens bekijken';

  @override
  String get paymentDetailTopUpAmount => 'Opwaardeerbedrag';

  @override
  String get paymentDetailNumber => 'Betalingsnummer';

  @override
  String get paymentDetailDate => 'Aangemaakt';

  @override
  String get paymentDetailCredited => 'Aan saldo toegevoegd';

  @override
  String get paymentDetailCreditedAt => 'Bijgeschreven';

  @override
  String get paymentDetailId => 'Betalings-ID';

  @override
  String get paymentDetailReview =>
      'Deze betaling moet handmatig worden gecontroleerd voordat het saldo kan worden bijgewerkt.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Bestelling $number · $date';
  }

  @override
  String get orderCompleted => 'Voltooid';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Bundel opgewaardeerd · $place +$plan';
  }

  @override
  String get referralTitle => 'Vrienden uitnodigen';

  @override
  String referralHeroTitle(String reward) {
    return '$reward voor elke vriend';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Een vriend registreert zich met jouw code – jij krijgt $reward op je saldo.';
  }

  @override
  String get referralYourCode => 'Jouw code';

  @override
  String get referralShare => 'Uitnodiging delen';

  @override
  String referralShareText(String code) {
    return 'Binnenkort op reis? Ontdek de eSIM-bundels van Waysim. Gebruik mijn uitnodigingscode als je je registreert:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Binnenkort op reis? Ontdek de eSIM-bundels van Waysim. Registreer je via mijn uitnodigingslink:\n$link\n\nUitnodigingscode: $code';
  }

  @override
  String get referralStatInvited => 'Uitgenodigd';

  @override
  String get referralStatCredited => 'Bijgeschreven';

  @override
  String get referralStatPending => 'In controle';

  @override
  String get referralStatRejected => 'Afgewezen';

  @override
  String get referralRulesTitle => 'Regels';

  @override
  String get referralRule1 =>
      'De bonus is alleen te gebruiken voor eSIM-bundels en kan niet worden opgenomen.';

  @override
  String get referralRule2 =>
      'Alleen nieuwe Waysim-gebruikers tellen mee – één bonus per apparaat.';

  @override
  String get referralRule3 => 'Maximaal 10 bonussen per maand.';

  @override
  String get referralRule4 =>
      'Uitnodigingen worden automatisch gecontroleerd. Jezelf uitnodigen en nepaccounts worden afgewezen.';

  @override
  String get referralRule5 =>
      'Het bonusbedrag staat vast zodra je vriend zich registreert.';

  @override
  String get referralFullTerms => 'Volledige voorwaarden';

  @override
  String get referralYourInvites => 'Jouw uitnodigingen';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward bijgeschreven';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Geregistreerd: $date';
  }

  @override
  String get referralEmpty => 'Nog geen uitnodigingen';

  @override
  String get supportSheetTitle => 'Hoe kunnen we helpen?';

  @override
  String get supportAiTitle => 'Online AI-chat';

  @override
  String get supportAiBody => 'Direct antwoord, 24/7';

  @override
  String get supportMailTitle => 'Schrijf ons';

  @override
  String get supportMailBody => 'Een medewerker antwoordt per e-mail';

  @override
  String supportMailSubject(String id) {
    return 'Waysim – vraag, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Beschrijf hier je vraag.\n\n— Technische gegevens —\nID: $id\nApp: $app\nSysteem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Geen mailapp gevonden. Ons adres is $email.';
  }

  @override
  String get actionCopyAddress => 'Adres kopiëren';

  @override
  String get chatTitle => 'Waysim-assistent';

  @override
  String get chatBadge => 'Werkt met AI';

  @override
  String get chatDisclaimer =>
      'AI kan fouten maken. De assistent ziet je betalingen niet en kan je saldo niet wijzigen. Stuur geen wachtwoorden of kaartgegevens.';

  @override
  String get chatGreeting =>
      'Hoi! Ik ben de AI-assistent van Waysim. Vraag me alles over bundels, eSIM installeren of verbinding in het buitenland.';

  @override
  String get chatChipInstall => 'Hoe installeer ik een eSIM?';

  @override
  String get chatChipChoose => 'Welke bundel moet ik kiezen?';

  @override
  String get chatChipNetwork => 'Mijn eSIM maakt geen verbinding';

  @override
  String get chatNotHelped => 'Niet geholpen?';

  @override
  String get chatContactHuman => 'Contact met support';

  @override
  String get chatInputHint => 'Typ een bericht';

  @override
  String get chatHistoryNote => 'De chatgeschiedenis wordt 30 dagen bewaard';

  @override
  String get updateRequiredTitle => 'Werk de app bij';

  @override
  String get updateRequiredBody =>
      'Deze versie wordt niet meer ondersteund. Werk Waysim bij om eSIM’s te blijven kopen en gebruiken.';

  @override
  String get updateRequiredAction => 'Bijwerken';

  @override
  String get integrityWarningTitle =>
      'Dit apparaat kan geen uitnodigingsbonussen verdienen';

  @override
  String get integrityWarningBody =>
      'Je telefoon lijkt aangepast (root, jailbreak of emulator). Al het andere werkt gewoon.';

  @override
  String get noConnectionTitle => 'Je bent offline';

  @override
  String get noConnectionBody =>
      'Waysim heeft internet nodig om bundels en je eSIM’s te laden. Controleer wifi of mobiele data en probeer het opnieuw.';

  @override
  String get noConnectionWaiting => 'Wachten op verbinding…';

  @override
  String get noConnectionContinue => 'Offline doorgaan';

  @override
  String get statusSuspended => 'Opgeschort';

  @override
  String get statusCancelled => 'Geannuleerd';

  @override
  String get statusRevoked => 'Ingetrokken';

  @override
  String get statusFailed => 'Mislukt';

  @override
  String get paymentReview => 'Betaling in controle';

  @override
  String get paymentPending => 'In afwachting';

  @override
  String get supportTeam => 'Supportteam';

  @override
  String get supportLiveDisclaimer =>
      'Je berichten gaan naar het supportteam van Waysim.';

  @override
  String get supportLiveGreeting =>
      'Stuur ons je vraag over Waysim of je eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Ongeldige uitnodigingscode. Controleer de code en probeer het opnieuw.';

  @override
  String get paymentFailed => 'Betaling niet afgerond';

  @override
  String get paymentFailedBody =>
      'Deze betaling is niet afgerond. Neem contact op met support als er geld is afgeschreven.';

  @override
  String get activationOnInstall => 'Gaat in zodra de eSIM is geïnstalleerd.';

  @override
  String get notifPromptTitle => 'Sta meldingen toe en haal alles uit Waysim';

  @override
  String get notifPromptBody =>
      'Krijg een seintje als je data bijna op is. Af en toe sturen we ook aanbiedingen – je kunt dit altijd wijzigen in je profiel.';

  @override
  String get notifPromptLater => 'Misschien later';

  @override
  String get notifPromptEnable => 'Aanzetten';

  @override
  String get compatNoRow => 'Je apparaat ondersteunt geen eSIM’s';

  @override
  String get compatNoSheetTitle => 'Controleer je apparaat';

  @override
  String get compatNoBody =>
      'Je kunt Waysim misschien niet op dit apparaat gebruiken.';

  @override
  String get compatNoOtherLead => 'Koop je voor een ander apparaat, ';

  @override
  String get compatNoOtherBold =>
      'controleer dan of het eSIM’s ondersteunt en geen sim- of netwerklock heeft.';

  @override
  String get compatYesRow => 'Je apparaat ondersteunt eSIM’s';

  @override
  String get compatYesLead =>
      'Mooi! Heb je je apparaat via een provider gekregen, ';

  @override
  String get compatYesBold =>
      'controleer dan of het geen sim- of netwerklock heeft.';

  @override
  String get compatLockTitle =>
      'Zo controleer je of je apparaat een sim- of netwerklock heeft';

  @override
  String get compatLockIos =>
      'Open Instellingen → Algemeen → Info. Bij simlock hoort ‘Geen simbeperkingen’ te staan. Door een simlock werkt een reis-eSIM mogelijk niet.';

  @override
  String get compatLockAndroid =>
      'Open de instellingen van je apparaat en zoek naar sim-, provider- of netwerklock (bijvoorbeeld Instellingen → Verbindingen → Simkaartbeheer). Zie je geen lock of beperkingen, dan zit je goed!';

  @override
  String get compatLockTip =>
      'Zie je wel een lock of beperking, dan moet je misschien contact opnemen met je provider.';

  @override
  String get compatNoCheckDevices => 'Ondersteunde apparaten bekijken';

  @override
  String get installTroubleTitle => 'Lukt installeren niet?';

  @override
  String get installTroubleStep1 =>
      'Gebruik een stabiele wifi-verbinding en zet VPN uit.';

  @override
  String get installTroubleStep2 =>
      'Kijk eerst bij Instellingen → Mobiel netwerk. Staat de eSIM er al, verwijder hem dan niet. Staat hij er niet en zag je geen melding over een ongeldige code, start de telefoon dan opnieuw op en probeer het nog één keer.';

  @override
  String get installTroubleStepResetIos =>
      'Alleen als wifi of mobiele data zelf niet werkt: Instellingen → Algemeen → Zet over of stel iPhone opnieuw in → Stel opnieuw in → Herstel netwerkinstellingen. Bewaarde wifi-wachtwoorden worden gewist. Een ongeldige eSIM-code los je hiermee niet op.';

  @override
  String get installTroubleStepResetAndroid =>
      'Alleen als wifi of mobiele data zelf niet werkt: Instellingen → Systeem → Resetopties → Wifi, mobiel en bluetooth resetten. Bewaarde wifi-wachtwoorden worden gewist. Een ongeldige eSIM-code los je hiermee niet op.';

  @override
  String get installTroubleStep4 =>
      'Meldt je telefoon dat de code niet meer geldig is, probeer dezelfde QR- of handmatige code dan niet opnieuw. Vraag support om een nieuwe; verwijder geen eSIM die al op je telefoon staat.';

  @override
  String get installTroubleStep5 =>
      'Lukt het nog steeds niet? Neem via de app contact op met support.';

  @override
  String installStuckTitle(int minutes) {
    return 'Al $minutes min aan het installeren';
  }

  @override
  String get installStuckBody =>
      'Sluit de installatie en kijk bij Instellingen → Mobiel netwerk. Meldt je telefoon dat de code niet meer geldig is, vraag support dan om een nieuwe. Het herstellen van netwerkinstellingen vernieuwt de code niet.';

  @override
  String get installStuckRestart => 'Timer opnieuw starten';

  @override
  String get installCancelledByProvider =>
      'Deze eSIM is als geannuleerd gemarkeerd. Het herstellen van netwerkinstellingen brengt de code niet terug. Neem contact op met support.';

  @override
  String get installNetworkResetGuide => 'Stappen voor netwerkherstel';

  @override
  String get installNetworkResetWarning =>
      'Herstel netwerkinstellingen verwijdert geen opgeslagen eSIM’s. Het wist wifi-wachtwoorden en herstelt mobiele, VPN- en APN-instellingen, dus je verbinding kan even wegvallen. Kies niet voor het verwijderen van alle eSIM’s.';

  @override
  String get installNetworkResetSettingsHint =>
      'Op de iPhone opent dit de instellingen van Waysim. Tik linksboven op Instellingen en dan op Algemeen → Zet over of stel iPhone opnieuw in → Stel opnieuw in → Herstel netwerkinstellingen.';

  @override
  String get installResetStep1 => 'Open de app Instellingen op de iPhone';

  @override
  String get installResetStep2 => 'Algemeen';

  @override
  String get installResetStep3 => 'Zet over of stel iPhone opnieuw in';

  @override
  String get installResetStep4 => 'Stel opnieuw in';

  @override
  String get installResetStep5 => 'Herstel netwerkinstellingen';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Is de eSIM geïnstalleerd? Loopt het vast, open dan de app voor de oplossing.';

  @override
  String get installOpenSettings => 'Instellingen openen';

  @override
  String get installOpenSettingsHint =>
      'Opent de instellingen van je telefoon.';

  @override
  String get cardWaitingTitle => 'Je betaling wordt bevestigd';

  @override
  String get cardWaitingBody =>
      'Dit duurt meestal een paar seconden. Het scherm wordt vanzelf bijgewerkt.';

  @override
  String get cardProcessingTitle => 'Betaling wordt verwerkt';

  @override
  String get cardProcessingBody =>
      'Dit duurt langer dan normaal. Je kunt dit scherm sluiten – we sturen een melding als de betaling is gelukt.';

  @override
  String get cardFailedBody =>
      'De betaling is niet gelukt. Probeer het opnieuw of gebruik een andere kaart.';

  @override
  String get cardOnBalanceBody =>
      'De bestelling is niet gelukt, dus we hebben je betaling aan je saldo toegevoegd. Kies opnieuw een bundel en betaal met je saldo.';

  @override
  String get paymentRefunded => 'Terugbetaald';

  @override
  String get paymentCardRefund => 'Terugbetaling op kaart';

  @override
  String get paymentOrderTitle => 'eSIM-aankoop';

  @override
  String get orderTopUpTitle => 'Saldo-opwaardering';

  @override
  String get onboardingLandedTitle => 'Jij bent geland.\nHet internet niet.';

  @override
  String get onboardingLandedBody =>
      'De kaart laadt niet, je kunt geen taxi bellen en de wifi op het vliegveld vraagt weer om registratie.';

  @override
  String get onboardingLandedAction => 'Herkenbaar. Wat nu?';

  @override
  String get onboardingWhereTitle => 'Waar gaan we heen?';

  @override
  String get onboardingWhereBody =>
      'Meer dan 200 landen en regio’s. Kies je bestemming en bundel in een paar tikken.';

  @override
  String get onboardingEsimTitle => 'Geen plastic.\nGeen paperclip.';

  @override
  String get onboardingEsimBody =>
      'De eSIM installeer je in een paar minuten vanuit de app. Het makkelijkst thuis, via wifi.';

  @override
  String get onboardingOnlineTitle => 'Geland –\nen meteen online';

  @override
  String get onboardingOnlineBody =>
      'Zet je Waysim-eSIM aan en kaarten, chats en taxi’s werken meteen.';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingStart => 'Aan de slag';

  @override
  String topUpStorePrice(String price) {
    return 'Je betaalt $price';
  }

  @override
  String get topUpUnavailable =>
      'Opwaarderen is tijdelijk niet mogelijk. Probeer het later opnieuw.';

  @override
  String get achievements => 'Prestaties';

  @override
  String get friends => 'Vrienden';

  @override
  String get myTickets => 'Mijn tickets';

  @override
  String levelLabel(int level) {
    return 'Niveau $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count munten',
      one: '$count munt',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Uw jaar eindigt op $date. Resterend: $days. Daarna beginnen de niveaus opnieuw.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'Nog nodige eSIM’s voor niveau $level: $count';
  }

  @override
  String get levelTop => 'U hebt de hele route voltooid';

  @override
  String levelNeed(int count) {
    return 'Te installeren eSIM’s: $count';
  }

  @override
  String get levelsTitle => 'Niveaus';

  @override
  String get ticketsEmpty =>
      'Een ticket verschijnt als u een eSIM installeert. Tickets worden nooit gewist.';

  @override
  String get allTickets => 'Alle tickets';

  @override
  String get statTrips => 'Reizen';

  @override
  String get statData => 'Data';

  @override
  String get statDays => 'Dagen online';

  @override
  String get rulesTitle => 'Wat telt';

  @override
  String ruleLevel(String price) {
    return 'eSIM’s vanaf $price die u met geld kocht en installeerde, tellen mee voor uw niveau.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Als een vriend uw cadeau vanaf $price installeert: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Uitgenodigde vriend, na zijn eerste eSIM vanaf $price: $inviter voor u, $invitee voor hem. Beloonde uitnodigingen per jaar: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Na het laatste niveau levert een eSIM vanaf $price voor een nieuw land $coins op. Elk land één keer per jaar.';
  }

  @override
  String ruleCoins(String price) {
    return '1 munt = $price. Munten zijn alleen voor eSIM’s: uitbetalen of versturen kan niet.';
  }

  @override
  String get ruleOrder =>
      'Een bestelling betaald met munten telt niet mee voor uw niveau en levert geen nieuwe munten op.';

  @override
  String get ruleRefund =>
      'Bij terugbetaling komen uitgegeven munten terug en vervallen de beloningen van die eSIM.';

  @override
  String get ruleReset =>
      'De niveaus beginnen één keer per jaar opnieuw. Munten en tickets blijven.';

  @override
  String get coinHistory => 'Geschiedenis';

  @override
  String get coinHistoryEmpty => 'Nog geen munten';

  @override
  String get coinSpend => 'Uitgeven aan een eSIM';

  @override
  String get coinKindLevel => 'Nieuw niveau';

  @override
  String get coinKindGift => 'Cadeau geïnstalleerd';

  @override
  String get coinKindReferral => 'Uitnodiging';

  @override
  String get coinKindCountry => 'Nieuw land';

  @override
  String get coinKindSpend => 'Betaald met munten';

  @override
  String get coinKindReturn => 'Munten terug';

  @override
  String get coinKindClawback => 'Beloning ingetrokken';

  @override
  String get coinKindAdjustment => 'Correctie';

  @override
  String get yourFriendId => 'Uw ID voor vrienden';

  @override
  String get addFriend => 'Vriend toevoegen';

  @override
  String get friendIdHint =>
      'Voer de ID van uw vriend in. Die staat bovenaan zijn profiel.';

  @override
  String get friendIdField => 'ID van vriend';

  @override
  String get actionFind => 'Zoeken';

  @override
  String get friendNotFound =>
      'Deze ID bestaat niet. Controleer en probeer opnieuw.';

  @override
  String get sendRequest => 'Verzoek sturen';

  @override
  String get requestSent => 'Verzoek verstuurd';

  @override
  String get friendRequestIncoming => 'wil u als vriend toevoegen';

  @override
  String get alreadyFriends => 'U bent al vrienden';

  @override
  String get thisIsYou => 'Dit is uw eigen ID';

  @override
  String get actionAccept => 'Accepteren';

  @override
  String get actionDecline => 'Weigeren';

  @override
  String get actionCancelRequest => 'Verzoek intrekken';

  @override
  String get friendsEmptyTitle => 'Samen reizen';

  @override
  String get friendsEmptyBody =>
      'Voeg vrienden toe via hun ID, bekijk hun niveaus en geef ze eSIM’s cadeau.';

  @override
  String get friendRemove => 'Uit vrienden verwijderen';

  @override
  String get friendBlock => 'Blokkeren';

  @override
  String get friendUnblock => 'Deblokkeren';

  @override
  String friendRemoveBody(String name) {
    return '$name verdwijnt uit uw vrienden.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name kan u geen verzoeken of cadeaus meer sturen.';
  }

  @override
  String get blockedTitle => 'Geblokkeerd';

  @override
  String get blockedEmpty => 'U hebt niemand geblokkeerd';

  @override
  String get giveEsim => 'eSIM cadeau geven';

  @override
  String get myGifts => 'Mijn cadeaus';

  @override
  String get giftsSent => 'Verstuurd';

  @override
  String get giftsReceived => 'Ontvangen';

  @override
  String get giftsEmpty => 'Nog geen cadeaus';

  @override
  String giftTo(String name) {
    return 'voor $name';
  }

  @override
  String giftFrom(String name) {
    return 'Cadeau van $name';
  }

  @override
  String get giftStatusPending => 'In afwachting';

  @override
  String giftSentYou(String name) {
    return '$name stuurt u een cadeau';
  }

  @override
  String get giftOpen => 'Cadeau openen';

  @override
  String get giftDaysStart =>
      'De dagen beginnen zodra u daar verbinding maakt.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins zodra $name het installeert';
  }

  @override
  String get giftOnTheWay => 'Het cadeau is onderweg';

  @override
  String giftNotified(String name) {
    return '$name heeft zojuist een melding gekregen.';
  }

  @override
  String giftSentTo(String name) {
    return 'Cadeau voor $name verstuurd';
  }

  @override
  String get someFriend => 'een vriend';

  @override
  String get checkoutForFriend => 'Deze eSIM is voor een vriend';

  @override
  String get checkoutOneMore => 'Nog een voor een vriend';

  @override
  String get checkoutChooseFriend => 'Kies een vriend';

  @override
  String get checkoutNoFriends =>
      'Voeg eerst een vriend toe om een cadeau te sturen.';

  @override
  String giftPaper(int number) {
    return 'Cadeaupapier $number';
  }

  @override
  String get giftMessage => 'Voeg een berichtje toe';

  @override
  String checkoutUseCoins(int count) {
    return 'Munten gebruiken: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Dekt $value van $price';
  }

  @override
  String get checkoutYourEsim => 'Uw eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Cadeau voor $name';
  }

  @override
  String get checkoutToPay => 'Te betalen';

  @override
  String checkoutPayCoins(int count) {
    return 'Betalen met munten: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'De telefoon van $name ondersteunt eSIM mogelijk niet.';
  }

  @override
  String get checkoutLevelStep => '+1 voor uw niveau na installatie';

  @override
  String get checkoutTooCheap =>
      'Deze eSIM is te goedkoop om mee te tellen voor niveaus en munten';

  @override
  String get errorNotFriends => 'U kunt alleen cadeaus naar vrienden sturen.';

  @override
  String get errorFriendBlocked => 'Deze persoon is geblokkeerd.';

  @override
  String get errorFriendLimit => 'U hebt de vriendenlimiet bereikt.';

  @override
  String get errorGiftUnavailable => 'Dit cadeau is niet beschikbaar.';

  @override
  String get errorInsufficientCoins => 'Niet genoeg Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'U bent nu: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Nieuw ticket: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name heeft uw cadeau geïnstalleerd';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'U hebt nu $coins.';
  }

  @override
  String get eventSeasonTitle => 'Nieuw jaar, nieuwe route';

  @override
  String eventSeasonBody(int level) {
    return 'U eindigde op niveau $level. Niveaus en beloningen beginnen opnieuw.';
  }

  @override
  String get eventSeasonKeep => 'Uw munten en tickets blijven.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins voor een vriend';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Uw vriend krijgt $coins. U krijgt ze allebei na installatie van zijn eerste eSIM vanaf $price.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Beloonde uitnodigingen per jaar: $count';
  }

  @override
  String get scanQr => 'QR-code scannen';

  @override
  String get scanQrNoCamera =>
      'Geen toegang tot de camera. Sta dit toe in de telefooninstellingen of voer de ID in.';

  @override
  String get friendQrHint =>
      'Je vriend kan deze code scannen om je toe te voegen';

  @override
  String get photoTitle => 'Profielfoto';

  @override
  String get photoVisible => 'Je vrienden zien deze.';

  @override
  String get photoChoose => 'Foto kiezen';

  @override
  String get photoRemove => 'Foto verwijderen';

  @override
  String get photoFailed =>
      'De foto kon niet worden geopend. Probeer een andere.';
}
