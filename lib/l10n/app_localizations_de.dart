// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Start';

  @override
  String get tabMyEsim => 'Meine eSIM';

  @override
  String get tabProfile => 'Profil';

  @override
  String greetingNamed(String name) {
    return 'Hallo, $name!';
  }

  @override
  String get greeting => 'Hallo!';

  @override
  String get signIn => 'Anmelden';

  @override
  String get searchHint => 'Wo brauchst du eine eSIM?';

  @override
  String get supportFabLabel => 'Support';

  @override
  String get homeLocal => 'Lokal';

  @override
  String get homeRegional => 'Regional';

  @override
  String priceFrom(String price) {
    return 'ab $price';
  }

  @override
  String get myEsimTitle => 'Meine eSIM';

  @override
  String get myEsimCurrent => 'Aktuell';

  @override
  String get myEsimArchive => 'Archiv';

  @override
  String get myEsimEmptyTitle => 'Noch keine eSIMs';

  @override
  String get myEsimEmptyBody =>
      'Kaufe einen Tarif für deine Reise – das dauert nur ein paar Minuten.';

  @override
  String get buyEsim => 'eSIM holen';

  @override
  String get howEsimWorks => 'So funktioniert eSIM';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGuestTitle => 'Melde dich an, um eSIMs zu kaufen';

  @override
  String get profileGuestBody =>
      'Käufe, Guthaben und eSIMs werden in deinem Konto gespeichert.';

  @override
  String get signUp => 'Registrieren';

  @override
  String get settings => 'Einstellungen';

  @override
  String get more => 'Mehr';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsTheme => 'Design';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get actionRetry => 'Wiederholen';

  @override
  String get offlineBanner => 'Keine Verbindung';

  @override
  String get errorNetwork =>
      'Keine Internetverbindung. Prüfe dein Netz und versuche es erneut.';

  @override
  String get errorTimeout => 'Zeitüberschreitung. Bitte versuche es erneut.';

  @override
  String get errorServer =>
      'Bei uns ist etwas schiefgelaufen. Bitte versuche es später erneut.';

  @override
  String get errorUnauthorized =>
      'Deine Sitzung ist abgelaufen. Bitte melde dich erneut an.';

  @override
  String get signedOutOnDevice =>
      'Du wurdest auf diesem Gerät abgemeldet. Bitte melde dich erneut an.';

  @override
  String get errorNotFound => 'Wir konnten das Gesuchte nicht finden.';

  @override
  String get errorUnknown =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get actionCopy => 'Kopieren';

  @override
  String get toastCopied => 'Kopiert';

  @override
  String get actionContinue => 'Weiter';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionClose => 'Schließen';

  @override
  String get actionGotIt => 'Verstanden';

  @override
  String get actionLater => 'Später';

  @override
  String get actionPasteCode => 'Code einfügen';

  @override
  String get settingsGallery => 'Design-Galerie (Debug)';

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
      other: '$count Tage',
      one: '$count Tag',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Unbegrenzt';

  @override
  String dailyAllowance(String size) {
    return '$size pro Tag';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Unbegrenzt · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Länder',
      one: '$count Land',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Was ist eine eSIM?';

  @override
  String get bannerEsimBody =>
      'Eine digitale SIM-Karte: in Minuten eingerichtet, ganz ohne Plastik';

  @override
  String get bannerEsimAction => 'So funktioniert’s →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Freunde einladen – $reward erhalten';
  }

  @override
  String get bannerInviteAction => 'Einladen →';

  @override
  String get bannerTravelTitle => 'Online auf jeder Reise';

  @override
  String get bannerTravelBody => 'Lokale Tarife für beliebte Reiseziele';

  @override
  String get bannerTravelAction => 'Länder ansehen →';

  @override
  String get catalogEmpty => 'Noch keine Reiseziele';

  @override
  String get searchRecent => 'Letzte Suchen';

  @override
  String get searchClear => 'Löschen';

  @override
  String get searchCountries => 'Länder';

  @override
  String get searchRegions => 'Regionen';

  @override
  String searchNoResults(String query) {
    return 'Nichts gefunden für „$query“';
  }

  @override
  String get searchNoResultsHint =>
      'Versuche es mit einem Ländernamen oder -code, z. B. „Türkei“ oder „US“.';

  @override
  String get searchBack => 'Zurück';

  @override
  String get compatSheetTitle => 'Unterstützt mein Handy eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim kann die eSIM-Hardware dieses iPhones nicht automatisch prüfen. Einige regionale Modelle nutzen zwei physische SIM-Karten, daher funktioniert ein eSIM-Tarif auf diesem Handy möglicherweise nicht.';

  @override
  String get compatSheetAndroid =>
      'Waysim konnte nicht prüfen, ob dieses Gerät eSIM unterstützt. Sieh vor dem Kauf in den Herstellerangaben nach.';

  @override
  String get compatUnverifiedRow => 'eSIM-Unterstützung nicht bestätigt';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro unterstützt eSIM in den meisten Regionen';

  @override
  String get compat12ProSheet =>
      'Die iPhone 12 Pro-Modelle A2341, A2406 und A2407 unterstützen eSIM. Das Modell A2408 für Festlandchina, Hongkong und Macau nutzt zwei physische SIM-Karten. iOS teilt Waysim diese regionale Modellnummer nicht mit.';

  @override
  String get compatWarningTitle =>
      'Dein Handy unterstützt eSIM möglicherweise nicht';

  @override
  String get compatWarningBody =>
      'Du kannst den Tarif trotzdem kaufen, aber die eSIM funktioniert nicht auf einem Handy ohne eSIM-Unterstützung. Trotzdem fortfahren?';

  @override
  String get actionContinueAnyway => 'Trotzdem fortfahren';

  @override
  String get packagesUnlimited => 'Unbegrenzt';

  @override
  String get packagesLimited => 'Begrenzt';

  @override
  String get packagesChoose => 'Tarif wählen';

  @override
  String get esimActivatingNote =>
      'In manchen Ländern wird die eSIM erst aktiviert, wenn du angekommen bist und dein Handy ein lokales Netz findet. Bis dahin kann in den Einstellungen „Aktivieren …“ stehen. Das ist normal: Lösche die eSIM nicht.';

  @override
  String get packagesEmpty => 'Keine Tarife in dieser Kategorie';

  @override
  String get packageDetailsLink => 'Tarifdetails';

  @override
  String buyFor(String price) {
    return 'Für $price kaufen';
  }

  @override
  String get purchaseDisclaimer =>
      'Mit der Bestellung bestätigst du, dass dein Gerät eSIM-fähig ist und keinen SIM-Lock hat.';

  @override
  String get oneTimePurchase =>
      'Einmaliger Kauf – kein Abo, keine automatische Verlängerung.';

  @override
  String get detailCoverage => 'Abdeckung';

  @override
  String get detailData => 'Daten';

  @override
  String detailDataFull(String size) {
    return '$size mit voller Geschwindigkeit';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Unbegrenzt, $size pro Tag mit voller Geschwindigkeit';
  }

  @override
  String get detailValidity => 'Gültigkeit';

  @override
  String get detailValidityNote =>
      'Beginnt, sobald sich die eSIM am Reiseziel zum ersten Mal mit einem Netz verbindet';

  @override
  String get detailNetwork => 'Netz';

  @override
  String get detailHotspot => 'Hotspot';

  @override
  String get detailTopUp => 'Aufladung';

  @override
  String get detailCalls => 'Anrufe & SMS';

  @override
  String get detailInstall => 'Installation';

  @override
  String get detailAvailable => 'Verfügbar';

  @override
  String get detailUnavailable => 'Nicht verfügbar';

  @override
  String get detailDataOnly => 'Nur Daten';

  @override
  String get detailCallsIncluded => 'Inklusive';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Innerhalb von $count Tagen',
      one: 'Innerhalb von $count Tag',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Abgedeckte Länder';

  @override
  String get confirmTitle => 'Kauf bestätigen';

  @override
  String get confirmPrice => 'Preis';

  @override
  String get confirmBalanceNow => 'Guthaben jetzt';

  @override
  String get confirmBalanceAfter => 'Guthaben nach dem Kauf';

  @override
  String get confirmConsent =>
      'Ich möchte, dass die eSIM sofort ausgestellt wird, und verstehe, dass ich den Kauf nach der Installation nicht mehr stornieren kann. Einmaliger Kauf – kein Abo, keine automatische Verlängerung.';

  @override
  String confirmPay(String price) {
    return '$price bezahlen';
  }

  @override
  String get insufficientTitle => 'Guthaben reicht nicht aus';

  @override
  String insufficientBody(String missing) {
    return 'Dir fehlen noch $missing für diesen Tarif.';
  }

  @override
  String insufficientAction(String amount) {
    return '$amount aufladen';
  }

  @override
  String get orderPreparing => 'Deine eSIM wird eingerichtet …';

  @override
  String get orderPreparingHint => 'Das dauert meist nur ein paar Sekunden.';

  @override
  String get orderSlow =>
      'Das dauert länger als üblich. Wir benachrichtigen dich, sobald deine eSIM bereit ist.';

  @override
  String get orderFailedTitle => 'Bestellung konnte nicht abgeschlossen werden';

  @override
  String get orderFailedBody =>
      'Falls etwas abgebucht wurde, ist das Geld wieder auf deinem Guthaben.';

  @override
  String orderPriceChanged(String price) {
    return 'Der Preis hat sich auf $price geändert. Prüfe ihn und versuche es erneut.';
  }

  @override
  String get orderBackToPlans => 'Zurück zu den Tarifen';

  @override
  String get actionGoToMyEsim => 'Zu „Meine eSIM“';

  @override
  String get esimReadyTitle => 'Die eSIM ist bereit!';

  @override
  String get esimReadyBody =>
      'Installiere sie jetzt, solange du WLAN hast. Die Tage des Tarifs zählen erst, wenn du dich am Reiseziel verbindest.';

  @override
  String get esimInstall => 'eSIM installieren';

  @override
  String get maintenanceBanner =>
      'Käufe und Aufladungen sind vorübergehend pausiert.';

  @override
  String get errorMaintenance =>
      'Käufe sind vorübergehend pausiert. Bitte versuche es später erneut.';

  @override
  String get errorPackageUnavailable =>
      'Dieser Tarif ist nicht mehr verfügbar.';

  @override
  String get errorOrderFailed =>
      'Die Bestellung konnte nicht abgeschlossen werden. Falls etwas abgebucht wurde, ist das Geld wieder auf deinem Guthaben.';

  @override
  String get errorTooManyRequests =>
      'Zu viele Anfragen. Bitte warte einen Moment.';

  @override
  String get errorOtpDailyLimit =>
      'Du hast das Tageslimit an Anmeldecodes für diese E-Mail erreicht. Bitte versuche es morgen erneut.';

  @override
  String get errorAppCheckFailed =>
      'Wir konnten diese Kopie der App nicht überprüfen. Aktualisiere Waysim oder versuche es später erneut.';

  @override
  String get errorBoundToOtherDevice =>
      'Diese eSIM ist bereits mit einem anderen Gerät verknüpft.';

  @override
  String get agoJustNow => 'gerade eben';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Min.',
      one: 'vor $count Min.',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Std.',
      one: 'vor $count Std.',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor $count Tag',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Guthaben';

  @override
  String get statusProvisioning => 'In Bearbeitung';

  @override
  String get statusNotInstalled => 'Nicht installiert';

  @override
  String get statusInstalled => 'Installiert';

  @override
  String get statusActive => 'Aktiv';

  @override
  String get statusUsedUp => 'Aufgebraucht';

  @override
  String get statusExpired => 'Abgelaufen';

  @override
  String get statusFailedRefunded => 'Fehlgeschlagen, erstattet';

  @override
  String get myEsimArchiveEmpty => 'Das Archiv ist leer';

  @override
  String esimLeftOf(String left, String total) {
    return '$left von $total übrig';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Tage',
      one: 'Noch $count Tag',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Installieren bis $date';
  }

  @override
  String get esimValidityFromFirst =>
      'Gültigkeit beginnt mit der ersten Verbindung';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Aktualisiert $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Aktualisiert $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Länder',
      one: '$count Land',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Installieren';

  @override
  String get howTitle => 'So funktioniert eSIM';

  @override
  String get howStep1Title => 'Tarif wählen';

  @override
  String get howStep1Body =>
      'Finde dein Reiseziel und wähle Datenvolumen und Anzahl der Tage.';

  @override
  String get howStep2Title => 'Tarif bezahlen';

  @override
  String get howStep2Body =>
      'Bezahle per Karte oder mit deinem Guthaben – ein Tippen genügt.';

  @override
  String get howStep3Title => 'Vor der Reise installieren';

  @override
  String get howStep3Body =>
      'Scanne den QR-Code oder installiere mit einem Tippen, solange du WLAN hast. Lösche die eSIM danach nicht.';

  @override
  String get howStep4Title => 'Nach der Landung einschalten';

  @override
  String get howStep4Body =>
      'Wähle die Waysim-eSIM für mobile Daten und schalte Datenroaming für sie ein.';

  @override
  String get esimDetailTitle => 'eSIM-Details';

  @override
  String get installOneTap => 'Mit einem Tippen installieren';

  @override
  String installOneTapNote(String date) {
    return 'Für iPhone mit iOS 17.4 oder neuer · Installieren bis $date';
  }

  @override
  String get installByQr => 'Per QR-Code installieren';

  @override
  String get installQrNote =>
      'Scanne den QR-Code mit der Kamera des Handys, mit dem du reist: Öffne diesen Bildschirm auf einem anderen Gerät oder drucke den Code aus.';

  @override
  String get installQrRetryNote =>
      'Wenn die Installation ohne Hinweis auf einen ungültigen Code fehlschlägt, warte 5 Minuten und versuche es noch einmal. Ist der Code nicht mehr gültig, bitte den Support um Ersatz.';

  @override
  String get installArrivalNote =>
      'Die eSIM verbindet sich, wenn du am Reiseziel ankommst und dein Handy ein lokales Netz findet.';

  @override
  String get installStuckNote =>
      'Hängt die Installation bei „Verbinden“? Schließe sie und prüfe Einstellungen → Mobilfunk. Ist die eSIM dort, lösche sie nicht. Meldet das iPhone, dass der Code nicht mehr gültig ist, versuche ihn nicht erneut und bitte den Support um Ersatz.';

  @override
  String get installAlreadyIssued =>
      'Diese eSIM ist bereits als installiert oder aktiv markiert. Prüfe Einstellungen → Mobilfunk. Fehlt sie dort, wurde ihr Code vielleicht schon verwendet; bitte den Support um Ersatz. Lösche keine eSIM, die bereits auf deinem Handy ist.';

  @override
  String get installLinkFailed =>
      'Die Installation konnte nicht geöffnet werden. Nutze unten den QR-Code oder die manuelle Installation.';

  @override
  String get installManual => 'Manuelle Installation';

  @override
  String get esimSmdp => 'SM-DP+-Adresse';

  @override
  String get esimActivationCode => 'Aktivierungscode';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Vollständiger Aktivierungscode';

  @override
  String get esimFullActivationCodeHint =>
      'Wähle auf Samsung/Android eSIM hinzufügen → QR-Code scannen → Aktivierungscode manuell eingeben und füge den vollständigen Code von oben ein, der mit LPA:1\$ beginnt. Die Menünamen können je nach Handy abweichen.';

  @override
  String get installManualIosHint =>
      'Öffne auf dem iPhone Einstellungen → Mobilfunk → eSIM hinzufügen → QR-Code verwenden → Details manuell eingeben. Füge die SM-DP+-Adresse und den Aktivierungscode von oben ein und lass den Bestätigungscode leer.';

  @override
  String get esimKeepWarning =>
      'Lösche die eSIM nicht vom Handy, solange der Tarif aktiv ist. Du kannst sie nur auf demselben Handy neu installieren.';

  @override
  String get esimRoamingWarning =>
      'Um Roaminggebühren deines Anbieters zu vermeiden, schalte Datenroaming für deine Haupt-SIM aus.';

  @override
  String get instructionsTitle => 'Anleitung';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Verbinde dich mit dem WLAN.';

  @override
  String get iosStep2 => 'Öffne Einstellungen → Mobilfunk → eSIM hinzufügen.';

  @override
  String get iosStep3 =>
      'Wähle „QR-Code verwenden“ oder „Details manuell eingeben“.';

  @override
  String get iosStep4 =>
      'Nenne den Anschluss „Waysim“. Behalte deine Hauptnummer für Anrufe und iMessage.';

  @override
  String get iosStep5 =>
      'Schalte nach der Landung den Waysim-Anschluss und Datenroaming ein und wähle ihn für mobile Daten aus.';

  @override
  String get androidStep1 => 'Verbinde dich mit dem WLAN.';

  @override
  String get androidStep2 =>
      'Suche in den Einstellungen den SIM-Manager oder SIM-Karten und wähle eSIM hinzufügen (Menünamen je nach Handy verschieden).';

  @override
  String get androidStep3 =>
      'Wähle „QR-Code scannen“. Falls das nicht geht, tippe unter dem Scanner auf die manuelle Eingabe und füge den vollständigen Aktivierungscode von oben ein.';

  @override
  String get androidStep4 =>
      'Nenne den Anschluss „Waysim“ und behalte deine Haupt-SIM für Anrufe.';

  @override
  String get androidStep5 =>
      'Schalte nach der Landung den Waysim-Anschluss und Datenroaming ein und nutze ihn für mobile Daten.';

  @override
  String get usageTitle => 'Datenverbrauch';

  @override
  String get usageUnlimitedNote =>
      'Unbegrenzter Tarif – der Verbrauch wird vom Anbieter angezeigt';

  @override
  String get topUpPackage => 'Tarif aufladen';

  @override
  String get topUpPlansTitle => 'Daten hinzufügen';

  @override
  String get topUpPlansSubtitle =>
      'Wähle einen Tarif, der zu dieser eSIM hinzugefügt wird';

  @override
  String get topUpPlansEmpty => 'Für diese eSIM gibt es keine Zusatztarife.';

  @override
  String get topUpAddedTitle => 'Tarif hinzugefügt';

  @override
  String get topUpAddedBody =>
      'Die neuen Daten und Tage sind jetzt auf deiner eSIM.';

  @override
  String get loginTitle => 'Anmelden oder registrieren';

  @override
  String get loginBody =>
      'Wir senden einen 6-stelligen Code an deine E-Mail. Kein Passwort nötig.';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get demoAccounts => 'Testkonten';

  @override
  String get demoNewAccount => 'Neues Konto';

  @override
  String get demoExistingAccount => 'Konto mit Verlauf';

  @override
  String demoCodeHint(String code) {
    return 'Testcode: $code (es wird keine E-Mail gesendet)';
  }

  @override
  String get inviteLabel => 'Einladungscode (optional)';

  @override
  String get termsConsent =>
      'Ich bin mindestens 18 Jahre alt und akzeptiere die Nutzungsbedingungen. Wie wir Daten verarbeiten, steht in der Datenschutzerklärung.';

  @override
  String get termsConsentStart =>
      'Ich bin mindestens 18 Jahre alt und akzeptiere die ';

  @override
  String get termsOfUseLink => 'Nutzungsbedingungen';

  @override
  String get termsConsentMiddle => '. Wie wir Daten verarbeiten, steht in der ';

  @override
  String get privacyPolicyLink => 'Datenschutzerklärung';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Gib eine gültige E-Mail-Adresse ein';

  @override
  String get loginErrorTerms =>
      'Bitte akzeptiere die Bedingungen, um fortzufahren';

  @override
  String get codeTitle => 'Code eingeben';

  @override
  String get codeInstructions =>
      'Gib den 6-stelligen Code ein, um fortzufahren.';

  @override
  String get codeLabel => 'Code aus der E-Mail';

  @override
  String resendIn(String time) {
    return 'Erneut senden in $time';
  }

  @override
  String get resendNow => 'Erneut senden';

  @override
  String get changeEmail => 'E-Mail ändern';

  @override
  String get checkSpam => 'Keine E-Mail? Sieh im Spam-Ordner nach.';

  @override
  String get codeErrorWrong => 'Falscher Code. Versuche es erneut.';

  @override
  String get codeErrorExpired =>
      'Dieser Code ist abgelaufen. Fordere einen neuen an.';

  @override
  String get codeErrorTooMany =>
      'Zu viele Versuche. Bitte versuche es später erneut.';

  @override
  String get nameTitle => 'Wie dürfen wir dich nennen?';

  @override
  String get nameBody => 'Optional – damit wir dich begrüßen können.';

  @override
  String get nameHint => 'Dein Name';

  @override
  String get actionSkip => 'Überspringen';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Aufladen';

  @override
  String get orders => 'Bestellungen';

  @override
  String get inviteFriends => 'Freunde einladen';

  @override
  String get myDevices => 'Meine Geräte';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutConfirmTitle => 'Abmelden?';

  @override
  String get signOutConfirmBody =>
      'Möchtest du dich wirklich von deinem Konto abmelden?';

  @override
  String get settingsNotifications => 'Mitteilungen';

  @override
  String get notifEsimTitle => 'Mitteilungen';

  @override
  String get notifEsimBody => 'eSIM-Status, Guthaben und Datenverbrauch';

  @override
  String get notifNewsTitle => 'Neuigkeiten & Angebote';

  @override
  String get notifNewsBody => 'Rabatte und neue Länder';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobiles Internet für Reisen';

  @override
  String get aboutApp => 'Über die App';

  @override
  String get devicesTitle => 'Meine Geräte';

  @override
  String get devicesNote =>
      'Verwalte die Geräte, die in deinem Konto angemeldet sind.';

  @override
  String get deviceRemove => 'Gerät entfernen';

  @override
  String get deviceRemoveTitle => 'Dieses Gerät entfernen?';

  @override
  String deviceRemoveBody(String device) {
    return 'Auf $device von Waysim abmelden? Du kannst dich dort jederzeit wieder anmelden.';
  }

  @override
  String get deviceRemoved => 'Gerät entfernt.';

  @override
  String get deviceThis => 'Dieses Gerät';

  @override
  String deviceLastSeen(String ago) {
    return 'Zuletzt aktiv $ago';
  }

  @override
  String get deleteTitle => 'Konto löschen';

  @override
  String get deleteWarnTitle => 'Das kann nicht rückgängig gemacht werden';

  @override
  String deleteBullet1(String balance) {
    return 'Dein Guthaben ($balance) und deine Boni gehen verloren.';
  }

  @override
  String get deleteBullet2 =>
      'Noch nicht installierte Tarife werden ohne Erstattung storniert.';

  @override
  String get deleteBullet3 =>
      'Bereits installierte eSIMs funktionieren bis zum Ende des Tarifs.';

  @override
  String get deleteBullet4 =>
      'Personenbezogene Daten werden innerhalb von 30 Tagen anonymisiert. Zahlungsdaten werden so lange aufbewahrt, wie das Gesetz es verlangt.';

  @override
  String get deleteRefundNote =>
      'Möchtest du eine ungenutzte Aufladung zurück? Kontaktiere vor dem Löschen den Support.';

  @override
  String get deleteSupportLink => 'Support kontaktieren';

  @override
  String deleteCodeBody(String email) {
    return 'Gib zur Bestätigung den 6-stelligen Code ein, den wir an $email gesendet haben.';
  }

  @override
  String get deleteConfirm => 'Mein Konto löschen';

  @override
  String get deleteDone => 'Konto gelöscht';

  @override
  String get topUpTitle => 'Guthaben aufladen';

  @override
  String get topUpCurrentBalance => 'Aktuelles Guthaben';

  @override
  String get topUpChooseAmount => 'Betrag wählen';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Gib einen Betrag von $min bis $max ein';
  }

  @override
  String get topUpMethod => 'Zahlungsmethode';

  @override
  String get topUpNote =>
      'Dein Guthaben gilt nur für eSIM-Tarife und kann nicht ausgezahlt werden. Eine ungenutzte Aufladung kann gemäß der Erstattungsrichtlinie erstattet werden. Der Zahlungsdienst kann eine Gebühr erheben.';

  @override
  String topUpButton(String amount) {
    return '$amount aufladen';
  }

  @override
  String get contactsTitle => 'Kontakt';

  @override
  String get topUpDoneTitle => 'Guthaben aufgeladen';

  @override
  String topUpDoneBody(String amount) {
    return '$amount wurden deinem Guthaben hinzugefügt.';
  }

  @override
  String get actionDone => 'Fertig';

  @override
  String get topUpExpiredTitle => 'Zahlung abgelaufen';

  @override
  String get topUpExpiredBody =>
      'Diese Zahlung wurde nicht abgeschlossen. Starte die Zahlung neu.';

  @override
  String get actionTryAgain => 'Erneut versuchen';

  @override
  String get ordersTitle => 'Bestellungen';

  @override
  String get ordersTabPurchases => 'Käufe';

  @override
  String get ordersTabTopUps => 'Aufladungen';

  @override
  String get ordersTabActivity => 'Aktivität';

  @override
  String get ordersEmptyPurchases => 'Noch keine Käufe';

  @override
  String get ordersEmptyTopUps => 'Noch keine Aufladungen';

  @override
  String get ordersEmptyActivity => 'Noch keine Guthabenaktivität';

  @override
  String get paymentDetailTitle => 'Zahlungsdetails';

  @override
  String get paymentDetailTransaction => 'Transaktionsdetails';

  @override
  String get orderDetailTitle => 'Bestelldetails';

  @override
  String get activityDetailTitle => 'Aktivitätsdetails';

  @override
  String get detailOrderNumber => 'Bestellnummer';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Tarif';

  @override
  String get detailFailureReason => 'Fehlergrund';

  @override
  String get detailCompletedAt => 'Abgeschlossen am';

  @override
  String get detailEsimId => 'eSIM-ID';

  @override
  String get detailOrderId => 'Bestell-ID';

  @override
  String get detailViewEsim => 'eSIM ansehen';

  @override
  String get detailType => 'Typ';

  @override
  String get detailNote => 'Notiz';

  @override
  String get detailBalanceAfter => 'Guthaben danach';

  @override
  String get detailReference => 'Zugehöriger Eintrag';

  @override
  String get detailEntryId => 'Aktivitäts-ID';

  @override
  String get detailViewReference => 'Zugehörige Details ansehen';

  @override
  String get paymentDetailTopUpAmount => 'Aufladebetrag';

  @override
  String get paymentDetailNumber => 'Zahlungsnummer';

  @override
  String get paymentDetailDate => 'Erstellt';

  @override
  String get paymentDetailCredited => 'Dem Guthaben hinzugefügt';

  @override
  String get paymentDetailCreditedAt => 'Gutgeschrieben';

  @override
  String get paymentDetailId => 'Zahlungs-ID';

  @override
  String get paymentDetailReview =>
      'Diese Zahlung muss manuell geprüft werden, bevor das Guthaben aktualisiert werden kann.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Bestellung $number · $date';
  }

  @override
  String get orderCompleted => 'Abgeschlossen';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Tarifaufladung · $place +$plan';
  }

  @override
  String get referralTitle => 'Freunde einladen';

  @override
  String referralHeroTitle(String reward) {
    return '$reward für jeden Freund';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Jemand registriert sich mit deinem Code – du bekommst $reward auf dein Guthaben.';
  }

  @override
  String get referralYourCode => 'Dein Code';

  @override
  String get referralShare => 'Einladung teilen';

  @override
  String referralShareText(String code) {
    return 'Bald auf Reisen? Entdecke eSIM-Tarife mit Waysim. Nutze bei der Registrierung meinen Einladungscode:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Bald auf Reisen? Entdecke eSIM-Tarife mit Waysim. Registriere dich über meinen Einladungslink:\n$link\n\nEinladungscode: $code';
  }

  @override
  String get referralStatInvited => 'Eingeladen';

  @override
  String get referralStatCredited => 'Gutgeschrieben';

  @override
  String get referralStatPending => 'In Prüfung';

  @override
  String get referralStatRejected => 'Abgelehnt';

  @override
  String get referralRulesTitle => 'Regeln';

  @override
  String get referralRule1 =>
      'Der Bonus gilt nur für eSIM-Tarife und kann nicht ausgezahlt werden.';

  @override
  String get referralRule2 =>
      'Nur neue Waysim-Nutzer zählen – ein Bonus pro Gerät.';

  @override
  String get referralRule3 => 'Höchstens 10 Boni pro Monat.';

  @override
  String get referralRule4 =>
      'Einladungen werden automatisch geprüft. Selbsteinladungen und Fake-Konten werden abgelehnt.';

  @override
  String get referralRule5 =>
      'Die Bonushöhe steht fest, sobald sich dein Freund registriert.';

  @override
  String get referralFullTerms => 'Vollständige Bedingungen';

  @override
  String get referralYourInvites => 'Deine Einladungen';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward gutgeschrieben';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Registriert: $date';
  }

  @override
  String get referralEmpty => 'Noch keine Einladungen';

  @override
  String get supportSheetTitle => 'Wie können wir helfen?';

  @override
  String get supportAiTitle => 'KI-Chat online';

  @override
  String get supportAiBody => 'Sofortige Antworten rund um die Uhr';

  @override
  String get supportMailTitle => 'Schreib uns';

  @override
  String get supportMailBody => 'Ein Mensch antwortet per E-Mail';

  @override
  String supportMailSubject(String id) {
    return 'Waysim – Anfrage, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Beschreibe hier deine Frage.\n\n— Technische Angaben —\nID: $id\nApp: $app\nSystem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Keine Mail-App gefunden. Unsere Adresse ist $email.';
  }

  @override
  String get actionCopyAddress => 'Adresse kopieren';

  @override
  String get chatTitle => 'Waysim-Assistent';

  @override
  String get chatBadge => 'KI-gestützt';

  @override
  String get chatDisclaimer =>
      'KI kann Fehler machen. Sie sieht deine Zahlungen nicht und kann dein Guthaben nicht ändern. Sende keine Passwörter oder Kartendaten.';

  @override
  String get chatGreeting =>
      'Hallo! Ich bin der KI-Assistent von Waysim. Frag mich zur Tarifwahl, eSIM-Installation oder Verbindung im Ausland.';

  @override
  String get chatChipInstall => 'Wie installiere ich eine eSIM?';

  @override
  String get chatChipChoose => 'Welchen Tarif soll ich wählen?';

  @override
  String get chatChipNetwork => 'Meine eSIM verbindet sich nicht';

  @override
  String get chatNotHelped => 'Nicht geholfen?';

  @override
  String get chatContactHuman => 'Support kontaktieren';

  @override
  String get chatInputHint => 'Nachricht eingeben';

  @override
  String get chatHistoryNote => 'Der Chatverlauf wird 30 Tage gespeichert';

  @override
  String get updateRequiredTitle => 'Bitte aktualisiere die App';

  @override
  String get updateRequiredBody =>
      'Diese Version wird nicht mehr unterstützt. Aktualisiere Waysim, um weiter eSIMs zu kaufen und zu nutzen.';

  @override
  String get updateRequiredAction => 'Aktualisieren';

  @override
  String get integrityWarningTitle =>
      'Dieses Gerät kann keine Einladungsboni erhalten';

  @override
  String get integrityWarningBody =>
      'Dein Handy scheint verändert zu sein (Root, Jailbreak oder Emulator). Alles andere funktioniert wie gewohnt.';

  @override
  String get noConnectionTitle => 'Du bist offline';

  @override
  String get noConnectionBody =>
      'Waysim braucht Internet, um Tarife und deine eSIMs zu laden. Prüfe WLAN oder mobile Daten und versuche es erneut.';

  @override
  String get noConnectionWaiting => 'Warten auf Verbindung …';

  @override
  String get noConnectionContinue => 'Offline fortfahren';

  @override
  String get statusSuspended => 'Gesperrt';

  @override
  String get statusCancelled => 'Storniert';

  @override
  String get statusRevoked => 'Widerrufen';

  @override
  String get statusFailed => 'Fehlgeschlagen';

  @override
  String get paymentReview => 'Zahlung wird geprüft';

  @override
  String get paymentPending => 'Ausstehend';

  @override
  String get supportTeam => 'Support-Team';

  @override
  String get supportLiveDisclaimer =>
      'Deine Nachrichten gehen an das Support-Team von Waysim.';

  @override
  String get supportLiveGreeting =>
      'Sende uns deine Frage zu Waysim oder deiner eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Ungültiger Einladungscode. Prüfe ihn und versuche es erneut.';

  @override
  String get paymentFailed => 'Zahlung nicht abgeschlossen';

  @override
  String get paymentFailedBody =>
      'Diese Zahlung wurde nicht abgeschlossen. Kontaktiere den Support, falls etwas abgebucht wurde.';

  @override
  String get activationOnInstall => 'Beginnt mit der Installation der eSIM.';

  @override
  String get notifPromptTitle =>
      'Erlaube Mitteilungen für das beste Waysim-Erlebnis';

  @override
  String get notifPromptBody =>
      'Erhalte Hinweise, etwa wenn dein Datenvolumen knapp wird. Gelegentlich senden wir auch Angebote – du kannst das jederzeit in deinem Profil ändern.';

  @override
  String get notifPromptLater => 'Vielleicht später';

  @override
  String get notifPromptEnable => 'Einschalten';

  @override
  String get compatNoRow => 'Dein Gerät unterstützt keine eSIMs';

  @override
  String get compatNoSheetTitle => 'Prüfe dein Gerät';

  @override
  String get compatNoBody =>
      'Du kannst Waysim auf diesem Gerät möglicherweise nicht nutzen.';

  @override
  String get compatNoOtherLead => 'Wenn du für ein anderes Gerät kaufst, ';

  @override
  String get compatNoOtherBold =>
      'achte darauf, dass es eSIMs unterstützt und keinen SIM- oder Netzlock hat.';

  @override
  String get compatYesRow => 'Dein Gerät unterstützt eSIMs';

  @override
  String get compatYesLead =>
      'Super! Wenn du dein Gerät über einen Mobilfunkanbieter bekommen hast, ';

  @override
  String get compatYesBold =>
      'achte darauf, dass es keinen SIM- oder Netzlock hat.';

  @override
  String get compatLockTitle =>
      'So prüfst du, ob dein Gerät einen SIM- oder Netzlock hat';

  @override
  String get compatLockIos =>
      'Öffne Einstellungen → Allgemein → Info. Bei „Netzbetreibersperre“ sollte „Keine SIM-Einschränkungen“ stehen. Ein Lock kann verhindern, dass eine Reise-eSIM funktioniert.';

  @override
  String get compatLockAndroid =>
      'Öffne die Geräteeinstellungen und suche nach SIM-, Anbieter- oder Netzsperre (z. B. Einstellungen → Verbindungen → SIM-Manager). Wird keine Sperre angezeigt, kann es losgehen!';

  @override
  String get compatLockTip =>
      'Wird eine Sperre oder Einschränkung angezeigt, musst du dich eventuell an deinen Anbieter wenden.';

  @override
  String get compatNoCheckDevices => 'Unterstützte Geräte prüfen';

  @override
  String get installTroubleTitle => 'Installation klappt nicht?';

  @override
  String get installTroubleStep1 =>
      'Nutze ein stabiles WLAN und schalte VPN aus.';

  @override
  String get installTroubleStep2 =>
      'Prüfe zuerst Einstellungen → Mobilfunk. Ist die eSIM schon da, lösche sie nicht. Fehlt sie und kam keine Meldung über einen ungültigen Code, starte das Handy neu und versuche es noch einmal.';

  @override
  String get installTroubleStepResetIos =>
      'Nur wenn WLAN oder mobile Daten selbst nicht funktionieren: Einstellungen → Allgemein → iPhone übertragen/zurücksetzen → Zurücksetzen → Netzwerkeinstellungen. Gespeicherte WLAN-Passwörter werden entfernt. Ein ungültiger eSIM-Code lässt sich so nicht reparieren.';

  @override
  String get installTroubleStepResetAndroid =>
      'Nur wenn WLAN oder mobile Daten selbst nicht funktionieren: Einstellungen → System → Optionen zum Zurücksetzen → WLAN, Mobilfunk & Bluetooth zurücksetzen. Gespeicherte WLAN-Passwörter werden entfernt. Ein ungültiger eSIM-Code lässt sich so nicht reparieren.';

  @override
  String get installTroubleStep4 =>
      'Meldet dein Handy, dass der Code nicht mehr gültig ist, versuche denselben QR- oder manuellen Code nicht erneut. Bitte den Support um Ersatz; lösche keine eSIM, die bereits auf deinem Handy ist.';

  @override
  String get installTroubleStep5 =>
      'Klappt es immer noch nicht? Kontaktiere den Support in der App.';

  @override
  String installStuckTitle(int minutes) {
    return 'Installation läuft seit $minutes Min.';
  }

  @override
  String get installStuckBody =>
      'Schließe die Installation und prüfe Einstellungen → Mobilfunk. Meldet dein Handy, dass der Code nicht mehr gültig ist, bitte den Support um Ersatz. Das Zurücksetzen der Netzwerkeinstellungen erneuert den Code nicht.';

  @override
  String get installStuckRestart => 'Timer neu starten';

  @override
  String get installCancelledByProvider =>
      'Diese eSIM ist als storniert markiert. Das Zurücksetzen der Netzwerkeinstellungen stellt ihren Code nicht wieder her. Der Support hilft dir weiter.';

  @override
  String get installNetworkResetGuide =>
      'Schritte zum Zurücksetzen des Netzwerks';

  @override
  String get installNetworkResetWarning =>
      'Das Zurücksetzen der Netzwerkeinstellungen löscht keine gespeicherten eSIMs. Es entfernt gespeicherte WLAN-Passwörter und setzt Mobilfunk-, VPN- und APN-Einstellungen zurück; deine Verbindung kann kurz unterbrochen werden. Wähle nicht „Alle eSIMs löschen“.';

  @override
  String get installNetworkResetSettingsHint =>
      'Auf dem iPhone öffnen sich die Waysim-Einstellungen. Tippe oben links auf Einstellungen, dann Allgemein → iPhone übertragen/zurücksetzen → Zurücksetzen → Netzwerkeinstellungen.';

  @override
  String get installResetStep1 => 'Öffne die iPhone-App „Einstellungen“';

  @override
  String get installResetStep2 => 'Allgemein';

  @override
  String get installResetStep3 => 'iPhone übertragen/zurücksetzen';

  @override
  String get installResetStep4 => 'Zurücksetzen';

  @override
  String get installResetStep5 => 'Netzwerkeinstellungen';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Ist die eSIM installiert? Falls sie hängt, öffne die App für die nächsten Schritte.';

  @override
  String get installOpenSettings => 'Einstellungen öffnen';

  @override
  String get installOpenSettingsHint =>
      'Öffnet die Einstellungen deines Handys.';

  @override
  String get cardWaitingTitle => 'Deine Zahlung wird bestätigt';

  @override
  String get cardWaitingBody =>
      'Das dauert meist nur ein paar Sekunden. Der Bildschirm aktualisiert sich von selbst.';

  @override
  String get cardProcessingTitle => 'Zahlung wird verarbeitet';

  @override
  String get cardProcessingBody =>
      'Das dauert länger als üblich. Du kannst diesen Bildschirm schließen – wir benachrichtigen dich, sobald die Zahlung durch ist.';

  @override
  String get cardFailedBody =>
      'Die Zahlung ist fehlgeschlagen. Versuche es erneut oder nutze eine andere Karte.';

  @override
  String get cardOnBalanceBody =>
      'Die Bestellung hat nicht geklappt, daher wurde deine Zahlung deinem Guthaben hinzugefügt. Wähle erneut einen Tarif und bezahle mit dem Guthaben.';

  @override
  String get paymentRefunded => 'Erstattet';

  @override
  String get paymentCardRefund => 'Erstattung auf die Karte';

  @override
  String get paymentOrderTitle => 'eSIM-Kauf';

  @override
  String get orderTopUpTitle => 'Guthabenaufladung';

  @override
  String get onboardingLandedTitle => 'Du bist gelandet.\nDas Internet nicht.';

  @override
  String get onboardingLandedBody =>
      'Die Karte lädt nicht, kein Taxi lässt sich rufen, und das Flughafen-WLAN will schon wieder eine Anmeldung.';

  @override
  String get onboardingLandedAction => 'Kenne ich. Was tun?';

  @override
  String get onboardingWhereTitle => 'Wohin geht’s?';

  @override
  String get onboardingWhereBody =>
      'Mehr als 200 Länder und Regionen. Reiseziel und Tarif mit wenigen Klicks wählen.';

  @override
  String get onboardingEsimTitle => 'Ohne Plastik.\nOhne Büroklammer.';

  @override
  String get onboardingEsimBody =>
      'Die eSIM wird direkt in der App in wenigen Minuten installiert. Am einfachsten zu Hause im WLAN.';

  @override
  String get onboardingOnlineTitle => 'Gelandet –\nund schon online';

  @override
  String get onboardingOnlineBody =>
      'Schalte deine Waysim-eSIM ein, und Karten, Chats und Taxis funktionieren sofort.';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingStart => 'Los geht’s';

  @override
  String topUpStorePrice(String price) {
    return 'Du zahlst $price';
  }

  @override
  String get topUpUnavailable =>
      'Aufladen ist vorübergehend nicht möglich. Versuche es später noch einmal.';

  @override
  String get achievements => 'Erfolge';

  @override
  String get friends => 'Freunde';

  @override
  String get myTickets => 'Meine Tickets';

  @override
  String levelLabel(int level) {
    return 'Level $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Münzen',
      one: '$count Münze',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Ihr Jahr endet am $date. Verbleibend: $days. Dann beginnen die Level neu.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'Fehlende eSIMs bis Level $level: $count';
  }

  @override
  String get levelTop => 'Sie haben die ganze Route geschafft';

  @override
  String levelNeed(int count) {
    return 'Zu installierende eSIMs: $count';
  }

  @override
  String get levelsTitle => 'Level';

  @override
  String get ticketsEmpty =>
      'Ein Ticket erscheint, wenn Sie eine eSIM installieren. Tickets werden nie zurückgesetzt.';

  @override
  String get allTickets => 'Alle Tickets';

  @override
  String get statTrips => 'Reisen';

  @override
  String get statData => 'Daten';

  @override
  String get statDays => 'Tage online';

  @override
  String get rulesTitle => 'Was zählt';

  @override
  String ruleLevel(String price) {
    return 'Für Ihr Level zählen eSIMs ab $price, die Sie mit Geld gekauft und installiert haben.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Wenn ein Freund Ihr Geschenk ab $price installiert: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Eingeladener Freund, nach seiner ersten eSIM ab $price: $inviter für Sie, $invitee für ihn. Belohnte Einladungen pro Jahr: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Nach dem letzten Level bringt eine eSIM ab $price für ein neues Land $coins. Jedes Land einmal pro Jahr.';
  }

  @override
  String ruleCoins(String price) {
    return '1 Münze = $price. Münzen gelten nur für eSIMs: Auszahlen oder Weitergeben ist nicht möglich.';
  }

  @override
  String get ruleOrder =>
      'Eine mit Münzen bezahlte Bestellung zählt nicht für Ihr Level und bringt keine neuen Münzen.';

  @override
  String get ruleRefund =>
      'Bei einer Erstattung kommen ausgegebene Münzen zurück, Belohnungen dieser eSIM werden zurückgenommen.';

  @override
  String get ruleReset =>
      'Die Level beginnen einmal im Jahr neu. Münzen und Tickets bleiben.';

  @override
  String get coinHistory => 'Verlauf';

  @override
  String get coinHistoryEmpty => 'Noch keine Münzen';

  @override
  String get coinSpend => 'Für eine eSIM ausgeben';

  @override
  String get coinKindLevel => 'Neues Level';

  @override
  String get coinKindGift => 'Geschenk installiert';

  @override
  String get coinKindReferral => 'Einladung';

  @override
  String get coinKindCountry => 'Neues Land';

  @override
  String get coinKindSpend => 'Mit Münzen bezahlt';

  @override
  String get coinKindReturn => 'Münzen zurückerhalten';

  @override
  String get coinKindClawback => 'Belohnung zurückgenommen';

  @override
  String get coinKindAdjustment => 'Korrektur';

  @override
  String get yourFriendId => 'Ihre ID für Freunde';

  @override
  String get addFriend => 'Freund hinzufügen';

  @override
  String get friendIdHint =>
      'Geben Sie die ID Ihres Freundes ein. Sie steht oben in seinem Profil.';

  @override
  String get friendIdField => 'ID des Freundes';

  @override
  String get actionFind => 'Suchen';

  @override
  String get friendNotFound =>
      'Diese ID gibt es nicht. Bitte prüfen und erneut versuchen.';

  @override
  String get sendRequest => 'Anfrage senden';

  @override
  String get requestSent => 'Anfrage gesendet';

  @override
  String get friendRequestIncoming => 'möchte Sie als Freund hinzufügen';

  @override
  String get alreadyFriends => 'Sie sind bereits befreundet';

  @override
  String get thisIsYou => 'Das ist Ihre eigene ID';

  @override
  String get actionAccept => 'Annehmen';

  @override
  String get actionDecline => 'Ablehnen';

  @override
  String get actionCancelRequest => 'Anfrage zurückziehen';

  @override
  String get friendsEmptyTitle => 'Gemeinsam reisen';

  @override
  String get friendsEmptyBody =>
      'Fügen Sie Freunde per ID hinzu, sehen Sie ihre Level und verschenken Sie eSIMs.';

  @override
  String get friendRemove => 'Aus Freunden entfernen';

  @override
  String get friendBlock => 'Blockieren';

  @override
  String get friendUnblock => 'Freigeben';

  @override
  String friendRemoveBody(String name) {
    return '$name verschwindet aus Ihrer Freundesliste.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name kann Ihnen keine Anfragen oder Geschenke mehr senden.';
  }

  @override
  String get blockedTitle => 'Blockiert';

  @override
  String get blockedEmpty => 'Sie haben niemanden blockiert';

  @override
  String get giveEsim => 'eSIM verschenken';

  @override
  String get myGifts => 'Meine Geschenke';

  @override
  String get giftsSent => 'Gesendet';

  @override
  String get giftsReceived => 'Erhalten';

  @override
  String get giftsEmpty => 'Noch keine Geschenke';

  @override
  String giftTo(String name) {
    return 'für $name';
  }

  @override
  String giftFrom(String name) {
    return 'Geschenk von $name';
  }

  @override
  String get giftStatusPending => 'Wartet';

  @override
  String giftSentYou(String name) {
    return '$name schickt Ihnen ein Geschenk';
  }

  @override
  String get giftOpen => 'Geschenk öffnen';

  @override
  String get giftDaysStart =>
      'Die Tage zählen erst, wenn Sie sich dort verbinden.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins, sobald $name es installiert';
  }

  @override
  String get giftOnTheWay => 'Das Geschenk ist unterwegs';

  @override
  String giftNotified(String name) {
    return '$name wurde gerade benachrichtigt.';
  }

  @override
  String giftSentTo(String name) {
    return 'Geschenk für $name gesendet';
  }

  @override
  String get someFriend => 'einen Freund';

  @override
  String get checkoutForFriend => 'Diese eSIM ist für einen Freund';

  @override
  String get checkoutOneMore => 'Noch eine für einen Freund';

  @override
  String get checkoutChooseFriend => 'Freund wählen';

  @override
  String get checkoutNoFriends =>
      'Fügen Sie zuerst einen Freund hinzu, um etwas zu verschenken.';

  @override
  String giftPaper(int number) {
    return 'Geschenkpapier $number';
  }

  @override
  String get giftMessage => 'Gruß hinzufügen';

  @override
  String checkoutUseCoins(int count) {
    return 'Münzen einlösen: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Deckt $value von $price';
  }

  @override
  String get checkoutYourEsim => 'Ihre eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Geschenk für $name';
  }

  @override
  String get checkoutToPay => 'Zu zahlen';

  @override
  String checkoutPayCoins(int count) {
    return 'Mit Münzen bezahlen: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Das Handy von $name unterstützt eSIM möglicherweise nicht.';
  }

  @override
  String get checkoutLevelStep => '+1 für Ihr Level nach der Installation';

  @override
  String get checkoutTooCheap =>
      'Diese eSIM ist zu günstig, um für Level und Münzen zu zählen';

  @override
  String get errorNotFriends => 'Geschenke können Sie nur an Freunde senden.';

  @override
  String get errorFriendBlocked => 'Diese Person ist blockiert.';

  @override
  String get errorFriendLimit => 'Sie haben das Freundeslimit erreicht.';

  @override
  String get errorGiftUnavailable => 'Dieses Geschenk ist nicht verfügbar.';

  @override
  String get errorInsufficientCoins => 'Nicht genug Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'Sie sind jetzt: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Neues Ticket: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name hat Ihr Geschenk installiert';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Sie haben jetzt $coins.';
  }

  @override
  String get eventSeasonTitle => 'Neues Jahr, neue Route';

  @override
  String eventSeasonBody(int level) {
    return 'Sie haben auf Level $level abgeschlossen. Level und Belohnungen beginnen neu.';
  }

  @override
  String get eventSeasonKeep => 'Münzen und Tickets bleiben.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins für einen Freund';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Ihr Freund erhält $coins. Beide bekommen Münzen, sobald seine erste eSIM ab $price installiert ist.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Belohnte Einladungen pro Jahr: $count';
  }

  @override
  String get scanQr => 'QR-Code scannen';

  @override
  String get scanQrNoCamera =>
      'Kein Zugriff auf die Kamera. Erlauben Sie ihn in den Telefoneinstellungen oder geben Sie die ID ein.';

  @override
  String get friendQrHint =>
      'Ihr Freund kann diesen Code scannen, um Sie hinzuzufügen';

  @override
  String get photoTitle => 'Profilfoto';

  @override
  String get photoVisible => 'Ihre Freunde sehen es.';

  @override
  String get photoChoose => 'Foto auswählen';

  @override
  String get photoRemove => 'Foto entfernen';

  @override
  String get photoFailed =>
      'Das Foto konnte nicht geöffnet werden. Versuchen Sie ein anderes.';
}
