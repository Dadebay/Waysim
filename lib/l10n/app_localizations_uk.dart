// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Головна';

  @override
  String get tabMyEsim => 'Мої eSIM';

  @override
  String get tabProfile => 'Профіль';

  @override
  String greetingNamed(String name) {
    return 'Привіт, $name!';
  }

  @override
  String get greeting => 'Привіт!';

  @override
  String get signIn => 'Увійти';

  @override
  String get searchHint => 'Де вам потрібна eSIM?';

  @override
  String get supportFabLabel => 'Підтримка';

  @override
  String get homeLocal => 'Локальні';

  @override
  String get homeRegional => 'Регіональні';

  @override
  String priceFrom(String price) {
    return 'від $price';
  }

  @override
  String get myEsimTitle => 'Мої eSIM';

  @override
  String get myEsimCurrent => 'Поточні';

  @override
  String get myEsimArchive => 'Архів';

  @override
  String get myEsimEmptyTitle => 'Ще немає eSIM';

  @override
  String get myEsimEmptyBody =>
      'Купіть тариф для подорожі — це займе лише кілька хвилин.';

  @override
  String get buyEsim => 'Придбати eSIM';

  @override
  String get howEsimWorks => 'Як працює eSIM';

  @override
  String get profileTitle => 'Профіль';

  @override
  String get profileGuestTitle => 'Увійдіть, щоб купувати eSIM';

  @override
  String get profileGuestBody =>
      'Покупки, баланс і eSIM зберігаються у вашому акаунті.';

  @override
  String get signUp => 'Зареєструватися';

  @override
  String get settings => 'Налаштування';

  @override
  String get more => 'Більше';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeDark => 'Темна';

  @override
  String get actionRetry => 'Повторити';

  @override
  String get offlineBanner => 'Немає з’єднання';

  @override
  String get errorNetwork =>
      'Немає підключення до інтернету. Перевірте мережу й спробуйте ще раз.';

  @override
  String get errorTimeout => 'Час очікування вичерпано. Спробуйте ще раз.';

  @override
  String get errorServer =>
      'Щось пішло не так на нашому боці. Спробуйте пізніше.';

  @override
  String get errorUnauthorized => 'Сеанс завершився. Увійдіть ще раз.';

  @override
  String get signedOutOnDevice =>
      'На цьому пристрої виконано вихід. Увійдіть ще раз.';

  @override
  String get errorNotFound => 'Ми не знайшли те, що ви шукали.';

  @override
  String get errorUnknown => 'Щось пішло не так. Спробуйте ще раз.';

  @override
  String get actionCopy => 'Копіювати';

  @override
  String get toastCopied => 'Скопійовано';

  @override
  String get actionContinue => 'Продовжити';

  @override
  String get actionCancel => 'Скасувати';

  @override
  String get actionClose => 'Закрити';

  @override
  String get actionGotIt => 'Зрозуміло';

  @override
  String get actionLater => 'Пізніше';

  @override
  String get actionPasteCode => 'Вставити код';

  @override
  String get settingsGallery => 'Галерея дизайну (debug)';

  @override
  String unitGb(String value) {
    return '$value ГБ';
  }

  @override
  String unitMb(String value) {
    return '$value МБ';
  }

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Безліміт';

  @override
  String dailyAllowance(String size) {
    return '$size на день';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Безліміт · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count країни',
      many: '$count країн',
      few: '$count країни',
      one: '$count країна',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Що таке eSIM?';

  @override
  String get bannerEsimBody =>
      'Цифрова SIM-картка: готова за кілька хвилин, без пластику';

  @override
  String get bannerEsimAction => 'Як це працює →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Запросіть друга — отримайте $reward';
  }

  @override
  String get bannerInviteAction => 'Запросити →';

  @override
  String get bannerTravelTitle => 'Онлайн у кожній подорожі';

  @override
  String get bannerTravelBody => 'Місцеві тарифи для популярних напрямків';

  @override
  String get bannerTravelAction => 'Переглянути країни →';

  @override
  String get catalogEmpty => 'Напрямків ще немає';

  @override
  String get searchRecent => 'Нещодавні пошуки';

  @override
  String get searchClear => 'Очистити';

  @override
  String get searchCountries => 'Країни';

  @override
  String get searchRegions => 'Регіони';

  @override
  String searchNoResults(String query) {
    return 'За запитом «$query» нічого не знайдено';
  }

  @override
  String get searchNoResultsHint =>
      'Спробуйте назву або код країни, наприклад «Туреччина» чи «US».';

  @override
  String get searchBack => 'Назад';

  @override
  String get compatSheetTitle => 'Чи підтримує мій телефон eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim не може автоматично перевірити підтримку eSIM на цьому iPhone. Деякі регіональні версії використовують дві фізичні SIM-картки, тому тариф eSIM може не працювати на цьому телефоні.';

  @override
  String get compatSheetAndroid =>
      'Waysim не вдалося перевірити підтримку eSIM на цьому пристрої. Перед покупкою тарифу перегляньте характеристики від виробника.';

  @override
  String get compatUnverifiedRow => 'Підтримку eSIM не підтверджено';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro підтримує eSIM у більшості регіонів';

  @override
  String get compat12ProSheet =>
      'Моделі iPhone 12 Pro A2341, A2406 і A2407 підтримують eSIM. Версія A2408, яку продають у материковому Китаї, Гонконзі й Макао, використовує дві фізичні SIM-картки. iOS не повідомляє Waysim цей номер моделі.';

  @override
  String get compatWarningTitle => 'Ваш телефон може не підтримувати eSIM';

  @override
  String get compatWarningBody =>
      'Ви можете купити цей тариф, але eSIM не працюватиме на телефоні без підтримки eSIM. Продовжити?';

  @override
  String get actionContinueAnyway => 'Усе одно продовжити';

  @override
  String get packagesUnlimited => 'Безлімітні';

  @override
  String get packagesLimited => 'Лімітовані';

  @override
  String get packagesChoose => 'Виберіть тариф';

  @override
  String get esimActivatingNote =>
      'У деяких країнах eSIM активується лише після прибуття, коли телефон знайде місцеву мережу. До того в Параметрах може бути напис «Активація…». Це нормально: не видаляйте eSIM.';

  @override
  String get packagesEmpty => 'У цій категорії немає тарифів';

  @override
  String get packageDetailsLink => 'Деталі тарифу';

  @override
  String buyFor(String price) {
    return 'Купити за $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Оформлюючи замовлення, ви підтверджуєте, що пристрій підтримує eSIM і не заблокований оператором.';

  @override
  String get oneTimePurchase =>
      'Разова покупка — без підписки й автоматичного поновлення.';

  @override
  String get detailCoverage => 'Покриття';

  @override
  String get detailData => 'Дані';

  @override
  String detailDataFull(String size) {
    return '$size на повній швидкості';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Безліміт, $size на день на повній швидкості';
  }

  @override
  String get detailValidity => 'Термін дії';

  @override
  String get detailValidityNote =>
      'Починається з першого підключення eSIM до мережі в місці призначення';

  @override
  String get detailNetwork => 'Мережа';

  @override
  String get detailHotspot => 'Точка доступу';

  @override
  String get detailTopUp => 'Поповнення';

  @override
  String get detailCalls => 'Дзвінки та SMS';

  @override
  String get detailInstall => 'Встановлення';

  @override
  String get detailAvailable => 'Доступно';

  @override
  String get detailUnavailable => 'Недоступно';

  @override
  String get detailDataOnly => 'Лише дані';

  @override
  String get detailCallsIncluded => 'Включено';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Протягом $count дня',
      many: 'Протягом $count днів',
      few: 'Протягом $count днів',
      one: 'Протягом $count дня',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Країни покриття';

  @override
  String get confirmTitle => 'Підтвердження покупки';

  @override
  String get confirmPrice => 'Ціна';

  @override
  String get confirmBalanceNow => 'Баланс зараз';

  @override
  String get confirmBalanceAfter => 'Баланс після покупки';

  @override
  String get confirmConsent =>
      'Я хочу отримати eSIM одразу й розумію, що після встановлення скасувати покупку не можна. Разова покупка — без підписки й автоматичного поновлення.';

  @override
  String confirmPay(String price) {
    return 'Сплатити $price';
  }

  @override
  String get insufficientTitle => 'Недостатньо коштів на балансі';

  @override
  String insufficientBody(String missing) {
    return 'Щоб купити цей тариф, потрібно ще $missing.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Поповнити на $amount';
  }

  @override
  String get orderPreparing => 'Готуємо вашу eSIM…';

  @override
  String get orderPreparingHint => 'Зазвичай це займає кілька секунд.';

  @override
  String get orderSlow =>
      'Це триває довше, ніж зазвичай. Ми надішлемо сповіщення, коли eSIM буде готова.';

  @override
  String get orderFailedTitle => 'Не вдалося виконати замовлення';

  @override
  String get orderFailedBody =>
      'Якщо кошти було списано, їх повернуто на ваш баланс.';

  @override
  String orderPriceChanged(String price) {
    return 'Ціна змінилася: тепер $price. Перевірте її та спробуйте ще раз.';
  }

  @override
  String get orderBackToPlans => 'Назад до тарифів';

  @override
  String get actionGoToMyEsim => 'Перейти до Мої eSIM';

  @override
  String get esimReadyTitle => 'eSIM готова!';

  @override
  String get esimReadyBody =>
      'Встановіть її зараз, поки є Wi-Fi. Дні тарифу почнуть рахуватися лише після підключення в місці призначення.';

  @override
  String get esimInstall => 'Встановити eSIM';

  @override
  String get maintenanceBanner => 'Покупки й поповнення тимчасово призупинено.';

  @override
  String get errorMaintenance =>
      'Покупки тимчасово призупинено. Спробуйте пізніше.';

  @override
  String get errorPackageUnavailable => 'Цей тариф більше недоступний.';

  @override
  String get errorOrderFailed =>
      'Замовлення не вдалося виконати. Якщо кошти було списано, їх повернуто на ваш баланс.';

  @override
  String get errorTooManyRequests => 'Забагато запитів. Зачекайте хвилинку.';

  @override
  String get errorOtpDailyLimit =>
      'Досягнуто денного ліміту кодів входу для цієї пошти. Спробуйте завтра.';

  @override
  String get errorAppCheckFailed =>
      'Не вдалося перевірити цю копію застосунку. Оновіть Waysim або спробуйте пізніше.';

  @override
  String get errorBoundToOtherDevice =>
      'Ця eSIM уже прив’язана до іншого пристрою.';

  @override
  String get agoJustNow => 'щойно';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв тому',
      many: '$count хв тому',
      few: '$count хв тому',
      one: '$count хв тому',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count год тому',
      many: '$count год тому',
      few: '$count год тому',
      one: '$count год тому',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня тому',
      many: '$count днів тому',
      few: '$count дні тому',
      one: '$count день тому',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Баланс';

  @override
  String get statusProvisioning => 'Обробляється';

  @override
  String get statusNotInstalled => 'Не встановлено';

  @override
  String get statusInstalled => 'Встановлено';

  @override
  String get statusActive => 'Активна';

  @override
  String get statusUsedUp => 'Використано';

  @override
  String get statusExpired => 'Термін дії минув';

  @override
  String get statusFailedRefunded => 'Не вдалося, кошти повернуто';

  @override
  String get myEsimArchiveEmpty => 'В архіві порожньо';

  @override
  String esimLeftOf(String left, String total) {
    return 'Залишилося $left з $total';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count дня',
      many: 'Залишилося $count днів',
      few: 'Залишилося $count дні',
      one: 'Залишився $count день',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Встановіть до $date';
  }

  @override
  String get esimValidityFromFirst =>
      'Термін дії починається з першого підключення';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Оновлено $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Оновлено $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count країни',
      many: '$count країн',
      few: '$count країни',
      one: '$count країна',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Встановити';

  @override
  String get howTitle => 'Як працює eSIM';

  @override
  String get howStep1Title => 'Виберіть тариф';

  @override
  String get howStep1Body =>
      'Знайдіть напрямок і виберіть потрібний обсяг даних та кількість днів.';

  @override
  String get howStep2Title => 'Оплатіть тариф';

  @override
  String get howStep2Body => 'Платіть карткою або з балансу — одним дотиком.';

  @override
  String get howStep3Title => 'Встановіть перед поїздкою';

  @override
  String get howStep3Body =>
      'Відскануйте QR-код або встановіть одним дотиком, поки є Wi-Fi. Після цього не видаляйте eSIM.';

  @override
  String get howStep4Title => 'Увімкніть після приземлення';

  @override
  String get howStep4Body =>
      'Виберіть eSIM Waysim для мобільних даних і ввімкніть для неї роумінг даних.';

  @override
  String get esimDetailTitle => 'Деталі eSIM';

  @override
  String get installOneTap => 'Встановити одним дотиком';

  @override
  String installOneTapNote(String date) {
    return 'Для iPhone з iOS 17.4 або новішою · Встановіть до $date';
  }

  @override
  String get installByQr => 'Встановити за QR-кодом';

  @override
  String get installQrNote =>
      'Відскануйте QR-код камерою телефона, який візьмете в подорож: відкрийте цей екран на іншому пристрої або роздрукуйте код.';

  @override
  String get installQrRetryNote =>
      'Якщо встановлення не вдалося без повідомлення про недійсний код, зачекайте 5 хвилин і спробуйте ще раз. Якщо код більше не дійсний, попросіть новий у підтримки.';

  @override
  String get installArrivalNote =>
      'eSIM підключиться, коли ви прибудете на місце й телефон знайде місцеву мережу.';

  @override
  String get installStuckNote =>
      'Встановлення зависло на «Підключення»? Закрийте його й перевірте Параметри → Стільниковий зв’язок. Якщо eSIM там є, не видаляйте її. Якщо iPhone повідомляє, що код більше не дійсний, не пробуйте його знову й попросіть новий у підтримки.';

  @override
  String get installAlreadyIssued =>
      'Цю eSIM уже позначено як встановлену або активну. Перевірте Параметри → Стільниковий зв’язок. Якщо її немає, код міг бути використаний; попросіть новий у підтримки. Не видаляйте eSIM, яка вже є на телефоні.';

  @override
  String get installLinkFailed =>
      'Не вдалося відкрити встановлення. Скористайтеся QR-кодом або ручним встановленням нижче.';

  @override
  String get installManual => 'Ручне встановлення';

  @override
  String get esimSmdp => 'Адреса SM-DP+';

  @override
  String get esimActivationCode => 'Код активації';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Повний код активації';

  @override
  String get esimFullActivationCodeHint =>
      'На Samsung/Android виберіть Додати eSIM → Сканувати QR-код → Ввести код активації вручну, а потім вставте повний код вище, що починається з LPA:1\$. Назви меню можуть відрізнятися.';

  @override
  String get installManualIosHint =>
      'На iPhone відкрийте Параметри → Стільниковий зв’язок → Додати eSIM → Використати QR-код → Ввести вручну. Вставте адресу SM-DP+ і код активації, наведені вище, а код підтвердження залиште порожнім.';

  @override
  String get esimKeepWarning =>
      'Не видаляйте eSIM з телефона, поки тариф активний. Повторно встановити її можна лише на цей самий телефон.';

  @override
  String get esimRoamingWarning =>
      'Щоб уникнути плати за роумінг від свого оператора, вимкніть роумінг даних для основної SIM.';

  @override
  String get instructionsTitle => 'Інструкції';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Підключіться до Wi-Fi.';

  @override
  String get iosStep2 =>
      'Відкрийте Параметри → Стільниковий зв’язок → Додати eSIM.';

  @override
  String get iosStep3 => 'Виберіть «Використати QR-код» або «Ввести вручну».';

  @override
  String get iosStep4 =>
      'Назвіть лінію «Waysim». Залиште основний номер для дзвінків та iMessage.';

  @override
  String get iosStep5 =>
      'Після приземлення ввімкніть лінію Waysim і Роумінг даних та виберіть її для стільникових даних.';

  @override
  String get androidStep1 => 'Підключіться до Wi-Fi.';

  @override
  String get androidStep2 =>
      'У налаштуваннях знайдіть Диспетчер SIM або SIM-картки й виберіть Додати eSIM (назви меню залежать від телефона).';

  @override
  String get androidStep3 =>
      'Виберіть «Сканувати QR-код». Якщо не вдається, торкніться ручного введення під сканером і вставте повний код активації, наведений вище.';

  @override
  String get androidStep4 =>
      'Назвіть лінію «Waysim» і залиште основну SIM для дзвінків.';

  @override
  String get androidStep5 =>
      'Після приземлення ввімкніть лінію Waysim і Роумінг даних та використовуйте її для мобільних даних.';

  @override
  String get usageTitle => 'Використання даних';

  @override
  String get usageUnlimitedNote =>
      'Безлімітний тариф — використання показує оператор';

  @override
  String get topUpPackage => 'Поповнити тариф';

  @override
  String get topUpPlansTitle => 'Додати дані';

  @override
  String get topUpPlansSubtitle =>
      'Виберіть тариф, який потрібно додати до цієї eSIM';

  @override
  String get topUpPlansEmpty => 'Для цієї eSIM немає додаткових тарифів.';

  @override
  String get topUpAddedTitle => 'Тариф додано';

  @override
  String get topUpAddedBody => 'Нові дані й дні вже на вашій eSIM.';

  @override
  String get loginTitle => 'Вхід або реєстрація';

  @override
  String get loginBody =>
      'Ми надішлемо 6-значний код на вашу пошту. Пароль не потрібен.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get demoAccounts => 'Тестові акаунти';

  @override
  String get demoNewAccount => 'Новий акаунт';

  @override
  String get demoExistingAccount => 'Акаунт з історією';

  @override
  String demoCodeHint(String code) {
    return 'Тестовий код: $code (лист не надсилається)';
  }

  @override
  String get inviteLabel => 'Код запрошення (необов’язково)';

  @override
  String get termsConsent =>
      'Мені вже є 18 років, і я приймаю Умови використання. Як ми обробляємо дані, описує Політика конфіденційності.';

  @override
  String get termsConsentStart => 'Мені вже є 18 років, і я приймаю ';

  @override
  String get termsOfUseLink => 'Умови використання';

  @override
  String get termsConsentMiddle => '. Як ми обробляємо дані, описує ';

  @override
  String get privacyPolicyLink => 'Політика конфіденційності';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Введіть правильну адресу e-mail';

  @override
  String get loginErrorTerms => 'Щоб продовжити, прийміть умови';

  @override
  String get codeTitle => 'Введіть код';

  @override
  String get codeInstructions => 'Щоб продовжити, введіть 6-значний код.';

  @override
  String get codeLabel => 'Код із листа';

  @override
  String resendIn(String time) {
    return 'Надіслати знову через $time';
  }

  @override
  String get resendNow => 'Надіслати знову';

  @override
  String get changeEmail => 'Змінити e-mail';

  @override
  String get checkSpam => 'Немає листа? Перевірте папку «Спам».';

  @override
  String get codeErrorWrong => 'Неправильний код. Спробуйте ще раз.';

  @override
  String get codeErrorExpired => 'Термін дії коду минув. Запросіть новий.';

  @override
  String get codeErrorTooMany => 'Забагато спроб. Спробуйте пізніше.';

  @override
  String get nameTitle => 'Як до вас звертатися?';

  @override
  String get nameBody => 'Необов’язково — використаємо у вітанні.';

  @override
  String get nameHint => 'Ваше ім’я';

  @override
  String get actionSkip => 'Пропустити';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Поповнити';

  @override
  String get orders => 'Замовлення';

  @override
  String get inviteFriends => 'Запросити друзів';

  @override
  String get myDevices => 'Мої пристрої';

  @override
  String get deleteAccount => 'Видалити акаунт';

  @override
  String get signOut => 'Вийти';

  @override
  String get signOutConfirmTitle => 'Вийти?';

  @override
  String get signOutConfirmBody => 'Справді вийти з акаунта?';

  @override
  String get settingsNotifications => 'Сповіщення';

  @override
  String get notifEsimTitle => 'Сповіщення';

  @override
  String get notifEsimBody => 'Стан eSIM, баланс і використання даних';

  @override
  String get notifNewsTitle => 'Новини та пропозиції';

  @override
  String get notifNewsBody => 'Знижки й нові країни';

  @override
  String aboutVersion(String version, String build) {
    return 'Версія $version ($build)';
  }

  @override
  String get aboutTagline => 'Мобільний інтернет для подорожей';

  @override
  String get aboutApp => 'Про застосунок';

  @override
  String get devicesTitle => 'Мої пристрої';

  @override
  String get devicesNote =>
      'Керуйте пристроями, на яких виконано вхід у ваш акаунт.';

  @override
  String get deviceRemove => 'Видалити пристрій';

  @override
  String get deviceRemoveTitle => 'Видалити цей пристрій?';

  @override
  String deviceRemoveBody(String device) {
    return 'Вийти з Waysim на пристрої $device? Ви зможете знову ввійти на ньому.';
  }

  @override
  String get deviceRemoved => 'Пристрій видалено.';

  @override
  String get deviceThis => 'Цей пристрій';

  @override
  String deviceLastSeen(String ago) {
    return 'Остання активність: $ago';
  }

  @override
  String get deleteTitle => 'Видалити акаунт';

  @override
  String get deleteWarnTitle => 'Цю дію не можна скасувати';

  @override
  String deleteBullet1(String balance) {
    return 'Ваш баланс ($balance) і бонуси буде втрачено.';
  }

  @override
  String get deleteBullet2 =>
      'Ще не встановлені тарифи буде скасовано без повернення коштів.';

  @override
  String get deleteBullet3 =>
      'Уже встановлені eSIM працюватимуть до завершення тарифу.';

  @override
  String get deleteBullet4 =>
      'Персональні дані знеособлюються протягом 30 днів. Записи про платежі зберігаються стільки, скільки вимагає закон.';

  @override
  String get deleteRefundNote =>
      'Хочете повернути невикористане поповнення? Зверніться до підтримки перед видаленням.';

  @override
  String get deleteSupportLink => 'Звернутися до підтримки';

  @override
  String deleteCodeBody(String email) {
    return 'Для підтвердження введіть 6-значний код, надісланий на $email.';
  }

  @override
  String get deleteConfirm => 'Видалити мій акаунт';

  @override
  String get deleteDone => 'Акаунт видалено';

  @override
  String get topUpTitle => 'Поповнити баланс';

  @override
  String get topUpCurrentBalance => 'Поточний баланс';

  @override
  String get topUpChooseAmount => 'Виберіть суму';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Введіть суму від $min до $max';
  }

  @override
  String get topUpMethod => 'Спосіб оплати';

  @override
  String get topUpNote =>
      'Баланс можна витратити лише на тарифи eSIM, вивести його не можна. Невикористане поповнення можна повернути згідно з Політикою повернення. Платіжний сервіс може стягувати комісію.';

  @override
  String topUpButton(String amount) {
    return 'Поповнити на $amount';
  }

  @override
  String get contactsTitle => 'Зв’язатися з нами';

  @override
  String get topUpDoneTitle => 'Баланс поповнено';

  @override
  String topUpDoneBody(String amount) {
    return 'На ваш баланс додано $amount.';
  }

  @override
  String get actionDone => 'Готово';

  @override
  String get topUpExpiredTitle => 'Час на оплату минув';

  @override
  String get topUpExpiredBody =>
      'Цей платіж не було завершено. Почніть оплату знову.';

  @override
  String get actionTryAgain => 'Спробувати ще раз';

  @override
  String get ordersTitle => 'Замовлення';

  @override
  String get ordersTabPurchases => 'Покупки';

  @override
  String get ordersTabTopUps => 'Поповнення';

  @override
  String get ordersTabActivity => 'Операції';

  @override
  String get ordersEmptyPurchases => 'Покупок ще немає';

  @override
  String get ordersEmptyTopUps => 'Поповнень ще немає';

  @override
  String get ordersEmptyActivity => 'Операцій з балансом ще немає';

  @override
  String get paymentDetailTitle => 'Деталі платежу';

  @override
  String get paymentDetailTransaction => 'Деталі транзакції';

  @override
  String get orderDetailTitle => 'Деталі замовлення';

  @override
  String get activityDetailTitle => 'Деталі операції';

  @override
  String get detailOrderNumber => 'Номер замовлення';

  @override
  String get detailStatus => 'Статус';

  @override
  String get detailPackage => 'Тариф';

  @override
  String get detailFailureReason => 'Причина помилки';

  @override
  String get detailCompletedAt => 'Завершено';

  @override
  String get detailEsimId => 'ID eSIM';

  @override
  String get detailOrderId => 'ID замовлення';

  @override
  String get detailViewEsim => 'Переглянути eSIM';

  @override
  String get detailType => 'Тип';

  @override
  String get detailNote => 'Примітка';

  @override
  String get detailBalanceAfter => 'Баланс після операції';

  @override
  String get detailReference => 'Пов’язаний запис';

  @override
  String get detailEntryId => 'ID операції';

  @override
  String get detailViewReference => 'Переглянути пов’язані деталі';

  @override
  String get paymentDetailTopUpAmount => 'Сума поповнення';

  @override
  String get paymentDetailNumber => 'Номер платежу';

  @override
  String get paymentDetailDate => 'Створено';

  @override
  String get paymentDetailCredited => 'Додано на баланс';

  @override
  String get paymentDetailCreditedAt => 'Зараховано';

  @override
  String get paymentDetailId => 'ID платежу';

  @override
  String get paymentDetailReview =>
      'Цей платіж потрібно перевірити вручну, перш ніж баланс буде оновлено.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Замовлення $number · $date';
  }

  @override
  String get orderCompleted => 'Виконано';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Поповнення тарифу · $place +$plan';
  }

  @override
  String get referralTitle => 'Запросити друзів';

  @override
  String referralHeroTitle(String reward) {
    return '$reward за кожного друга';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Друг реєструється з вашим кодом — ви отримуєте $reward на баланс.';
  }

  @override
  String get referralYourCode => 'Ваш код';

  @override
  String get referralShare => 'Поділитися запрошенням';

  @override
  String referralShareText(String code) {
    return 'Скоро в подорож? Перегляньте тарифи eSIM у Waysim. Використайте мій код запрошення під час реєстрації:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Скоро в подорож? Перегляньте тарифи eSIM у Waysim. Зареєструйтеся за моїм посиланням:\n$link\n\nКод запрошення: $code';
  }

  @override
  String get referralStatInvited => 'Запрошено';

  @override
  String get referralStatCredited => 'Зараховано';

  @override
  String get referralStatPending => 'На перевірці';

  @override
  String get referralStatRejected => 'Відхилено';

  @override
  String get referralRulesTitle => 'Правила';

  @override
  String get referralRule1 =>
      'Бонус можна витратити лише на тарифи eSIM, вивести його не можна.';

  @override
  String get referralRule2 =>
      'Враховуються лише нові користувачі Waysim — один бонус на пристрій.';

  @override
  String get referralRule3 => 'Не більше 10 бонусів на місяць.';

  @override
  String get referralRule4 =>
      'Запрошення перевіряються автоматично. Запрошення самого себе та фальшиві акаунти відхиляються.';

  @override
  String get referralRule5 => 'Сума бонусу фіксується, коли друг реєструється.';

  @override
  String get referralFullTerms => 'Повні умови';

  @override
  String get referralYourInvites => 'Ваші запрошення';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward зараховано';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Реєстрація: $date';
  }

  @override
  String get referralEmpty => 'Запрошень ще немає';

  @override
  String get supportSheetTitle => 'Чим можемо допомогти?';

  @override
  String get supportAiTitle => 'Онлайн-чат зі ШІ';

  @override
  String get supportAiBody => 'Миттєві відповіді 24/7';

  @override
  String get supportMailTitle => 'Напишіть нам';

  @override
  String get supportMailBody => 'Вам відповість людина електронною поштою';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — звернення, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Опишіть своє запитання тут.\n\n— Технічні дані —\nID: $id\nЗастосунок: $app\nСистема: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Поштовий застосунок не знайдено. Наша адреса: $email.';
  }

  @override
  String get actionCopyAddress => 'Копіювати адресу';

  @override
  String get chatTitle => 'Помічник Waysim';

  @override
  String get chatBadge => 'На основі ШІ';

  @override
  String get chatDisclaimer =>
      'ШІ може помилятися. Він не бачить ваших платежів і не може змінити баланс. Не надсилайте паролі чи дані картки.';

  @override
  String get chatGreeting =>
      'Привіт! Я ШІ-помічник Waysim. Запитуйте про вибір тарифу, встановлення eSIM або підключення за кордоном.';

  @override
  String get chatChipInstall => 'Як встановити eSIM?';

  @override
  String get chatChipChoose => 'Який тариф вибрати?';

  @override
  String get chatChipNetwork => 'Моя eSIM не підключається';

  @override
  String get chatNotHelped => 'Не допомогло?';

  @override
  String get chatContactHuman => 'Звернутися до підтримки';

  @override
  String get chatInputHint => 'Введіть повідомлення';

  @override
  String get chatHistoryNote => 'Історія чату зберігається 30 днів';

  @override
  String get updateRequiredTitle => 'Оновіть застосунок';

  @override
  String get updateRequiredBody =>
      'Ця версія більше не підтримується. Оновіть Waysim, щоб і надалі купувати та використовувати eSIM.';

  @override
  String get updateRequiredAction => 'Оновити';

  @override
  String get integrityWarningTitle =>
      'На цьому пристрої не можна отримувати бонуси за запрошення';

  @override
  String get integrityWarningBody =>
      'Схоже, ваш телефон модифіковано (root, jailbreak або емулятор). Усе інше працює як зазвичай.';

  @override
  String get noConnectionTitle => 'Ви офлайн';

  @override
  String get noConnectionBody =>
      'Waysim потрібен інтернет, щоб завантажити тарифи й ваші eSIM. Перевірте Wi‑Fi або мобільні дані та спробуйте ще раз.';

  @override
  String get noConnectionWaiting => 'Очікуємо на з’єднання…';

  @override
  String get noConnectionContinue => 'Продовжити офлайн';

  @override
  String get statusSuspended => 'Призупинено';

  @override
  String get statusCancelled => 'Скасовано';

  @override
  String get statusRevoked => 'Відкликано';

  @override
  String get statusFailed => 'Не вдалося';

  @override
  String get paymentReview => 'Платіж на перевірці';

  @override
  String get paymentPending => 'Очікується';

  @override
  String get supportTeam => 'Команда підтримки';

  @override
  String get supportLiveDisclaimer =>
      'Ваші повідомлення отримує команда підтримки Waysim.';

  @override
  String get supportLiveGreeting =>
      'Надішліть нам запитання про Waysim або вашу eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Недійсний код запрошення. Перевірте його та спробуйте ще раз.';

  @override
  String get paymentFailed => 'Платіж не завершено';

  @override
  String get paymentFailedBody =>
      'Цей платіж не було завершено. Якщо кошти списано, зверніться до підтримки.';

  @override
  String get activationOnInstall => 'Починається після встановлення eSIM.';

  @override
  String get notifPromptTitle =>
      'Дозвольте сповіщення, щоб користуватися Waysim на повну';

  @override
  String get notifPromptBody =>
      'Отримуйте сповіщення, наприклад коли даних залишилося мало. Іноді ми надсилатимемо й пропозиції — змінити налаштування можна будь-коли у профілі.';

  @override
  String get notifPromptLater => 'Можливо, пізніше';

  @override
  String get notifPromptEnable => 'Увімкнути';

  @override
  String get compatNoRow => 'Ваш пристрій не підтримує eSIM';

  @override
  String get compatNoSheetTitle => 'Перевірте пристрій';

  @override
  String get compatNoBody =>
      'Можливо, ви не зможете користуватися Waysim на цьому пристрої.';

  @override
  String get compatNoOtherLead => 'Якщо ви купуєте для іншого пристрою, ';

  @override
  String get compatNoOtherBold =>
      'переконайтеся, що він підтримує eSIM і не заблокований оператором чи мережею.';

  @override
  String get compatYesRow => 'Ваш пристрій підтримує eSIM';

  @override
  String get compatYesLead =>
      'Чудово! Якщо ви отримали пристрій від мобільного оператора, ';

  @override
  String get compatYesBold =>
      'переконайтеся, що він не заблокований оператором чи мережею.';

  @override
  String get compatLockTitle =>
      'Як перевірити, чи пристрій заблокований оператором або мережею';

  @override
  String get compatLockIos =>
      'Відкрийте Параметри → Загальні → Про пристрій. У пункті блокування оператором має бути «Без обмежень SIM». Блокування може завадити роботі туристичної eSIM.';

  @override
  String get compatLockAndroid =>
      'Відкрийте налаштування пристрою та знайдіть блокування SIM, оператора чи мережі (наприклад, Налаштування → Підключення → Диспетчер SIM). Якщо блокування чи обмежень немає, усе гаразд!';

  @override
  String get compatLockTip =>
      'Якщо показано блокування або обмеження, можливо, доведеться звернутися до оператора.';

  @override
  String get compatNoCheckDevices => 'Перевірити підтримувані пристрої';

  @override
  String get installTroubleTitle => 'Не вдається встановити?';

  @override
  String get installTroubleStep1 =>
      'Використовуйте стабільний Wi-Fi і вимкніть VPN.';

  @override
  String get installTroubleStep2 =>
      'Спершу перевірте Параметри → Стільниковий зв’язок. Якщо eSIM уже там, не видаляйте її. Якщо її немає й не було помилки про недійсний код, перезапустіть телефон і спробуйте ще раз.';

  @override
  String get installTroubleStepResetIos =>
      'Лише якщо не працює сам Wi-Fi або мобільні дані: Параметри → Загальні → Перенести або скинути iPhone → Скинути → Скинути параметри мережі. Збережені паролі Wi-Fi буде видалено. Недійсний код eSIM це не виправить.';

  @override
  String get installTroubleStepResetAndroid =>
      'Лише якщо не працює сам Wi-Fi або мобільні дані: Налаштування → Система → Параметри скидання → Скинути Wi-Fi, мобільну мережу та Bluetooth. Збережені паролі Wi-Fi буде видалено. Недійсний код eSIM це не виправить.';

  @override
  String get installTroubleStep4 =>
      'Якщо телефон повідомляє, що код більше не дійсний, не пробуйте той самий QR-код чи ручний код знову. Попросіть новий у підтримки; не видаляйте eSIM, яка вже є на телефоні.';

  @override
  String get installTroubleStep5 =>
      'Досі не вдається? Зверніться до підтримки в застосунку.';

  @override
  String installStuckTitle(int minutes) {
    return 'Встановлення триває вже $minutes хв';
  }

  @override
  String get installStuckBody =>
      'Закрийте встановлення й перевірте Параметри → Стільниковий зв’язок. Якщо телефон повідомляє, що код більше не дійсний, попросіть новий у підтримки. Скидання параметрів мережі не оновить код.';

  @override
  String get installStuckRestart => 'Перезапустити таймер';

  @override
  String get installCancelledByProvider =>
      'Цю eSIM позначено як скасовану. Скидання параметрів мережі не відновить її код. Зверніться до підтримки.';

  @override
  String get installNetworkResetGuide => 'Як скинути мережу';

  @override
  String get installNetworkResetWarning =>
      'Скидання параметрів мережі не видаляє збережені eSIM. Воно видаляє паролі Wi-Fi та скидає налаштування стільникового зв’язку, VPN і APN, тому з’єднання може тимчасово зникнути. Не вибирайте видалення всіх eSIM.';

  @override
  String get installNetworkResetSettingsHint =>
      'На iPhone відкриються параметри Waysim. Торкніться «Параметри» вгорі ліворуч, потім Загальні → Перенести або скинути iPhone → Скинути → Скинути параметри мережі.';

  @override
  String get installResetStep1 => 'Відкрийте програму «Параметри» на iPhone';

  @override
  String get installResetStep2 => 'Загальні';

  @override
  String get installResetStep3 => 'Перенести або скинути iPhone';

  @override
  String get installResetStep4 => 'Скинути';

  @override
  String get installResetStep5 => 'Скинути параметри мережі';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'eSIM встановлено? Якщо процес завис, відкрийте застосунок, щоб дізнатися, що робити.';

  @override
  String get installOpenSettings => 'Відкрити налаштування';

  @override
  String get installOpenSettingsHint => 'Відкриває налаштування телефона.';

  @override
  String get cardWaitingTitle => 'Підтверджуємо ваш платіж';

  @override
  String get cardWaitingBody =>
      'Зазвичай це займає кілька секунд. Екран оновиться сам.';

  @override
  String get cardProcessingTitle => 'Платіж обробляється';

  @override
  String get cardProcessingBody =>
      'Це триває довше, ніж зазвичай. Екран можна закрити — ми надішлемо сповіщення, коли платіж пройде.';

  @override
  String get cardFailedBody =>
      'Платіж не пройшов. Спробуйте ще раз або скористайтеся іншою карткою.';

  @override
  String get cardOnBalanceBody =>
      'Не вдалося оформити замовлення, тому платіж зараховано на ваш баланс. Виберіть тариф ще раз і оплатіть із балансу.';

  @override
  String get paymentRefunded => 'Повернено';

  @override
  String get paymentCardRefund => 'Повернення на картку';

  @override
  String get paymentOrderTitle => 'Купівля eSIM';

  @override
  String get orderTopUpTitle => 'Поповнення балансу';

  @override
  String get onboardingLandedTitle => 'Ви прилетіли.\nА інтернет — ні.';

  @override
  String get onboardingLandedBody =>
      'Карта не завантажується, таксі не викликати, а Wi-Fi в аеропорту знову просить реєстрацію.';

  @override
  String get onboardingLandedAction => 'Знайомо. Що робити?';

  @override
  String get onboardingWhereTitle => 'Куди летимо?';

  @override
  String get onboardingWhereBody =>
      'Понад 200 країн і регіонів. Оберіть напрямок і тариф за кілька дотиків.';

  @override
  String get onboardingEsimTitle => 'Без пластику.\nБез скріпки.';

  @override
  String get onboardingEsimBody =>
      'eSIM встановлюється прямо із застосунку за кілька хвилин. Найзручніше вдома, через Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'Приземлилися —\nі вже в мережі';

  @override
  String get onboardingOnlineBody =>
      'Увімкніть eSIM Waysim, і карти, чати й таксі запрацюють одразу.';

  @override
  String get onboardingNext => 'Далі';

  @override
  String get onboardingStart => 'Поїхали';

  @override
  String topUpStorePrice(String price) {
    return 'До сплати $price';
  }

  @override
  String get topUpUnavailable =>
      'Поповнення тимчасово недоступне. Спробуйте пізніше.';

  @override
  String get achievements => 'Досягнення';

  @override
  String get friends => 'Друзі';

  @override
  String get myTickets => 'Мої квитки';

  @override
  String levelLabel(int level) {
    return 'Рівень $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count монети',
      many: '$count монет',
      few: '$count монети',
      one: '$count монета',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Ваш рік закінчиться $date — залишилося: $days. Потім рівні почнуться спочатку.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'До рівня $level залишилося eSIM: $count';
  }

  @override
  String get levelTop => 'Ви пройшли весь маршрут';

  @override
  String levelNeed(int count) {
    return 'Встановити eSIM: $count';
  }

  @override
  String get levelsTitle => 'Рівні';

  @override
  String get ticketsEmpty =>
      'Квиток з’являється, коли ви встановлюєте eSIM. Квитки не обнуляються.';

  @override
  String get allTickets => 'Усі квитки';

  @override
  String get statTrips => 'Поїздки';

  @override
  String get statData => 'Трафік';

  @override
  String get statDays => 'Днів на зв’язку';

  @override
  String get rulesTitle => 'Що зараховується';

  @override
  String ruleLevel(String price) {
    return 'До рівня йдуть eSIM від $price, куплені за гроші та встановлені.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Коли друг встановить подарунок від $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Запрошений друг, після першої eSIM від $price: вам $inviter, йому $invitee. Оплачуваних запрошень на рік: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Після останнього рівня eSIM від $price для нової країни приносить $coins. Кожна країна раз на рік.';
  }

  @override
  String ruleCoins(String price) {
    return '1 монета = $price. Монети лише для eSIM: вивести або передати їх не можна.';
  }

  @override
  String get ruleOrder =>
      'Замовлення з монетами не йде в рівень і не приносить нових монет.';

  @override
  String get ruleRefund =>
      'У разі повернення витрачені монети повернуться, а нагороди за цю eSIM скасуються.';

  @override
  String get ruleReset =>
      'Рівні починаються спочатку раз на рік. Монети та квитки залишаються.';

  @override
  String get coinHistory => 'Історія';

  @override
  String get coinHistoryEmpty => 'Монет поки немає';

  @override
  String get coinSpend => 'Витратити на eSIM';

  @override
  String get coinKindLevel => 'Новий рівень';

  @override
  String get coinKindGift => 'Подарунок встановлено';

  @override
  String get coinKindReferral => 'Запрошення';

  @override
  String get coinKindCountry => 'Нова країна';

  @override
  String get coinKindSpend => 'Оплата монетами';

  @override
  String get coinKindReturn => 'Повернення монет';

  @override
  String get coinKindClawback => 'Скасування нагороди';

  @override
  String get coinKindAdjustment => 'Коригування';

  @override
  String get yourFriendId => 'Ваш ID для друзів';

  @override
  String get addFriend => 'Додати друга';

  @override
  String get friendIdHint => 'Введіть ID друга. Він указаний угорі профілю.';

  @override
  String get friendIdField => 'ID друга';

  @override
  String get actionFind => 'Знайти';

  @override
  String get friendNotFound => 'Такого ID немає. Перевірте й спробуйте ще раз.';

  @override
  String get sendRequest => 'Надіслати запит';

  @override
  String get requestSent => 'Запит надіслано';

  @override
  String get friendRequestIncoming => 'хоче додати вас у друзі';

  @override
  String get alreadyFriends => 'Ви вже друзі';

  @override
  String get thisIsYou => 'Це ваш ID';

  @override
  String get actionAccept => 'Прийняти';

  @override
  String get actionDecline => 'Відхилити';

  @override
  String get actionCancelRequest => 'Скасувати запит';

  @override
  String get friendsEmptyTitle => 'Подорожуйте разом';

  @override
  String get friendsEmptyBody =>
      'Додавайте друзів за ID, дивіться їхні рівні та даруйте їм eSIM.';

  @override
  String get friendRemove => 'Видалити з друзів';

  @override
  String get friendBlock => 'Заблокувати';

  @override
  String get friendUnblock => 'Розблокувати';

  @override
  String friendRemoveBody(String name) {
    return '$name зникне з ваших друзів.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name не зможе надсилати вам запити й подарунки.';
  }

  @override
  String get blockedTitle => 'Заблоковані';

  @override
  String get blockedEmpty => 'Ви нікого не блокували';

  @override
  String get giveEsim => 'Подарувати eSIM';

  @override
  String get myGifts => 'Мої подарунки';

  @override
  String get giftsSent => 'Надіслані';

  @override
  String get giftsReceived => 'Отримані';

  @override
  String get giftsEmpty => 'Подарунків поки немає';

  @override
  String giftTo(String name) {
    return 'для $name';
  }

  @override
  String giftFrom(String name) {
    return 'Подарунок від $name';
  }

  @override
  String get giftStatusPending => 'Очікує';

  @override
  String giftSentYou(String name) {
    return '$name дарує вам подарунок';
  }

  @override
  String get giftOpen => 'Відкрити подарунок';

  @override
  String get giftDaysStart =>
      'Дні почнуть рахуватися, коли ви підключитеся там.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins, коли $name встановить подарунок';
  }

  @override
  String get giftOnTheWay => 'Подарунок у дорозі';

  @override
  String giftNotified(String name) {
    return '$name вже бачить сповіщення.';
  }

  @override
  String giftSentTo(String name) {
    return 'Подарунок для $name надіслано';
  }

  @override
  String get someFriend => 'друг';

  @override
  String get checkoutForFriend => 'Ця eSIM для друга';

  @override
  String get checkoutOneMore => 'Ще одну для друга';

  @override
  String get checkoutChooseFriend => 'Виберіть друга';

  @override
  String get checkoutNoFriends =>
      'Спочатку додайте друга, щоб надіслати подарунок.';

  @override
  String giftPaper(int number) {
    return 'Папір $number';
  }

  @override
  String get giftMessage => 'Підпишіть подарунок';

  @override
  String checkoutUseCoins(int count) {
    return 'Списати монети: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Покриють $value з $price';
  }

  @override
  String get checkoutYourEsim => 'Ваша eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Подарунок для $name';
  }

  @override
  String get checkoutToPay => 'До сплати';

  @override
  String checkoutPayCoins(int count) {
    return 'Оплатити монетами: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Телефон $name може не підтримувати eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 до рівня після встановлення';

  @override
  String get checkoutTooCheap => 'Ця eSIM занадто дешева для рівнів і монет';

  @override
  String get errorNotFriends => 'Подарунки можна надсилати лише друзям.';

  @override
  String get errorFriendBlocked => 'Цього користувача заблоковано.';

  @override
  String get errorFriendLimit => 'Досягнуто ліміту друзів.';

  @override
  String get errorGiftUnavailable => 'Цей подарунок недоступний.';

  @override
  String get errorInsufficientCoins => 'Недостатньо монет Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'Тепер ви: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Новий квиток: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name: ваш подарунок встановлено';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Тепер у вас $coins.';
  }

  @override
  String get eventSeasonTitle => 'Новий рік, новий маршрут';

  @override
  String eventSeasonBody(int level) {
    return 'Ви завершили на рівні $level. Рівні та нагороди за них починаються спочатку.';
  }

  @override
  String get eventSeasonKeep => 'Монети та квитки залишаються.';

  @override
  String referralCoinsHero(String coins) {
    return 'За друга: $coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Друг отримає $coins. Монети прийдуть вам обом після встановлення його першої eSIM від $price.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Запрошень із нагородою на рік: $count';
  }

  @override
  String get scanQr => 'Сканувати QR-код';

  @override
  String get scanQrNoCamera =>
      'Немає доступу до камери. Дозвольте його в налаштуваннях телефону або введіть ID.';

  @override
  String get friendQrHint => 'Друг може відсканувати цей код, щоб додати вас';

  @override
  String get photoTitle => 'Фото профілю';

  @override
  String get photoVisible => 'Його бачать ваші друзі.';

  @override
  String get photoChoose => 'Вибрати фото';

  @override
  String get photoRemove => 'Видалити фото';

  @override
  String get photoFailed => 'Не вдалося відкрити фото. Спробуйте інше.';
}
