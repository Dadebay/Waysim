// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Start';

  @override
  String get tabMyEsim => 'Moje eSIM';

  @override
  String get tabProfile => 'Profil';

  @override
  String greetingNamed(String name) {
    return 'Cześć, $name!';
  }

  @override
  String get greeting => 'Cześć!';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get searchHint => 'Gdzie potrzebujesz eSIM?';

  @override
  String get supportFabLabel => 'Pomoc';

  @override
  String get homeLocal => 'Lokalne';

  @override
  String get homeRegional => 'Regionalne';

  @override
  String priceFrom(String price) {
    return 'od $price';
  }

  @override
  String get myEsimTitle => 'Moje eSIM';

  @override
  String get myEsimCurrent => 'Bieżące';

  @override
  String get myEsimArchive => 'Archiwum';

  @override
  String get myEsimEmptyTitle => 'Nie masz jeszcze eSIM';

  @override
  String get myEsimEmptyBody =>
      'Kup pakiet na podróż – to zajmie tylko kilka minut.';

  @override
  String get buyEsim => 'Kup eSIM';

  @override
  String get howEsimWorks => 'Jak działa eSIM';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGuestTitle => 'Zaloguj się, aby kupić eSIM';

  @override
  String get profileGuestBody =>
      'Zakupy, saldo i karty eSIM są zapisywane na Twoim koncie.';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get settings => 'Ustawienia';

  @override
  String get more => 'Więcej';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsTheme => 'Motyw';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get actionRetry => 'Ponów';

  @override
  String get offlineBanner => 'Brak połączenia';

  @override
  String get errorNetwork =>
      'Brak połączenia z internetem. Sprawdź sieć i spróbuj ponownie.';

  @override
  String get errorTimeout => 'Upłynął limit czasu żądania. Spróbuj ponownie.';

  @override
  String get errorServer =>
      'Coś poszło nie tak po naszej stronie. Spróbuj ponownie później.';

  @override
  String get errorUnauthorized => 'Sesja wygasła. Zaloguj się ponownie.';

  @override
  String get signedOutOnDevice =>
      'Nastąpiło wylogowanie na tym urządzeniu. Zaloguj się ponownie.';

  @override
  String get errorNotFound => 'Nie znaleźliśmy tego, czego szukasz.';

  @override
  String get errorUnknown => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get actionCopy => 'Kopiuj';

  @override
  String get toastCopied => 'Skopiowano';

  @override
  String get actionContinue => 'Dalej';

  @override
  String get actionCancel => 'Anuluj';

  @override
  String get actionClose => 'Zamknij';

  @override
  String get actionGotIt => 'Rozumiem';

  @override
  String get actionLater => 'Później';

  @override
  String get actionPasteCode => 'Wklej kod';

  @override
  String get settingsGallery => 'Galeria elementów (debug)';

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
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '$count dzień',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Bez limitu';

  @override
  String dailyAllowance(String size) {
    return '$size dziennie';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Bez limitu · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kraju',
      many: '$count krajów',
      few: '$count kraje',
      one: '$count kraj',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Co to jest eSIM?';

  @override
  String get bannerEsimBody =>
      'Cyfrowa karta SIM: gotowa w kilka minut, bez plastiku';

  @override
  String get bannerEsimAction => 'Jak to działa →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Zaproś znajomego – odbierz $reward';
  }

  @override
  String get bannerInviteAction => 'Zaproś →';

  @override
  String get bannerTravelTitle => 'Online w każdej podróży';

  @override
  String get bannerTravelBody => 'Lokalne pakiety w popularnych miejscach';

  @override
  String get bannerTravelAction => 'Zobacz kraje →';

  @override
  String get catalogEmpty => 'Brak kierunków';

  @override
  String get searchRecent => 'Ostatnie wyszukiwania';

  @override
  String get searchClear => 'Wyczyść';

  @override
  String get searchCountries => 'Kraje';

  @override
  String get searchRegions => 'Regiony';

  @override
  String searchNoResults(String query) {
    return 'Brak wyników dla „$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Wpisz nazwę lub kod kraju, np. „Turcja” albo „US”.';

  @override
  String get searchBack => 'Wstecz';

  @override
  String get compatSheetTitle => 'Czy mój telefon obsługuje eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim nie może automatycznie sprawdzić obsługi eSIM w tym iPhonie. Niektóre wersje regionalne używają dwóch fizycznych kart SIM, więc pakiet eSIM może nie działać na tym telefonie.';

  @override
  String get compatSheetAndroid =>
      'Nie udało się potwierdzić obsługi eSIM na tym urządzeniu. Przed zakupem pakietu sprawdź specyfikację producenta.';

  @override
  String get compatUnverifiedRow => 'Obsługa eSIM niepotwierdzona';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro obsługuje eSIM w większości regionów';

  @override
  String get compat12ProSheet =>
      'Modele iPhone 12 Pro A2341, A2406 i A2407 obsługują eSIM. Wersja A2408 sprzedawana w Chinach kontynentalnych, Hongkongu i Makau używa dwóch fizycznych kart SIM. iOS nie przekazuje Waysim tego numeru modelu.';

  @override
  String get compatWarningTitle => 'Twój telefon może nie obsługiwać eSIM';

  @override
  String get compatWarningBody =>
      'Możesz kupić ten pakiet, ale eSIM nie zadziała na telefonie bez obsługi eSIM. Kontynuować?';

  @override
  String get actionContinueAnyway => 'Kontynuuj mimo to';

  @override
  String get packagesUnlimited => 'Bez limitu';

  @override
  String get packagesLimited => 'Z limitem';

  @override
  String get packagesChoose => 'Wybierz pakiet';

  @override
  String get esimActivatingNote =>
      'W niektórych krajach eSIM aktywuje się dopiero po przyjeździe, gdy telefon znajdzie lokalną sieć. Do tego czasu w Ustawieniach może widnieć „Aktywowanie…”. To normalne: nie usuwaj eSIM.';

  @override
  String get packagesEmpty => 'Brak pakietów w tej kategorii';

  @override
  String get packageDetailsLink => 'Szczegóły pakietu';

  @override
  String buyFor(String price) {
    return 'Kup za $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Składając zamówienie, potwierdzasz, że Twoje urządzenie obsługuje eSIM i nie ma blokady operatora.';

  @override
  String get oneTimePurchase =>
      'Zakup jednorazowy – bez subskrypcji i automatycznego odnawiania.';

  @override
  String get detailCoverage => 'Zasięg';

  @override
  String get detailData => 'Dane';

  @override
  String detailDataFull(String size) {
    return '$size z pełną prędkością';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Bez limitu, $size dziennie z pełną prędkością';
  }

  @override
  String get detailValidity => 'Ważność';

  @override
  String get detailValidityNote =>
      'Liczona od pierwszego połączenia eSIM z siecią w miejscu docelowym';

  @override
  String get detailNetwork => 'Sieć';

  @override
  String get detailHotspot => 'Hotspot';

  @override
  String get detailTopUp => 'Doładowanie';

  @override
  String get detailCalls => 'Połączenia i SMS';

  @override
  String get detailInstall => 'Instalacja';

  @override
  String get detailAvailable => 'Dostępne';

  @override
  String get detailUnavailable => 'Niedostępne';

  @override
  String get detailDataOnly => 'Tylko dane';

  @override
  String get detailCallsIncluded => 'W pakiecie';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'W ciągu $count dnia',
      many: 'W ciągu $count dni',
      few: 'W ciągu $count dni',
      one: 'W ciągu $count dnia',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Obsługiwane kraje';

  @override
  String get confirmTitle => 'Potwierdź zakup';

  @override
  String get confirmPrice => 'Cena';

  @override
  String get confirmBalanceNow => 'Obecne saldo';

  @override
  String get confirmBalanceAfter => 'Saldo po zakupie';

  @override
  String get confirmConsent =>
      'Chcę natychmiastowego wydania eSIM i rozumiem, że po instalacji nie mogę anulować zakupu. Zakup jednorazowy – bez subskrypcji i automatycznego odnawiania.';

  @override
  String confirmPay(String price) {
    return 'Zapłać $price';
  }

  @override
  String get insufficientTitle => 'Za mało środków na saldzie';

  @override
  String insufficientBody(String missing) {
    return 'Do zakupu tego pakietu brakuje $missing.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Doładuj $amount';
  }

  @override
  String get orderPreparing => 'Przygotowujemy Twoją eSIM…';

  @override
  String get orderPreparingHint => 'Zwykle trwa to kilka sekund.';

  @override
  String get orderSlow =>
      'Trwa to dłużej niż zwykle. Wyślemy powiadomienie, gdy eSIM będzie gotowa.';

  @override
  String get orderFailedTitle => 'Nie udało się zrealizować zamówienia';

  @override
  String get orderFailedBody =>
      'Jeśli pobrano opłatę, pieniądze wróciły na Twoje saldo.';

  @override
  String orderPriceChanged(String price) {
    return 'Cena zmieniła się na $price. Sprawdź ją i spróbuj ponownie.';
  }

  @override
  String get orderBackToPlans => 'Wróć do pakietów';

  @override
  String get actionGoToMyEsim => 'Przejdź do Moje eSIM';

  @override
  String get esimReadyTitle => 'eSIM jest gotowa!';

  @override
  String get esimReadyBody =>
      'Zainstaluj ją teraz, gdy masz Wi-Fi. Dni pakietu liczą się dopiero od połączenia w miejscu docelowym.';

  @override
  String get esimInstall => 'Zainstaluj eSIM';

  @override
  String get maintenanceBanner =>
      'Zakupy i doładowania są tymczasowo wstrzymane.';

  @override
  String get errorMaintenance =>
      'Zakupy są tymczasowo wstrzymane. Spróbuj ponownie później.';

  @override
  String get errorPackageUnavailable => 'Ten pakiet nie jest już dostępny.';

  @override
  String get errorOrderFailed =>
      'Nie udało się zrealizować zamówienia. Jeśli pobrano opłatę, pieniądze wróciły na Twoje saldo.';

  @override
  String get errorTooManyRequests => 'Zbyt wiele żądań. Poczekaj chwilę.';

  @override
  String get errorOtpDailyLimit =>
      'Osiągnięto dzienny limit kodów logowania dla tego adresu e-mail. Spróbuj ponownie jutro.';

  @override
  String get errorAppCheckFailed =>
      'Nie udało się zweryfikować tej kopii aplikacji. Zaktualizuj Waysim lub spróbuj ponownie później.';

  @override
  String get errorBoundToOtherDevice =>
      'Ta eSIM jest już powiązana z innym urządzeniem.';

  @override
  String get agoJustNow => 'przed chwilą';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min temu',
      many: '$count min temu',
      few: '$count min temu',
      one: '$count min temu',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godz. temu',
      many: '$count godz. temu',
      few: '$count godz. temu',
      one: '$count godz. temu',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia temu',
      many: '$count dni temu',
      few: '$count dni temu',
      one: '$count dzień temu',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'W trakcie realizacji';

  @override
  String get statusNotInstalled => 'Niezainstalowana';

  @override
  String get statusInstalled => 'Zainstalowana';

  @override
  String get statusActive => 'Aktywna';

  @override
  String get statusUsedUp => 'Wykorzystana';

  @override
  String get statusExpired => 'Wygasła';

  @override
  String get statusFailedRefunded => 'Nieudane, zwrócono środki';

  @override
  String get myEsimArchiveEmpty => 'Archiwum jest puste';

  @override
  String esimLeftOf(String left, String total) {
    return 'Pozostało $left z $total';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozostało $count dnia',
      many: 'Pozostało $count dni',
      few: 'Pozostały $count dni',
      one: 'Pozostał $count dzień',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Zainstaluj do $date';
  }

  @override
  String get esimValidityFromFirst => 'Ważność od pierwszego połączenia';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Aktualizacja: $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Aktualizacja: $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kraju',
      many: '$count krajów',
      few: '$count kraje',
      one: '$count kraj',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Zainstaluj';

  @override
  String get howTitle => 'Jak działa eSIM';

  @override
  String get howStep1Title => 'Wybierz pakiet';

  @override
  String get howStep1Body =>
      'Znajdź miejsce docelowe i wybierz potrzebną ilość danych oraz liczbę dni.';

  @override
  String get howStep2Title => 'Zapłać za pakiet';

  @override
  String get howStep2Body =>
      'Zapłać kartą lub z salda – wystarczy jedno dotknięcie.';

  @override
  String get howStep3Title => 'Zainstaluj przed podróżą';

  @override
  String get howStep3Body =>
      'Zeskanuj kod QR lub zainstaluj jednym dotknięciem, póki masz Wi-Fi. Potem nie usuwaj eSIM.';

  @override
  String get howStep4Title => 'Włącz po wylądowaniu';

  @override
  String get howStep4Body =>
      'Wybierz eSIM Waysim do danych komórkowych i włącz dla niej roaming danych.';

  @override
  String get esimDetailTitle => 'Szczegóły eSIM';

  @override
  String get installOneTap => 'Zainstaluj jednym dotknięciem';

  @override
  String installOneTapNote(String date) {
    return 'Dla iPhone’a z iOS 17.4 lub nowszym · Zainstaluj do $date';
  }

  @override
  String get installByQr => 'Zainstaluj kodem QR';

  @override
  String get installQrNote =>
      'Zeskanuj kod QR aparatem telefonu, który zabierasz w podróż: otwórz ten ekran na innym urządzeniu lub wydrukuj kod.';

  @override
  String get installQrRetryNote =>
      'Jeśli instalacja się nie uda, ale nie pojawi się komunikat o nieprawidłowym kodzie, odczekaj 5 minut i spróbuj jeszcze raz. Jeśli kod stracił ważność, poproś pomoc o nowy.';

  @override
  String get installArrivalNote =>
      'eSIM połączy się, gdy dotrzesz na miejsce i telefon znajdzie lokalną sieć.';

  @override
  String get installStuckNote =>
      'Instalator utknął na „Łączenie”? Zamknij go i sprawdź Ustawienia → Sieć komórkowa. Jeśli eSIM tam jest, nie usuwaj jej. Jeśli iPhone informuje, że kod stracił ważność, nie próbuj go ponownie i poproś pomoc o nowy.';

  @override
  String get installAlreadyIssued =>
      'Ta eSIM jest już oznaczona jako zainstalowana lub aktywna. Sprawdź Ustawienia → Sieć komórkowa. Jeśli jej nie ma, kod mógł zostać wykorzystany; poproś pomoc o nowy. Nie usuwaj eSIM, która jest już w telefonie.';

  @override
  String get installLinkFailed =>
      'Nie udało się otworzyć instalatora. Użyj kodu QR lub instalacji ręcznej poniżej.';

  @override
  String get installManual => 'Instalacja ręczna';

  @override
  String get esimSmdp => 'Adres SM-DP+';

  @override
  String get esimActivationCode => 'Kod aktywacyjny';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Pełny kod aktywacyjny';

  @override
  String get esimFullActivationCodeHint =>
      'Na telefonie Samsung/Android wybierz Dodaj eSIM → Skanuj kod QR → Wprowadź kod aktywacyjny ręcznie i wklej pełny kod powyżej, zaczynający się od LPA:1\$. Nazwy menu mogą się różnić.';

  @override
  String get installManualIosHint =>
      'Na iPhonie otwórz Ustawienia → Sieć komórkowa → Dodaj eSIM → Użyj kodu QR → Wprowadź dane ręcznie. Wklej powyższy adres SM-DP+ i kod aktywacyjny, a kod potwierdzenia pozostaw pusty.';

  @override
  String get esimKeepWarning =>
      'Nie usuwaj eSIM z telefonu, gdy pakiet jest aktywny. Możesz ją zainstalować ponownie tylko na tym samym telefonie.';

  @override
  String get esimRoamingWarning =>
      'Aby uniknąć opłat roamingowych swojego operatora, wyłącz roaming danych dla głównej karty SIM.';

  @override
  String get instructionsTitle => 'Instrukcja';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Połącz się z Wi-Fi.';

  @override
  String get iosStep2 => 'Otwórz Ustawienia → Sieć komórkowa → Dodaj eSIM.';

  @override
  String get iosStep3 => 'Wybierz „Użyj kodu QR” lub „Wprowadź dane ręcznie”.';

  @override
  String get iosStep4 =>
      'Nazwij linię „Waysim”. Zostaw główny numer do połączeń i iMessage.';

  @override
  String get iosStep5 =>
      'Po wylądowaniu włącz linię Waysim i Roaming danych oraz wybierz ją do danych komórkowych.';

  @override
  String get androidStep1 => 'Połącz się z Wi-Fi.';

  @override
  String get androidStep2 =>
      'W Ustawieniach znajdź Menedżer kart SIM lub Karty SIM i wybierz Dodaj eSIM (nazwy menu zależą od telefonu).';

  @override
  String get androidStep3 =>
      'Wybierz „Skanuj kod QR”. Jeśli nie możesz go zeskanować, dotknij opcji ręcznego wpisywania pod skanerem i wklej pełny kod aktywacyjny podany powyżej.';

  @override
  String get androidStep4 =>
      'Nazwij linię „Waysim” i zostaw główną kartę SIM do połączeń.';

  @override
  String get androidStep5 =>
      'Po wylądowaniu włącz linię Waysim i Roaming danych i używaj jej do danych komórkowych.';

  @override
  String get usageTitle => 'Zużycie danych';

  @override
  String get usageUnlimitedNote =>
      'Pakiet bez limitu – zużycie pokazuje operator';

  @override
  String get topUpPackage => 'Doładuj pakiet';

  @override
  String get topUpPlansTitle => 'Dodaj dane';

  @override
  String get topUpPlansSubtitle =>
      'Wybierz pakiet, który chcesz dodać do tej eSIM';

  @override
  String get topUpPlansEmpty => 'Brak dodatkowych pakietów dla tej eSIM.';

  @override
  String get topUpAddedTitle => 'Dodano pakiet';

  @override
  String get topUpAddedBody => 'Nowe dane i dni są już na Twojej eSIM.';

  @override
  String get loginTitle => 'Zaloguj się lub zarejestruj';

  @override
  String get loginBody =>
      'Wyślemy 6-cyfrowy kod na Twój e-mail. Hasło nie jest potrzebne.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'imie@example.com';

  @override
  String get demoAccounts => 'Konta testowe';

  @override
  String get demoNewAccount => 'Nowe konto';

  @override
  String get demoExistingAccount => 'Konto z historią';

  @override
  String demoCodeHint(String code) {
    return 'Kod testowy: $code (e-mail nie jest wysyłany)';
  }

  @override
  String get inviteLabel => 'Kod zaproszenia (opcjonalnie)';

  @override
  String get termsConsent =>
      'Mam co najmniej 18 lat i akceptuję Warunki korzystania. Zasady przetwarzania danych opisuje Polityka prywatności.';

  @override
  String get termsConsentStart => 'Mam co najmniej 18 lat i akceptuję ';

  @override
  String get termsOfUseLink => 'Warunki korzystania';

  @override
  String get termsConsentMiddle => '. Zasady przetwarzania danych opisuje ';

  @override
  String get privacyPolicyLink => 'Polityka prywatności';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Wpisz prawidłowy adres e-mail';

  @override
  String get loginErrorTerms => 'Zaakceptuj warunki, aby kontynuować';

  @override
  String get codeTitle => 'Wpisz kod';

  @override
  String get codeInstructions => 'Wpisz 6-cyfrowy kod, aby kontynuować.';

  @override
  String get codeLabel => 'Kod z e-maila';

  @override
  String resendIn(String time) {
    return 'Wyślij ponownie za $time';
  }

  @override
  String get resendNow => 'Wyślij ponownie';

  @override
  String get changeEmail => 'Zmień e-mail';

  @override
  String get checkSpam => 'Brak e-maila? Sprawdź folder Spam.';

  @override
  String get codeErrorWrong => 'Nieprawidłowy kod. Spróbuj ponownie.';

  @override
  String get codeErrorExpired => 'Ten kod wygasł. Poproś o nowy.';

  @override
  String get codeErrorTooMany => 'Zbyt wiele prób. Spróbuj ponownie później.';

  @override
  String get nameTitle => 'Jak mamy się do Ciebie zwracać?';

  @override
  String get nameBody => 'Opcjonalnie – użyjemy tego w powitaniu.';

  @override
  String get nameHint => 'Twoje imię';

  @override
  String get actionSkip => 'Pomiń';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Doładuj';

  @override
  String get orders => 'Zamówienia';

  @override
  String get inviteFriends => 'Zaproś znajomych';

  @override
  String get myDevices => 'Moje urządzenia';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get signOutConfirmTitle => 'Wylogować się?';

  @override
  String get signOutConfirmBody => 'Czy na pewno chcesz wylogować się z konta?';

  @override
  String get settingsNotifications => 'Powiadomienia';

  @override
  String get notifEsimTitle => 'Powiadomienia';

  @override
  String get notifEsimBody => 'Stan eSIM, saldo i zużycie danych';

  @override
  String get notifNewsTitle => 'Nowości i oferty';

  @override
  String get notifNewsBody => 'Zniżki i nowe kraje';

  @override
  String aboutVersion(String version, String build) {
    return 'Wersja $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobilny internet w podróży';

  @override
  String get aboutApp => 'O aplikacji';

  @override
  String get devicesTitle => 'Moje urządzenia';

  @override
  String get devicesNote =>
      'Zarządzaj urządzeniami zalogowanymi na Twoje konto.';

  @override
  String get deviceRemove => 'Usuń urządzenie';

  @override
  String get deviceRemoveTitle => 'Usunąć to urządzenie?';

  @override
  String deviceRemoveBody(String device) {
    return 'Wylogować z Waysim na urządzeniu $device? Możesz się na nim zalogować ponownie.';
  }

  @override
  String get deviceRemoved => 'Urządzenie usunięte.';

  @override
  String get deviceThis => 'To urządzenie';

  @override
  String deviceLastSeen(String ago) {
    return 'Ostatnia aktywność: $ago';
  }

  @override
  String get deleteTitle => 'Usuń konto';

  @override
  String get deleteWarnTitle => 'Tej operacji nie można cofnąć';

  @override
  String deleteBullet1(String balance) {
    return 'Stracisz saldo ($balance) i bonusy.';
  }

  @override
  String get deleteBullet2 =>
      'Niezainstalowane pakiety zostaną anulowane bez zwrotu.';

  @override
  String get deleteBullet3 =>
      'Zainstalowane karty eSIM będą działać do końca pakietu.';

  @override
  String get deleteBullet4 =>
      'Dane osobowe są anonimizowane w ciągu 30 dni. Dane o płatnościach przechowujemy tak długo, jak wymaga tego prawo.';

  @override
  String get deleteRefundNote =>
      'Chcesz zwrotu niewykorzystanego doładowania? Przed usunięciem skontaktuj się z pomocą.';

  @override
  String get deleteSupportLink => 'Skontaktuj się z pomocą';

  @override
  String deleteCodeBody(String email) {
    return 'Aby potwierdzić, wpisz 6-cyfrowy kod wysłany na $email.';
  }

  @override
  String get deleteConfirm => 'Usuń moje konto';

  @override
  String get deleteDone => 'Konto usunięte';

  @override
  String get topUpTitle => 'Doładuj saldo';

  @override
  String get topUpCurrentBalance => 'Obecne saldo';

  @override
  String get topUpChooseAmount => 'Wybierz kwotę';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Wpisz kwotę od $min do $max';
  }

  @override
  String get topUpMethod => 'Metoda płatności';

  @override
  String get topUpNote =>
      'Saldo można wydać tylko na pakiety eSIM i nie można go wypłacić. Niewykorzystane doładowanie może zostać zwrócone zgodnie z polityką zwrotów. Operator płatności może pobrać opłatę.';

  @override
  String topUpButton(String amount) {
    return 'Doładuj $amount';
  }

  @override
  String get contactsTitle => 'Kontakt';

  @override
  String get topUpDoneTitle => 'Saldo doładowane';

  @override
  String topUpDoneBody(String amount) {
    return 'Dodano $amount do Twojego salda.';
  }

  @override
  String get actionDone => 'Gotowe';

  @override
  String get topUpExpiredTitle => 'Płatność wygasła';

  @override
  String get topUpExpiredBody =>
      'Ta płatność nie została ukończona. Zacznij od nowa, aby zapłacić.';

  @override
  String get actionTryAgain => 'Spróbuj ponownie';

  @override
  String get ordersTitle => 'Zamówienia';

  @override
  String get ordersTabPurchases => 'Zakupy';

  @override
  String get ordersTabTopUps => 'Doładowania';

  @override
  String get ordersTabActivity => 'Aktywność';

  @override
  String get ordersEmptyPurchases => 'Brak zakupów';

  @override
  String get ordersEmptyTopUps => 'Brak doładowań';

  @override
  String get ordersEmptyActivity => 'Brak operacji na saldzie';

  @override
  String get paymentDetailTitle => 'Szczegóły płatności';

  @override
  String get paymentDetailTransaction => 'Szczegóły transakcji';

  @override
  String get orderDetailTitle => 'Szczegóły zamówienia';

  @override
  String get activityDetailTitle => 'Szczegóły operacji';

  @override
  String get detailOrderNumber => 'Numer zamówienia';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Pakiet';

  @override
  String get detailFailureReason => 'Przyczyna niepowodzenia';

  @override
  String get detailCompletedAt => 'Zakończono';

  @override
  String get detailEsimId => 'ID eSIM';

  @override
  String get detailOrderId => 'ID zamówienia';

  @override
  String get detailViewEsim => 'Zobacz eSIM';

  @override
  String get detailType => 'Typ';

  @override
  String get detailNote => 'Notatka';

  @override
  String get detailBalanceAfter => 'Saldo po operacji';

  @override
  String get detailReference => 'Powiązany wpis';

  @override
  String get detailEntryId => 'ID operacji';

  @override
  String get detailViewReference => 'Zobacz powiązane szczegóły';

  @override
  String get paymentDetailTopUpAmount => 'Kwota doładowania';

  @override
  String get paymentDetailNumber => 'Numer płatności';

  @override
  String get paymentDetailDate => 'Utworzono';

  @override
  String get paymentDetailCredited => 'Dodano do salda';

  @override
  String get paymentDetailCreditedAt => 'Zaksięgowano';

  @override
  String get paymentDetailId => 'ID płatności';

  @override
  String get paymentDetailReview =>
      'Ta płatność wymaga ręcznej weryfikacji, zanim saldo zostanie zaktualizowane.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Zamówienie $number · $date';
  }

  @override
  String get orderCompleted => 'Zakończono';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Doładowanie pakietu · $place +$plan';
  }

  @override
  String get referralTitle => 'Zaproś znajomych';

  @override
  String referralHeroTitle(String reward) {
    return '$reward za każdego znajomego';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Znajomy rejestruje się z Twoim kodem, a Ty dostajesz $reward na saldo.';
  }

  @override
  String get referralYourCode => 'Twój kod';

  @override
  String get referralShare => 'Udostępnij zaproszenie';

  @override
  String referralShareText(String code) {
    return 'Szykujesz się do podróży? Sprawdź pakiety eSIM w Waysim. Użyj mojego kodu przy rejestracji:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Szykujesz się do podróży? Sprawdź pakiety eSIM w Waysim. Zarejestruj się przez mój link:\n$link\n\nKod zaproszenia: $code';
  }

  @override
  String get referralStatInvited => 'Zaproszeni';

  @override
  String get referralStatCredited => 'Przyznane';

  @override
  String get referralStatPending => 'W weryfikacji';

  @override
  String get referralStatRejected => 'Odrzucone';

  @override
  String get referralRulesTitle => 'Zasady';

  @override
  String get referralRule1 =>
      'Bonus można wydać tylko na pakiety eSIM i nie można go wypłacić.';

  @override
  String get referralRule2 =>
      'Liczą się tylko nowi użytkownicy Waysim – jeden bonus na urządzenie.';

  @override
  String get referralRule3 => 'Maksymalnie 10 bonusów miesięcznie.';

  @override
  String get referralRule4 =>
      'Zaproszenia są sprawdzane automatycznie. Zapraszanie siebie i fałszywe konta są odrzucane.';

  @override
  String get referralRule5 =>
      'Wysokość bonusu jest ustalana w chwili rejestracji znajomego.';

  @override
  String get referralFullTerms => 'Pełny regulamin';

  @override
  String get referralYourInvites => 'Twoje zaproszenia';

  @override
  String referralInviteCredited(String reward) {
    return 'Przyznano +$reward';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Rejestracja: $date';
  }

  @override
  String get referralEmpty => 'Brak zaproszeń';

  @override
  String get supportSheetTitle => 'Jak możemy pomóc?';

  @override
  String get supportAiTitle => 'Czat AI online';

  @override
  String get supportAiBody => 'Natychmiastowe odpowiedzi 24/7';

  @override
  String get supportMailTitle => 'Napisz do nas';

  @override
  String get supportMailBody => 'Odpowie człowiek, e-mailem';

  @override
  String supportMailSubject(String id) {
    return 'Waysim – zgłoszenie, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Opisz tutaj swoje pytanie.\n\n— Dane techniczne —\nID: $id\nAplikacja: $app\nSystem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Nie znaleziono aplikacji pocztowej. Nasz adres to $email.';
  }

  @override
  String get actionCopyAddress => 'Kopiuj adres';

  @override
  String get chatTitle => 'Asystent Waysim';

  @override
  String get chatBadge => 'Oparty na AI';

  @override
  String get chatDisclaimer =>
      'AI może się mylić. Nie widzi Twoich płatności i nie może zmienić salda. Nie wysyłaj haseł ani danych karty.';

  @override
  String get chatGreeting =>
      'Cześć! Jestem asystentem AI Waysim. Zapytaj o wybór pakietu, instalację eSIM lub łączenie się za granicą.';

  @override
  String get chatChipInstall => 'Jak zainstalować eSIM?';

  @override
  String get chatChipChoose => 'Który pakiet wybrać?';

  @override
  String get chatChipNetwork => 'Moja eSIM się nie łączy';

  @override
  String get chatNotHelped => 'Nie pomogło?';

  @override
  String get chatContactHuman => 'Skontaktuj się z pomocą';

  @override
  String get chatInputHint => 'Wpisz wiadomość';

  @override
  String get chatHistoryNote =>
      'Historia czatu jest przechowywana przez 30 dni';

  @override
  String get updateRequiredTitle => 'Zaktualizuj aplikację';

  @override
  String get updateRequiredBody =>
      'Ta wersja nie jest już obsługiwana. Zaktualizuj Waysim, aby dalej kupować eSIM i z nich korzystać.';

  @override
  String get updateRequiredAction => 'Aktualizuj';

  @override
  String get integrityWarningTitle =>
      'To urządzenie nie może zdobywać bonusów za zaproszenia';

  @override
  String get integrityWarningBody =>
      'Twój telefon wygląda na zmodyfikowany (root, jailbreak lub emulator). Wszystko inne działa jak zwykle.';

  @override
  String get noConnectionTitle => 'Jesteś offline';

  @override
  String get noConnectionBody =>
      'Waysim potrzebuje internetu, aby wczytać pakiety i Twoje eSIM. Sprawdź Wi‑Fi lub dane komórkowe i spróbuj ponownie.';

  @override
  String get noConnectionWaiting => 'Oczekiwanie na połączenie…';

  @override
  String get noConnectionContinue => 'Kontynuuj offline';

  @override
  String get statusSuspended => 'Zawieszona';

  @override
  String get statusCancelled => 'Anulowana';

  @override
  String get statusRevoked => 'Unieważniona';

  @override
  String get statusFailed => 'Nieudane';

  @override
  String get paymentReview => 'Płatność w weryfikacji';

  @override
  String get paymentPending => 'Oczekuje';

  @override
  String get supportTeam => 'Zespół pomocy';

  @override
  String get supportLiveDisclaimer =>
      'Twoje wiadomości trafiają do zespołu pomocy Waysim.';

  @override
  String get supportLiveGreeting =>
      'Wyślij nam pytanie o Waysim lub swoją eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Nieprawidłowy kod zaproszenia. Sprawdź go i spróbuj ponownie.';

  @override
  String get paymentFailed => 'Płatność nieukończona';

  @override
  String get paymentFailedBody =>
      'Ta płatność nie została ukończona. Jeśli pobrano opłatę, skontaktuj się z pomocą.';

  @override
  String get activationOnInstall => 'Zaczyna się po zainstalowaniu eSIM.';

  @override
  String get notifPromptTitle =>
      'Włącz powiadomienia, aby w pełni korzystać z Waysim';

  @override
  String get notifPromptBody =>
      'Otrzymuj alerty, np. o kończących się danych. Czasem wyślemy też oferty – ustawienia zmienisz w każdej chwili w profilu.';

  @override
  String get notifPromptLater => 'Może później';

  @override
  String get notifPromptEnable => 'Włącz';

  @override
  String get compatNoRow => 'Twoje urządzenie nie obsługuje eSIM';

  @override
  String get compatNoSheetTitle => 'Sprawdź urządzenie';

  @override
  String get compatNoBody =>
      'Korzystanie z Waysim na tym urządzeniu może być niemożliwe.';

  @override
  String get compatNoOtherLead => 'Jeśli kupujesz na inne urządzenie, ';

  @override
  String get compatNoOtherBold =>
      'upewnij się, że obsługuje eSIM i nie ma blokady operatora ani sieci.';

  @override
  String get compatYesRow => 'Twoje urządzenie obsługuje eSIM';

  @override
  String get compatYesLead => 'Świetnie! Jeśli masz urządzenie od operatora, ';

  @override
  String get compatYesBold =>
      'upewnij się, że nie ma ono blokady operatora ani sieci.';

  @override
  String get compatLockTitle =>
      'Jak sprawdzić, czy urządzenie ma blokadę operatora lub sieci';

  @override
  String get compatLockIos =>
      'Otwórz Ustawienia → Ogólne → To urządzenie. Przy blokadzie operatora powinno być „Brak ograniczeń SIM”. Blokada może uniemożliwić działanie podróżnej eSIM.';

  @override
  String get compatLockAndroid =>
      'Otwórz ustawienia urządzenia i poszukaj blokady SIM, operatora lub sieci (np. Ustawienia → Połączenia → Menedżer kart SIM). Jeśli nie ma blokady ani ograniczeń, wszystko gotowe!';

  @override
  String get compatLockTip =>
      'Jeśli widać blokadę lub ograniczenia, może być konieczny kontakt z operatorem.';

  @override
  String get compatNoCheckDevices => 'Sprawdź obsługiwane urządzenia';

  @override
  String get installTroubleTitle => 'Instalacja nie działa?';

  @override
  String get installTroubleStep1 => 'Użyj stabilnego Wi-Fi i wyłącz VPN.';

  @override
  String get installTroubleStep2 =>
      'Najpierw sprawdź Ustawienia → Sieć komórkowa. Jeśli eSIM już tam jest, nie usuwaj jej. Jeśli jej nie ma i nie pojawił się błąd nieprawidłowego kodu, uruchom telefon ponownie i spróbuj jeszcze raz.';

  @override
  String get installTroubleStepResetIos =>
      'Tylko jeśli nie działa samo Wi-Fi lub dane komórkowe: Ustawienia → Ogólne → Przenieś lub wyzeruj iPhone’a → Wyzeruj → Wyzeruj ustawienia sieci. Usunie to zapisane hasła Wi-Fi. Nie naprawi nieprawidłowego kodu eSIM.';

  @override
  String get installTroubleStepResetAndroid =>
      'Tylko jeśli nie działa samo Wi-Fi lub dane komórkowe: Ustawienia → System → Opcje resetowania → Resetuj Wi-Fi, sieć komórkową i Bluetooth. Usunie to zapisane hasła Wi-Fi. Nie naprawi nieprawidłowego kodu eSIM.';

  @override
  String get installTroubleStep4 =>
      'Jeśli telefon informuje, że kod stracił ważność, nie próbuj ponownie tego samego kodu QR ani ręcznego. Poproś pomoc o nowy; nie usuwaj eSIM, która jest już w telefonie.';

  @override
  String get installTroubleStep5 =>
      'Nadal nie działa? Skontaktuj się z pomocą w aplikacji.';

  @override
  String installStuckTitle(int minutes) {
    return 'Instalacja trwa już $minutes min';
  }

  @override
  String get installStuckBody =>
      'Zamknij instalator i sprawdź Ustawienia → Sieć komórkowa. Jeśli telefon informuje, że kod stracił ważność, poproś pomoc o nowy. Wyzerowanie ustawień sieci nie odnowi kodu.';

  @override
  String get installStuckRestart => 'Uruchom licznik ponownie';

  @override
  String get installCancelledByProvider =>
      'Ta eSIM jest oznaczona jako anulowana. Wyzerowanie ustawień sieci nie przywróci jej kodu. Skontaktuj się z pomocą.';

  @override
  String get installNetworkResetGuide => 'Jak wyzerować sieć';

  @override
  String get installNetworkResetWarning =>
      'Wyzerowanie ustawień sieci nie usuwa zapisanych eSIM. Usuwa hasła Wi-Fi i zeruje ustawienia sieci komórkowej, VPN i APN, więc połączenie może się na chwilę przerwać. Nie wybieraj opcji usunięcia wszystkich eSIM.';

  @override
  String get installNetworkResetSettingsHint =>
      'Na iPhonie otworzą się ustawienia Waysim. Dotknij Ustawienia w lewym górnym rogu, a potem Ogólne → Przenieś lub wyzeruj iPhone’a → Wyzeruj → Wyzeruj ustawienia sieci.';

  @override
  String get installResetStep1 => 'Otwórz aplikację Ustawienia na iPhonie';

  @override
  String get installResetStep2 => 'Ogólne';

  @override
  String get installResetStep3 => 'Przenieś lub wyzeruj iPhone’a';

  @override
  String get installResetStep4 => 'Wyzeruj';

  @override
  String get installResetStep5 => 'Wyzeruj ustawienia sieci';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Czy eSIM jest zainstalowana? Jeśli instalacja utknęła, otwórz aplikację i zobacz, co zrobić.';

  @override
  String get installOpenSettings => 'Otwórz Ustawienia';

  @override
  String get installOpenSettingsHint => 'Otwiera Ustawienia telefonu.';

  @override
  String get cardWaitingTitle => 'Potwierdzamy płatność';

  @override
  String get cardWaitingBody =>
      'Zwykle trwa to kilka sekund. Ekran odświeży się sam.';

  @override
  String get cardProcessingTitle => 'Płatność jest przetwarzana';

  @override
  String get cardProcessingBody =>
      'Trwa to dłużej niż zwykle. Możesz zamknąć ten ekran – wyślemy powiadomienie, gdy płatność przejdzie.';

  @override
  String get cardFailedBody =>
      'Płatność się nie powiodła. Spróbuj ponownie lub użyj innej karty.';

  @override
  String get cardOnBalanceBody =>
      'Nie udało się złożyć zamówienia, więc płatność trafiła na Twoje saldo. Wybierz pakiet ponownie i zapłać z salda.';

  @override
  String get paymentRefunded => 'Zwrócono';

  @override
  String get paymentCardRefund => 'Zwrot na kartę';

  @override
  String get paymentOrderTitle => 'Zakup eSIM';

  @override
  String get orderTopUpTitle => 'Doładowanie salda';

  @override
  String get onboardingLandedTitle => 'Jesteś na miejscu.\nInternetu brak.';

  @override
  String get onboardingLandedBody =>
      'Mapa się nie ładuje, nie da się zamówić taksówki, a Wi-Fi na lotnisku znów wymaga rejestracji.';

  @override
  String get onboardingLandedAction => 'Znam to. Co robić?';

  @override
  String get onboardingWhereTitle => 'Dokąd lecimy?';

  @override
  String get onboardingWhereBody =>
      'Ponad 200 krajów i regionów. Wybierz kierunek i pakiet w kilku dotknięciach.';

  @override
  String get onboardingEsimTitle => 'Bez plastiku.\nBez spinacza.';

  @override
  String get onboardingEsimBody =>
      'eSIM zainstalujesz w aplikacji w kilka minut. Najwygodniej w domu, przez Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'Lądujesz –\ni już masz internet';

  @override
  String get onboardingOnlineBody =>
      'Włącz eSIM Waysim, a mapy, czaty i taksówki zadziałają od razu.';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingStart => 'Zaczynamy';

  @override
  String topUpStorePrice(String price) {
    return 'Płacisz $price';
  }

  @override
  String get topUpUnavailable =>
      'Doładowania są chwilowo niedostępne. Spróbuj później.';

  @override
  String get achievements => 'Osiągnięcia';

  @override
  String get friends => 'Znajomi';

  @override
  String get myTickets => 'Moje bilety';

  @override
  String levelLabel(int level) {
    return 'Poziom $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monety',
      many: '$count monet',
      few: '$count monety',
      one: '$count moneta',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Twój rok kończy się $date. Pozostało: $days. Potem poziomy zaczną się od nowa.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'eSIM brakujące do poziomu $level: $count';
  }

  @override
  String get levelTop => 'Cała trasa za Tobą';

  @override
  String levelNeed(int count) {
    return 'eSIM do zainstalowania: $count';
  }

  @override
  String get levelsTitle => 'Poziomy';

  @override
  String get ticketsEmpty =>
      'Bilet pojawia się po zainstalowaniu eSIM. Bilety się nie zerują.';

  @override
  String get allTickets => 'Wszystkie bilety';

  @override
  String get statTrips => 'Podróże';

  @override
  String get statData => 'Dane';

  @override
  String get statDays => 'Dni online';

  @override
  String get rulesTitle => 'Co się liczy';

  @override
  String ruleLevel(String price) {
    return 'Do poziomu liczą się eSIM od $price, kupione za pieniądze i zainstalowane.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Gdy znajomy zainstaluje prezent od $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Zaproszony znajomy, po pierwszej eSIM od $price: dla Ciebie $inviter, dla niego $invitee. Płatne zaproszenia w roku: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Po ostatnim poziomie eSIM od $price do nowego kraju daje $coins. Każdy kraj raz w roku.';
  }

  @override
  String ruleCoins(String price) {
    return '1 moneta = $price. Monety są tylko na eSIM: nie można ich wypłacić ani przekazać.';
  }

  @override
  String get ruleOrder =>
      'Zamówienie opłacone monetami nie liczy się do poziomu i nie daje nowych monet.';

  @override
  String get ruleRefund =>
      'Przy zwrocie wydane monety wracają, a nagrody za tę eSIM są cofane.';

  @override
  String get ruleReset =>
      'Poziomy zaczynają się od nowa raz w roku. Monety i bilety zostają.';

  @override
  String get coinHistory => 'Historia';

  @override
  String get coinHistoryEmpty => 'Nie masz jeszcze monet';

  @override
  String get coinSpend => 'Wydaj na eSIM';

  @override
  String get coinKindLevel => 'Nowy poziom';

  @override
  String get coinKindGift => 'Prezent zainstalowany';

  @override
  String get coinKindReferral => 'Zaproszenie';

  @override
  String get coinKindCountry => 'Nowy kraj';

  @override
  String get coinKindSpend => 'Płatność monetami';

  @override
  String get coinKindReturn => 'Zwrot monet';

  @override
  String get coinKindClawback => 'Cofnięta nagroda';

  @override
  String get coinKindAdjustment => 'Korekta';

  @override
  String get yourFriendId => 'Twoje ID dla znajomych';

  @override
  String get addFriend => 'Dodaj znajomego';

  @override
  String get friendIdHint => 'Wpisz ID znajomego. Jest u góry jego profilu.';

  @override
  String get friendIdField => 'ID znajomego';

  @override
  String get actionFind => 'Znajdź';

  @override
  String get friendNotFound => 'Nie ma takiego ID. Sprawdź i spróbuj ponownie.';

  @override
  String get sendRequest => 'Wyślij zaproszenie';

  @override
  String get requestSent => 'Zaproszenie wysłane';

  @override
  String get friendRequestIncoming => 'chce dodać Cię do znajomych';

  @override
  String get alreadyFriends => 'Jesteście już znajomymi';

  @override
  String get thisIsYou => 'To Twoje ID';

  @override
  String get actionAccept => 'Przyjmij';

  @override
  String get actionDecline => 'Odrzuć';

  @override
  String get actionCancelRequest => 'Anuluj zaproszenie';

  @override
  String get friendsEmptyTitle => 'Podróżujcie razem';

  @override
  String get friendsEmptyBody =>
      'Dodawaj znajomych po ID, sprawdzaj ich poziomy i podaruj im eSIM.';

  @override
  String get friendRemove => 'Usuń ze znajomych';

  @override
  String get friendBlock => 'Zablokuj';

  @override
  String get friendUnblock => 'Odblokuj';

  @override
  String friendRemoveBody(String name) {
    return '$name zniknie z Twoich znajomych.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name nie będzie mógł wysyłać Ci zaproszeń ani prezentów.';
  }

  @override
  String get blockedTitle => 'Zablokowani';

  @override
  String get blockedEmpty => 'Nikogo nie blokujesz';

  @override
  String get giveEsim => 'Podaruj eSIM';

  @override
  String get myGifts => 'Moje prezenty';

  @override
  String get giftsSent => 'Wysłane';

  @override
  String get giftsReceived => 'Otrzymane';

  @override
  String get giftsEmpty => 'Nie ma jeszcze prezentów';

  @override
  String giftTo(String name) {
    return 'dla: $name';
  }

  @override
  String giftFrom(String name) {
    return 'Prezent od: $name';
  }

  @override
  String get giftStatusPending => 'Czeka';

  @override
  String giftSentYou(String name) {
    return '$name wysyła Ci prezent';
  }

  @override
  String get giftOpen => 'Otwórz prezent';

  @override
  String get giftDaysStart =>
      'Dni zaczną się liczyć, gdy połączysz się na miejscu.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins, gdy $name zainstaluje prezent';
  }

  @override
  String get giftOnTheWay => 'Prezent jest w drodze';

  @override
  String giftNotified(String name) {
    return '$name już dostał powiadomienie.';
  }

  @override
  String giftSentTo(String name) {
    return 'Prezent dla: $name wysłany';
  }

  @override
  String get someFriend => 'znajomy';

  @override
  String get checkoutForFriend => 'Ta eSIM jest dla znajomego';

  @override
  String get checkoutOneMore => 'Jeszcze jedna dla znajomego';

  @override
  String get checkoutChooseFriend => 'Wybierz znajomego';

  @override
  String get checkoutNoFriends =>
      'Najpierw dodaj znajomego, aby wysłać prezent.';

  @override
  String giftPaper(int number) {
    return 'Papier $number';
  }

  @override
  String get giftMessage => 'Dodaj dedykację';

  @override
  String checkoutUseCoins(int count) {
    return 'Użyj monet: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Pokryją $value z $price';
  }

  @override
  String get checkoutYourEsim => 'Twoja eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Prezent dla: $name';
  }

  @override
  String get checkoutToPay => 'Do zapłaty';

  @override
  String checkoutPayCoins(int count) {
    return 'Zapłać monetami: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Telefon znajomego ($name) może nie obsługiwać eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 do poziomu po instalacji';

  @override
  String get checkoutTooCheap =>
      'Ta eSIM jest zbyt tania, by liczyć się do poziomów i monet';

  @override
  String get errorNotFriends => 'Prezenty możesz wysyłać tylko znajomym.';

  @override
  String get errorFriendBlocked => 'Ta osoba jest zablokowana.';

  @override
  String get errorFriendLimit => 'Osiągnięto limit znajomych.';

  @override
  String get errorGiftUnavailable => 'Ten prezent jest niedostępny.';

  @override
  String get errorInsufficientCoins => 'Za mało monet Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'Teraz jesteś: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Nowy bilet: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name: Twój prezent zainstalowany';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Masz teraz $coins.';
  }

  @override
  String get eventSeasonTitle => 'Nowy rok, nowa trasa';

  @override
  String eventSeasonBody(int level) {
    return 'Kończysz na poziomie $level. Poziomy i nagrody zaczynają się od nowa.';
  }

  @override
  String get eventSeasonKeep => 'Monety i bilety zostają.';

  @override
  String referralCoinsHero(String coins) {
    return 'Za znajomego: $coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Znajomy dostanie $coins. Monety otrzymacie obaj po instalacji jego pierwszej eSIM od $price.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Nagradzane zaproszenia w roku: $count';
  }

  @override
  String get scanQr => 'Skanuj kod QR';

  @override
  String get scanQrNoCamera =>
      'Brak dostępu do aparatu. Zezwól na niego w ustawieniach telefonu lub wpisz ID.';

  @override
  String get friendQrHint => 'Znajomy może zeskanować ten kod, aby Cię dodać';

  @override
  String get photoTitle => 'Zdjęcie profilowe';

  @override
  String get photoVisible => 'Widzą je Twoi znajomi.';

  @override
  String get photoChoose => 'Wybierz zdjęcie';

  @override
  String get photoRemove => 'Usuń zdjęcie';

  @override
  String get photoFailed => 'Nie udało się otworzyć zdjęcia. Spróbuj innego.';
}
