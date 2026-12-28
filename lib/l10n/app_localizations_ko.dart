// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => '홈';

  @override
  String get tabMyEsim => '내 eSIM';

  @override
  String get tabProfile => '프로필';

  @override
  String greetingNamed(String name) {
    return '안녕하세요, $name님!';
  }

  @override
  String get greeting => '안녕하세요!';

  @override
  String get signIn => '로그인';

  @override
  String get searchHint => '어디에서 eSIM이 필요하세요?';

  @override
  String get supportFabLabel => '고객지원';

  @override
  String get homeLocal => '국가별';

  @override
  String get homeRegional => '지역별';

  @override
  String priceFrom(String price) {
    return '$price부터';
  }

  @override
  String get myEsimTitle => '내 eSIM';

  @override
  String get myEsimCurrent => '사용 중';

  @override
  String get myEsimArchive => '보관함';

  @override
  String get myEsimEmptyTitle => '아직 eSIM이 없습니다';

  @override
  String get myEsimEmptyBody => '여행용 요금제를 구매하세요. 몇 분이면 충분합니다.';

  @override
  String get buyEsim => 'eSIM 구매';

  @override
  String get howEsimWorks => 'eSIM 이용 방법';

  @override
  String get profileTitle => '프로필';

  @override
  String get profileGuestTitle => '로그인하고 eSIM을 구매하세요';

  @override
  String get profileGuestBody => '구매 내역, 잔액, eSIM이 계정에 저장됩니다.';

  @override
  String get signUp => '가입하기';

  @override
  String get settings => '설정';

  @override
  String get more => '더보기';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsTheme => '테마';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get offlineBanner => '연결 없음';

  @override
  String get errorNetwork => '인터넷에 연결되어 있지 않습니다. 네트워크를 확인하고 다시 시도하세요.';

  @override
  String get errorTimeout => '요청 시간이 초과되었습니다. 다시 시도하세요.';

  @override
  String get errorServer => '서버에 문제가 발생했습니다. 나중에 다시 시도하세요.';

  @override
  String get errorUnauthorized => '세션이 만료되었습니다. 다시 로그인하세요.';

  @override
  String get signedOutOnDevice => '이 기기에서 로그아웃되었습니다. 다시 로그인하세요.';

  @override
  String get errorNotFound => '찾으시는 항목이 없습니다.';

  @override
  String get errorUnknown => '문제가 발생했습니다. 다시 시도하세요.';

  @override
  String get actionCopy => '복사';

  @override
  String get toastCopied => '복사됨';

  @override
  String get actionContinue => '계속';

  @override
  String get actionCancel => '취소';

  @override
  String get actionClose => '닫기';

  @override
  String get actionGotIt => '확인';

  @override
  String get actionLater => '나중에';

  @override
  String get actionPasteCode => '코드 붙여넣기';

  @override
  String get settingsGallery => '디자인 갤러리(디버그)';

  @override
  String unitGb(String value) {
    return '${value}GB';
  }

  @override
  String unitMb(String value) {
    return '${value}MB';
  }

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => '무제한';

  @override
  String dailyAllowance(String size) {
    return '하루 $size';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return '무제한 · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개국',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'eSIM이란?';

  @override
  String get bannerEsimBody => '디지털 SIM 카드: 몇 분이면 설정 완료, 플라스틱 카드 불필요';

  @override
  String get bannerEsimAction => '이용 방법 →';

  @override
  String bannerInviteTitle(String reward) {
    return '친구를 초대하고 $reward 받기';
  }

  @override
  String get bannerInviteAction => '초대하기 →';

  @override
  String get bannerTravelTitle => '모든 여행에서 온라인';

  @override
  String get bannerTravelBody => '인기 여행지 현지 요금제';

  @override
  String get bannerTravelAction => '국가 보기 →';

  @override
  String get catalogEmpty => '아직 여행지가 없습니다';

  @override
  String get searchRecent => '최근 검색';

  @override
  String get searchClear => '지우기';

  @override
  String get searchCountries => '국가';

  @override
  String get searchRegions => '지역';

  @override
  String searchNoResults(String query) {
    return '“$query”에 대한 결과가 없습니다';
  }

  @override
  String get searchNoResultsHint => '“튀르키예” 또는 “US”처럼 국가 이름이나 코드로 검색해 보세요.';

  @override
  String get searchBack => '뒤로';

  @override
  String get compatSheetTitle => '내 휴대폰이 eSIM을 지원하나요?';

  @override
  String get compatSheetIos =>
      'Waysim은 이 iPhone의 eSIM 하드웨어를 자동으로 확인할 수 없습니다. 일부 지역 모델은 실물 SIM 카드 2개를 사용하므로 eSIM 요금제가 작동하지 않을 수 있습니다.';

  @override
  String get compatSheetAndroid =>
      '이 기기에서 eSIM을 사용할 수 있는지 확인하지 못했습니다. 요금제를 구매하기 전에 제조사 사양을 확인하세요.';

  @override
  String get compatUnverifiedRow => 'eSIM 지원 미확인';

  @override
  String get compatModelSupportedRow => 'iPhone 12 Pro는 대부분의 지역에서 eSIM을 지원합니다';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro 모델 A2341, A2406, A2407은 eSIM을 지원합니다. 중국 본토, 홍콩, 마카오에서 판매된 A2408은 실물 SIM 카드 2개를 사용합니다. iOS는 이 모델 번호를 Waysim에 알려주지 않습니다.';

  @override
  String get compatWarningTitle => '휴대폰이 eSIM을 지원하지 않을 수 있습니다';

  @override
  String get compatWarningBody =>
      '요금제를 구매할 수는 있지만 eSIM을 지원하지 않는 휴대폰에서는 작동하지 않습니다. 계속할까요?';

  @override
  String get actionContinueAnyway => '그래도 계속';

  @override
  String get packagesUnlimited => '무제한';

  @override
  String get packagesLimited => '용량제';

  @override
  String get packagesChoose => '요금제 선택';

  @override
  String get esimActivatingNote =>
      '일부 국가에서는 도착 후 휴대폰이 현지 네트워크를 찾아야 eSIM이 활성화됩니다. 그전까지 설정에 “활성화 중…”이라고 표시될 수 있습니다. 정상이니 eSIM을 삭제하지 마세요.';

  @override
  String get packagesEmpty => '이 카테고리에 요금제가 없습니다';

  @override
  String get packageDetailsLink => '요금제 상세';

  @override
  String buyFor(String price) {
    return '$price에 구매';
  }

  @override
  String get purchaseDisclaimer => '주문하면 기기가 eSIM을 지원하며 통신사 잠금이 없음을 확인하는 것입니다.';

  @override
  String get oneTimePurchase => '1회성 구매 — 구독이나 자동 갱신이 없습니다.';

  @override
  String get detailCoverage => '이용 지역';

  @override
  String get detailData => '데이터';

  @override
  String detailDataFull(String size) {
    return '$size 최고 속도 제공';
  }

  @override
  String detailDataUnlimited(String size) {
    return '무제한, 하루 $size 최고 속도 제공';
  }

  @override
  String get detailValidity => '유효 기간';

  @override
  String get detailValidityNote => '현지에서 eSIM이 네트워크에 처음 연결될 때 시작됩니다';

  @override
  String get detailNetwork => '네트워크';

  @override
  String get detailHotspot => '핫스팟';

  @override
  String get detailTopUp => '충전';

  @override
  String get detailCalls => '통화 및 SMS';

  @override
  String get detailInstall => '설치';

  @override
  String get detailAvailable => '이용 가능';

  @override
  String get detailUnavailable => '이용 불가';

  @override
  String get detailDataOnly => '데이터 전용';

  @override
  String get detailCallsIncluded => '포함';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 이내',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => '이용 가능 국가';

  @override
  String get confirmTitle => '구매 확인';

  @override
  String get confirmPrice => '가격';

  @override
  String get confirmBalanceNow => '현재 잔액';

  @override
  String get confirmBalanceAfter => '구매 후 잔액';

  @override
  String get confirmConsent =>
      'eSIM을 즉시 발급받기를 원하며, 설치 후에는 구매를 취소할 수 없음을 이해합니다. 1회성 구매 — 구독이나 자동 갱신이 없습니다.';

  @override
  String confirmPay(String price) {
    return '$price 결제';
  }

  @override
  String get insufficientTitle => '잔액이 부족합니다';

  @override
  String insufficientBody(String missing) {
    return '이 요금제를 구매하려면 $missing이 더 필요합니다.';
  }

  @override
  String insufficientAction(String amount) {
    return '$amount 충전';
  }

  @override
  String get orderPreparing => 'eSIM을 준비하고 있습니다…';

  @override
  String get orderPreparingHint => '보통 몇 초면 완료됩니다.';

  @override
  String get orderSlow => '평소보다 오래 걸리고 있습니다. eSIM이 준비되면 알림을 보내드립니다.';

  @override
  String get orderFailedTitle => '주문을 완료하지 못했습니다';

  @override
  String get orderFailedBody => '결제된 금액이 있다면 잔액으로 환불되었습니다.';

  @override
  String orderPriceChanged(String price) {
    return '가격이 $price(으)로 변경되었습니다. 확인 후 다시 시도하세요.';
  }

  @override
  String get orderBackToPlans => '요금제로 돌아가기';

  @override
  String get actionGoToMyEsim => '내 eSIM으로 이동';

  @override
  String get esimReadyTitle => 'eSIM이 준비되었습니다!';

  @override
  String get esimReadyBody =>
      'Wi-Fi가 있을 때 지금 설치하세요. 사용 일수는 현지에서 연결한 후부터 계산됩니다.';

  @override
  String get esimInstall => 'eSIM 설치';

  @override
  String get maintenanceBanner => '구매와 충전이 일시 중단되었습니다.';

  @override
  String get errorMaintenance => '구매가 일시 중단되었습니다. 나중에 다시 시도하세요.';

  @override
  String get errorPackageUnavailable => '이 요금제는 더 이상 이용할 수 없습니다.';

  @override
  String get errorOrderFailed => '주문을 완료하지 못했습니다. 결제된 금액이 있다면 잔액으로 환불되었습니다.';

  @override
  String get errorTooManyRequests => '요청이 너무 많습니다. 잠시 기다려 주세요.';

  @override
  String get errorOtpDailyLimit => '이 이메일의 일일 로그인 코드 한도에 도달했습니다. 내일 다시 시도하세요.';

  @override
  String get errorAppCheckFailed =>
      '이 앱을 확인하지 못했습니다. Waysim을 업데이트하거나 나중에 다시 시도하세요.';

  @override
  String get errorBoundToOtherDevice => '이 eSIM은 이미 다른 기기에 연결되어 있습니다.';

  @override
  String get agoJustNow => '방금 전';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => '잔액';

  @override
  String get statusProvisioning => '처리 중';

  @override
  String get statusNotInstalled => '설치 안 됨';

  @override
  String get statusInstalled => '설치됨';

  @override
  String get statusActive => '활성';

  @override
  String get statusUsedUp => '모두 사용함';

  @override
  String get statusExpired => '만료됨';

  @override
  String get statusFailedRefunded => '실패, 환불됨';

  @override
  String get myEsimArchiveEmpty => '보관함이 비어 있습니다';

  @override
  String esimLeftOf(String left, String total) {
    return '$total 중 $left 남음';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 남음',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return '$date까지 설치';
  }

  @override
  String get esimValidityFromFirst => '첫 연결 시 유효 기간 시작';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · $ago 업데이트';
  }

  @override
  String esimUpdated(String ago) {
    return '$ago 업데이트';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개국',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => '설치';

  @override
  String get howTitle => 'eSIM 이용 방법';

  @override
  String get howStep1Title => '요금제 선택';

  @override
  String get howStep1Body => '여행지를 찾아 필요한 데이터와 일수를 고르세요.';

  @override
  String get howStep2Title => '요금제 결제';

  @override
  String get howStep2Body => '카드나 잔액으로 한 번에 결제하세요.';

  @override
  String get howStep3Title => '출발 전에 설치';

  @override
  String get howStep3Body =>
      'Wi-Fi가 있을 때 QR 코드를 스캔하거나 한 번에 설치하세요. 설치 후 eSIM을 삭제하지 마세요.';

  @override
  String get howStep4Title => '도착하면 켜기';

  @override
  String get howStep4Body => '모바일 데이터로 Waysim eSIM을 선택하고 데이터 로밍을 켜세요.';

  @override
  String get esimDetailTitle => 'eSIM 상세';

  @override
  String get installOneTap => '한 번에 설치';

  @override
  String installOneTapNote(String date) {
    return 'iOS 17.4 이상 iPhone용 · $date까지 설치';
  }

  @override
  String get installByQr => 'QR 코드로 설치';

  @override
  String get installQrNote =>
      '여행에 가져갈 휴대폰 카메라로 QR 코드를 스캔하세요. 이 화면을 다른 기기에서 열거나 코드를 인쇄하세요.';

  @override
  String get installQrRetryNote =>
      '잘못된 코드라는 메시지 없이 설치에 실패하면 5분 후 한 번 더 시도하세요. 코드가 더 이상 유효하지 않으면 고객지원에 교체를 요청하세요.';

  @override
  String get installArrivalNote => 'eSIM은 여행지에 도착해 휴대폰이 현지 네트워크를 찾으면 연결됩니다.';

  @override
  String get installStuckNote =>
      '설치가 “연결 중”에서 멈췄나요? 닫고 설정 → 셀룰러를 확인하세요. eSIM이 있으면 삭제하지 마세요. iPhone에 코드가 더 이상 유효하지 않다고 나오면 다시 시도하지 말고 고객지원에 교체를 요청하세요.';

  @override
  String get installAlreadyIssued =>
      '이 eSIM은 이미 설치되었거나 활성 상태입니다. 설정 → 셀룰러를 확인하세요. 없다면 코드가 이미 사용되었을 수 있으니 고객지원에 교체를 요청하세요. 휴대폰에 이미 있는 eSIM은 삭제하지 마세요.';

  @override
  String get installLinkFailed => '설치 화면을 열 수 없습니다. 아래 QR 코드나 수동 설치를 이용하세요.';

  @override
  String get installManual => '수동 설치';

  @override
  String get esimSmdp => 'SM-DP+ 주소';

  @override
  String get esimActivationCode => '활성화 코드';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => '전체 활성화 코드';

  @override
  String get esimFullActivationCodeHint =>
      'Samsung/Android에서 eSIM 추가 → QR 코드 스캔 → 활성화 코드 직접 입력을 선택한 다음, LPA:1\$로 시작하는 위의 전체 코드를 붙여넣으세요. 메뉴 이름은 휴대폰마다 다를 수 있습니다.';

  @override
  String get installManualIosHint =>
      'iPhone에서 설정 → 셀룰러 → eSIM 추가 → QR 코드 사용 → 세부사항 직접 입력을 여세요. 위의 SM-DP+ 주소와 활성화 코드를 붙여넣고 확인 코드는 비워 두세요.';

  @override
  String get esimKeepWarning =>
      '요금제가 활성 상태일 때는 휴대폰에서 eSIM을 삭제하지 마세요. 같은 휴대폰에만 다시 설치할 수 있습니다.';

  @override
  String get esimRoamingWarning => '기존 통신사의 로밍 요금을 피하려면 기본 SIM의 데이터 로밍을 끄세요.';

  @override
  String get instructionsTitle => '안내';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Wi-Fi에 연결하세요.';

  @override
  String get iosStep2 => '설정 → 셀룰러 → eSIM 추가를 여세요.';

  @override
  String get iosStep3 => '“QR 코드 사용” 또는 “세부사항 직접 입력”을 선택하세요.';

  @override
  String get iosStep4 => '회선 이름을 “Waysim”으로 지정하세요. 통화와 iMessage는 기본 번호를 유지하세요.';

  @override
  String get iosStep5 => '도착하면 Waysim 회선과 데이터 로밍을 켜고 셀룰러 데이터로 선택하세요.';

  @override
  String get androidStep1 => 'Wi-Fi에 연결하세요.';

  @override
  String get androidStep2 =>
      '설정에서 SIM 관리자 또는 SIM을 찾아 eSIM 추가를 선택하세요(메뉴 이름은 휴대폰마다 다름).';

  @override
  String get androidStep3 =>
      '“QR 코드 스캔”을 선택하세요. 스캔할 수 없으면 아래의 직접 입력을 눌러 위에 표시된 전체 활성화 코드를 붙여넣으세요.';

  @override
  String get androidStep4 => '회선 이름을 “Waysim”으로 지정하고 통화는 기본 SIM을 유지하세요.';

  @override
  String get androidStep5 => '도착하면 Waysim 회선과 데이터 로밍을 켜고 모바일 데이터로 사용하세요.';

  @override
  String get usageTitle => '데이터 사용량';

  @override
  String get usageUnlimitedNote => '무제한 요금제 — 사용량은 통신사에서 표시됩니다';

  @override
  String get topUpPackage => '요금제 충전';

  @override
  String get topUpPlansTitle => '데이터 추가';

  @override
  String get topUpPlansSubtitle => '이 eSIM에 추가할 요금제를 선택하세요';

  @override
  String get topUpPlansEmpty => '이 eSIM에 추가할 수 있는 요금제가 없습니다.';

  @override
  String get topUpAddedTitle => '요금제가 추가되었습니다';

  @override
  String get topUpAddedBody => '새 데이터와 일수가 eSIM에 추가되었습니다.';

  @override
  String get loginTitle => '로그인 또는 가입';

  @override
  String get loginBody => '이메일로 6자리 코드를 보내드립니다. 비밀번호는 필요 없습니다.';

  @override
  String get emailLabel => '이메일';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get demoAccounts => '테스트 계정';

  @override
  String get demoNewAccount => '새 계정';

  @override
  String get demoExistingAccount => '이용 내역이 있는 계정';

  @override
  String demoCodeHint(String code) {
    return '테스트 코드: $code (이메일은 발송되지 않음)';
  }

  @override
  String get inviteLabel => '초대 코드(선택)';

  @override
  String get termsConsent =>
      '저는 만 18세 이상이며 이용약관에 동의합니다. 데이터 처리 방식은 개인정보 처리방침에서 확인할 수 있습니다.';

  @override
  String get termsConsentStart => '저는 만 18세 이상이며 ';

  @override
  String get termsOfUseLink => '이용약관';

  @override
  String get termsConsentMiddle => '에 동의합니다. 데이터 처리 방식은 ';

  @override
  String get privacyPolicyLink => '개인정보 처리방침';

  @override
  String get termsConsentEnd => '에서 확인할 수 있습니다.';

  @override
  String get loginErrorEmail => '올바른 이메일 주소를 입력하세요';

  @override
  String get loginErrorTerms => '계속하려면 약관에 동의하세요';

  @override
  String get codeTitle => '코드 입력';

  @override
  String get codeInstructions => '계속하려면 6자리 코드를 입력하세요.';

  @override
  String get codeLabel => '이메일로 받은 코드';

  @override
  String resendIn(String time) {
    return '$time 후 다시 보내기';
  }

  @override
  String get resendNow => '다시 보내기';

  @override
  String get changeEmail => '이메일 변경';

  @override
  String get checkSpam => '이메일이 안 왔나요? 스팸함을 확인하세요.';

  @override
  String get codeErrorWrong => '코드가 틀렸습니다. 다시 시도하세요.';

  @override
  String get codeErrorExpired => '코드가 만료되었습니다. 새 코드를 요청하세요.';

  @override
  String get codeErrorTooMany => '시도 횟수가 너무 많습니다. 나중에 다시 시도하세요.';

  @override
  String get nameTitle => '어떻게 불러 드릴까요?';

  @override
  String get nameBody => '선택 사항 — 인사할 때 사용합니다.';

  @override
  String get nameHint => '이름';

  @override
  String get actionSkip => '건너뛰기';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => '충전';

  @override
  String get orders => '주문';

  @override
  String get inviteFriends => '친구 초대';

  @override
  String get myDevices => '내 기기';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get signOut => '로그아웃';

  @override
  String get signOutConfirmTitle => '로그아웃할까요?';

  @override
  String get signOutConfirmBody => '계정에서 로그아웃하시겠습니까?';

  @override
  String get settingsNotifications => '알림';

  @override
  String get notifEsimTitle => '알림';

  @override
  String get notifEsimBody => 'eSIM 상태, 잔액, 데이터 사용량';

  @override
  String get notifNewsTitle => '소식 및 혜택';

  @override
  String get notifNewsBody => '할인 및 새로운 국가';

  @override
  String aboutVersion(String version, String build) {
    return '버전 $version ($build)';
  }

  @override
  String get aboutTagline => '여행을 위한 모바일 인터넷';

  @override
  String get aboutApp => '앱 정보';

  @override
  String get devicesTitle => '내 기기';

  @override
  String get devicesNote => '계정에 로그인된 기기를 관리하세요.';

  @override
  String get deviceRemove => '기기 삭제';

  @override
  String get deviceRemoveTitle => '이 기기를 삭제할까요?';

  @override
  String deviceRemoveBody(String device) {
    return '$device에서 Waysim을 로그아웃할까요? 해당 기기에서 다시 로그인할 수 있습니다.';
  }

  @override
  String get deviceRemoved => '기기가 삭제되었습니다.';

  @override
  String get deviceThis => '이 기기';

  @override
  String deviceLastSeen(String ago) {
    return '마지막 활동 $ago';
  }

  @override
  String get deleteTitle => '계정 삭제';

  @override
  String get deleteWarnTitle => '되돌릴 수 없습니다';

  @override
  String deleteBullet1(String balance) {
    return '잔액($balance)과 보너스가 사라집니다.';
  }

  @override
  String get deleteBullet2 => '아직 설치하지 않은 요금제는 환불 없이 취소됩니다.';

  @override
  String get deleteBullet3 => '이미 설치된 eSIM은 요금제가 끝날 때까지 작동합니다.';

  @override
  String get deleteBullet4 =>
      '개인정보는 30일 이내에 익명 처리됩니다. 결제 기록은 법에서 정한 기간 동안 보관됩니다.';

  @override
  String get deleteRefundNote =>
      '사용하지 않은 충전금을 환불받고 싶으신가요? 삭제하기 전에 고객지원에 문의하세요.';

  @override
  String get deleteSupportLink => '고객지원 문의';

  @override
  String deleteCodeBody(String email) {
    return '확인을 위해 $email(으)로 보낸 6자리 코드를 입력하세요.';
  }

  @override
  String get deleteConfirm => '내 계정 삭제';

  @override
  String get deleteDone => '계정이 삭제되었습니다';

  @override
  String get topUpTitle => '잔액 충전';

  @override
  String get topUpCurrentBalance => '현재 잔액';

  @override
  String get topUpChooseAmount => '금액 선택';

  @override
  String topUpAmountInvalid(String min, String max) {
    return '$min~$max 사이의 금액을 입력하세요';
  }

  @override
  String get topUpMethod => '결제 수단';

  @override
  String get topUpNote =>
      '잔액은 eSIM 요금제에만 사용할 수 있으며 출금할 수 없습니다. 사용하지 않은 충전금은 환불 정책에 따라 환불받을 수 있습니다. 결제 서비스에서 수수료를 부과할 수 있습니다.';

  @override
  String topUpButton(String amount) {
    return '$amount 충전';
  }

  @override
  String get contactsTitle => '문의하기';

  @override
  String get topUpDoneTitle => '잔액이 충전되었습니다';

  @override
  String topUpDoneBody(String amount) {
    return '잔액에 $amount이 추가되었습니다.';
  }

  @override
  String get actionDone => '완료';

  @override
  String get topUpExpiredTitle => '결제 기한 만료';

  @override
  String get topUpExpiredBody => '이 결제는 완료되지 않았습니다. 처음부터 다시 결제하세요.';

  @override
  String get actionTryAgain => '다시 시도';

  @override
  String get ordersTitle => '주문';

  @override
  String get ordersTabPurchases => '구매';

  @override
  String get ordersTabTopUps => '충전';

  @override
  String get ordersTabActivity => '활동';

  @override
  String get ordersEmptyPurchases => '아직 구매 내역이 없습니다';

  @override
  String get ordersEmptyTopUps => '아직 충전 내역이 없습니다';

  @override
  String get ordersEmptyActivity => '아직 잔액 활동이 없습니다';

  @override
  String get paymentDetailTitle => '결제 상세';

  @override
  String get paymentDetailTransaction => '거래 상세';

  @override
  String get orderDetailTitle => '주문 상세';

  @override
  String get activityDetailTitle => '활동 상세';

  @override
  String get detailOrderNumber => '주문 번호';

  @override
  String get detailStatus => '상태';

  @override
  String get detailPackage => '요금제';

  @override
  String get detailFailureReason => '실패 사유';

  @override
  String get detailCompletedAt => '완료 시각';

  @override
  String get detailEsimId => 'eSIM ID';

  @override
  String get detailOrderId => '주문 ID';

  @override
  String get detailViewEsim => 'eSIM 보기';

  @override
  String get detailType => '유형';

  @override
  String get detailNote => '메모';

  @override
  String get detailBalanceAfter => '이후 잔액';

  @override
  String get detailReference => '관련 기록';

  @override
  String get detailEntryId => '활동 ID';

  @override
  String get detailViewReference => '관련 상세 보기';

  @override
  String get paymentDetailTopUpAmount => '충전 금액';

  @override
  String get paymentDetailNumber => '결제 번호';

  @override
  String get paymentDetailDate => '생성일';

  @override
  String get paymentDetailCredited => '잔액에 추가됨';

  @override
  String get paymentDetailCreditedAt => '입금일';

  @override
  String get paymentDetailId => '결제 ID';

  @override
  String get paymentDetailReview => '잔액을 업데이트하기 전에 이 결제를 수동으로 검토해야 합니다.';

  @override
  String orderNumberDate(String number, String date) {
    return '주문 $number · $date';
  }

  @override
  String get orderCompleted => '완료됨';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return '요금제 충전 · $place +$plan';
  }

  @override
  String get referralTitle => '친구 초대';

  @override
  String referralHeroTitle(String reward) {
    return '친구 한 명당 $reward 받기';
  }

  @override
  String referralHeroBody(String reward) {
    return '친구가 내 코드로 가입하면 잔액에 $reward이 추가됩니다.';
  }

  @override
  String get referralYourCode => '내 코드';

  @override
  String get referralShare => '초대 공유';

  @override
  String referralShareText(String code) {
    return '곧 여행 가시나요? Waysim에서 eSIM 요금제를 살펴보세요. 가입할 때 제 초대 코드를 사용하세요:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return '곧 여행 가시나요? Waysim에서 eSIM 요금제를 살펴보세요. 제 초대 링크로 가입하세요:\n$link\n\n초대 코드: $code';
  }

  @override
  String get referralStatInvited => '초대함';

  @override
  String get referralStatCredited => '지급됨';

  @override
  String get referralStatPending => '검토 중';

  @override
  String get referralStatRejected => '거절됨';

  @override
  String get referralRulesTitle => '규칙';

  @override
  String get referralRule1 => '보너스는 eSIM 요금제에만 사용할 수 있으며 출금할 수 없습니다.';

  @override
  String get referralRule2 => 'Waysim 신규 사용자만 인정되며 기기당 보너스는 1회입니다.';

  @override
  String get referralRule3 => '보너스는 월 10회까지입니다.';

  @override
  String get referralRule4 => '초대는 자동으로 확인됩니다. 본인 초대와 가짜 계정은 거절됩니다.';

  @override
  String get referralRule5 => '보너스 금액은 친구가 가입할 때 확정됩니다.';

  @override
  String get referralFullTerms => '전체 약관';

  @override
  String get referralYourInvites => '내 초대';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward 지급됨';
  }

  @override
  String referralInviteSignedUp(String date) {
    return '가입일: $date';
  }

  @override
  String get referralEmpty => '아직 초대가 없습니다';

  @override
  String get supportSheetTitle => '무엇을 도와드릴까요?';

  @override
  String get supportAiTitle => '온라인 AI 채팅';

  @override
  String get supportAiBody => '24시간 즉시 답변';

  @override
  String get supportMailTitle => '메일 보내기';

  @override
  String get supportMailBody => '담당자가 이메일로 답변합니다';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — 문의, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return '여기에 질문을 적어 주세요.\n\n— 기술 정보 —\nID: $id\n앱: $app\n시스템: $system';
  }

  @override
  String supportMailFallback(String email) {
    return '메일 앱을 찾을 수 없습니다. 주소는 $email입니다.';
  }

  @override
  String get actionCopyAddress => '주소 복사';

  @override
  String get chatTitle => 'Waysim 어시스턴트';

  @override
  String get chatBadge => 'AI 기반';

  @override
  String get chatDisclaimer =>
      'AI는 실수할 수 있습니다. 결제 내역을 보거나 잔액을 변경할 수 없습니다. 비밀번호나 카드 정보를 보내지 마세요.';

  @override
  String get chatGreeting =>
      '안녕하세요! Waysim AI 어시스턴트입니다. 요금제 선택, eSIM 설치, 해외 연결에 대해 물어보세요.';

  @override
  String get chatChipInstall => 'eSIM은 어떻게 설치하나요?';

  @override
  String get chatChipChoose => '어떤 요금제를 골라야 하나요?';

  @override
  String get chatChipNetwork => 'eSIM이 연결되지 않아요';

  @override
  String get chatNotHelped => '도움이 안 됐나요?';

  @override
  String get chatContactHuman => '고객지원 문의';

  @override
  String get chatInputHint => '메시지 입력';

  @override
  String get chatHistoryNote => '채팅 기록은 30일간 보관됩니다';

  @override
  String get updateRequiredTitle => '앱을 업데이트하세요';

  @override
  String get updateRequiredBody =>
      '이 버전은 더 이상 지원되지 않습니다. eSIM을 계속 구매하고 사용하려면 Waysim을 업데이트하세요.';

  @override
  String get updateRequiredAction => '업데이트';

  @override
  String get integrityWarningTitle => '이 기기에서는 초대 보너스를 받을 수 없습니다';

  @override
  String get integrityWarningBody =>
      '휴대폰이 변조된 것으로 보입니다(루팅, 탈옥 또는 에뮬레이터). 다른 기능은 정상적으로 작동합니다.';

  @override
  String get noConnectionTitle => '오프라인 상태입니다';

  @override
  String get noConnectionBody =>
      '요금제와 eSIM을 불러오려면 인터넷이 필요합니다. Wi‑Fi나 모바일 데이터를 확인하고 다시 시도하세요.';

  @override
  String get noConnectionWaiting => '연결을 기다리는 중…';

  @override
  String get noConnectionContinue => '오프라인으로 계속';

  @override
  String get statusSuspended => '정지됨';

  @override
  String get statusCancelled => '취소됨';

  @override
  String get statusRevoked => '철회됨';

  @override
  String get statusFailed => '실패';

  @override
  String get paymentReview => '결제 검토 중';

  @override
  String get paymentPending => '대기 중';

  @override
  String get supportTeam => '고객지원팀';

  @override
  String get supportLiveDisclaimer => '메시지는 Waysim 고객지원팀으로 전달됩니다.';

  @override
  String get supportLiveGreeting => 'Waysim이나 eSIM에 대한 질문을 보내 주세요.';

  @override
  String get inviteCodeInvalid => '초대 코드가 올바르지 않습니다. 확인 후 다시 시도하세요.';

  @override
  String get paymentFailed => '결제가 완료되지 않았습니다';

  @override
  String get paymentFailedBody => '이 결제는 완료되지 않았습니다. 금액이 청구되었다면 고객지원에 문의하세요.';

  @override
  String get activationOnInstall => 'eSIM을 설치하면 시작됩니다.';

  @override
  String get notifPromptTitle => '알림을 허용하고 Waysim을 더 편리하게 이용하세요';

  @override
  String get notifPromptBody =>
      '데이터 부족 등의 알림을 받아보세요. 가끔 할인 소식도 보내드리며, 알림 설정은 프로필에서 언제든지 바꿀 수 있습니다.';

  @override
  String get notifPromptLater => '나중에';

  @override
  String get notifPromptEnable => '켜기';

  @override
  String get compatNoRow => '이 기기는 eSIM을 지원하지 않습니다';

  @override
  String get compatNoSheetTitle => '기기 확인';

  @override
  String get compatNoBody => '이 기기에서는 Waysim을 사용하지 못할 수 있습니다.';

  @override
  String get compatNoOtherLead => '다른 기기용으로 구매한다면 ';

  @override
  String get compatNoOtherBold => 'eSIM을 지원하고 통신사나 네트워크 잠금이 없는지 확인하세요.';

  @override
  String get compatYesRow => '이 기기는 eSIM을 지원합니다';

  @override
  String get compatYesLead => '좋습니다! 통신사를 통해 기기를 구입했다면 ';

  @override
  String get compatYesBold => '통신사나 네트워크 잠금이 없는지 확인하세요.';

  @override
  String get compatLockTitle => '기기에 통신사나 네트워크 잠금이 있는지 확인하는 방법';

  @override
  String get compatLockIos =>
      '설정 → 일반 → 정보를 여세요. 이동통신사 잠금에 “SIM 제한 없음”이라고 표시되어야 합니다. 잠금이 있으면 여행용 eSIM이 작동하지 않을 수 있습니다.';

  @override
  String get compatLockAndroid =>
      '기기 설정에서 SIM, 통신사 또는 네트워크 잠금을 찾으세요(예: 설정 → 연결 → SIM 관리자). 잠금이나 제한이 없으면 문제없습니다!';

  @override
  String get compatLockTip => '잠금이나 제한이 표시되면 통신사에 문의해야 할 수 있습니다.';

  @override
  String get compatNoCheckDevices => '지원 기기 확인';

  @override
  String get installTroubleTitle => '설치가 안 되나요?';

  @override
  String get installTroubleStep1 => '안정적인 Wi-Fi를 사용하고 VPN을 끄세요.';

  @override
  String get installTroubleStep2 =>
      '먼저 설정 → 셀룰러를 확인하세요. eSIM이 이미 있으면 삭제하지 마세요. 없고 잘못된 코드 오류도 없었다면 휴대폰을 재시작하고 한 번 더 시도하세요.';

  @override
  String get installTroubleStepResetIos =>
      'Wi-Fi나 모바일 데이터 자체가 안 될 때만: 설정 → 일반 → 전송 또는 iPhone 재설정 → 재설정 → 네트워크 설정 재설정. 저장된 Wi-Fi 암호가 삭제됩니다. 잘못된 eSIM 코드는 해결되지 않습니다.';

  @override
  String get installTroubleStepResetAndroid =>
      'Wi-Fi나 모바일 데이터 자체가 안 될 때만: 설정 → 시스템 → 초기화 옵션 → Wi-Fi, 모바일 및 블루투스 초기화. 저장된 Wi-Fi 암호가 삭제됩니다. 잘못된 eSIM 코드는 해결되지 않습니다.';

  @override
  String get installTroubleStep4 =>
      '휴대폰에 코드가 더 이상 유효하지 않다고 나오면 같은 QR 코드나 수동 코드를 다시 시도하지 마세요. 고객지원에 교체를 요청하고, 휴대폰에 이미 있는 eSIM은 삭제하지 마세요.';

  @override
  String get installTroubleStep5 => '여전히 안 되나요? 앱에서 고객지원에 문의하세요.';

  @override
  String installStuckTitle(int minutes) {
    return '$minutes분째 설치 중';
  }

  @override
  String get installStuckBody =>
      '설치 화면을 닫고 설정 → 셀룰러를 확인하세요. 코드가 더 이상 유효하지 않다고 나오면 고객지원에 교체를 요청하세요. 네트워크 설정을 재설정해도 코드는 갱신되지 않습니다.';

  @override
  String get installStuckRestart => '타이머 다시 시작';

  @override
  String get installCancelledByProvider =>
      '이 eSIM은 취소된 상태입니다. 네트워크 설정을 재설정해도 코드를 복구할 수 없습니다. 고객지원에 문의하세요.';

  @override
  String get installNetworkResetGuide => '네트워크 재설정 단계';

  @override
  String get installNetworkResetWarning =>
      '네트워크 설정 재설정은 저장된 eSIM을 삭제하지 않습니다. 저장된 Wi-Fi 암호가 삭제되고 셀룰러, VPN, APN 설정이 초기화되어 연결이 잠시 끊길 수 있습니다. 모든 eSIM 삭제는 선택하지 마세요.';

  @override
  String get installNetworkResetSettingsHint =>
      'iPhone에서는 Waysim 설정이 열립니다. 왼쪽 위의 설정을 누른 다음 일반 → 전송 또는 iPhone 재설정 → 재설정 → 네트워크 설정 재설정으로 이동하세요.';

  @override
  String get installResetStep1 => 'iPhone 설정 앱 열기';

  @override
  String get installResetStep2 => '일반';

  @override
  String get installResetStep3 => '전송 또는 iPhone 재설정';

  @override
  String get installResetStep4 => '재설정';

  @override
  String get installResetStep5 => '네트워크 설정 재설정';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody => 'eSIM을 설치하셨나요? 멈춰 있다면 앱을 열어 해결 방법을 확인하세요.';

  @override
  String get installOpenSettings => '설정 열기';

  @override
  String get installOpenSettingsHint => '휴대폰의 설정을 엽니다.';

  @override
  String get cardWaitingTitle => '결제를 확인하고 있습니다';

  @override
  String get cardWaitingBody => '보통 몇 초면 완료됩니다. 화면은 자동으로 업데이트됩니다.';

  @override
  String get cardProcessingTitle => '결제를 처리하고 있습니다';

  @override
  String get cardProcessingBody =>
      '평소보다 오래 걸리고 있습니다. 이 화면을 닫아도 됩니다. 결제가 완료되면 알림을 보내드립니다.';

  @override
  String get cardFailedBody => '결제가 완료되지 않았습니다. 다시 시도하거나 다른 카드를 사용하세요.';

  @override
  String get cardOnBalanceBody =>
      '주문을 완료하지 못해 결제 금액을 잔액에 추가했습니다. 요금제를 다시 선택하고 잔액으로 결제하세요.';

  @override
  String get paymentRefunded => '환불됨';

  @override
  String get paymentCardRefund => '카드로 환불';

  @override
  String get paymentOrderTitle => 'eSIM 구매';

  @override
  String get orderTopUpTitle => '잔액 충전';

  @override
  String get onboardingLandedTitle => '도착했는데\n인터넷이 안 돼요.';

  @override
  String get onboardingLandedBody =>
      '지도는 안 뜨고 택시도 못 부르는데, 공항 Wi-Fi는 또 가입하라고 하네요.';

  @override
  String get onboardingLandedAction => '익숙해요. 어떻게 하죠?';

  @override
  String get onboardingWhereTitle => '어디로 떠나세요?';

  @override
  String get onboardingWhereBody => '200개 이상의 국가와 지역. 몇 번의 탭으로 여행지와 요금제를 고르세요.';

  @override
  String get onboardingEsimTitle => '플라스틱 카드도,\n핀도 필요 없어요.';

  @override
  String get onboardingEsimBody =>
      '앱에서 몇 분이면 eSIM을 설치할 수 있어요. 집에서 Wi-Fi로 설치하면 가장 편해요.';

  @override
  String get onboardingOnlineTitle => '도착하자마자\n바로 온라인';

  @override
  String get onboardingOnlineBody =>
      'Waysim eSIM을 켜면 지도, 채팅, 택시를 바로 사용할 수 있어요.';

  @override
  String get onboardingNext => '다음';

  @override
  String get onboardingStart => '출발';

  @override
  String topUpStorePrice(String price) {
    return '결제 금액 $price';
  }

  @override
  String get topUpUnavailable => '지금은 충전할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get achievements => '업적';

  @override
  String get friends => '친구';

  @override
  String get myTickets => '내 티켓';

  @override
  String levelLabel(int level) {
    return '레벨 $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '코인 $count개',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return '올해는 $date에 끝납니다. 남은 기간: $days. 이후 레벨이 다시 시작됩니다.';
  }

  @override
  String levelToNext(int level, int count) {
    return '레벨 $level까지 남은 eSIM: $count';
  }

  @override
  String get levelTop => '모든 여정을 완주했어요';

  @override
  String levelNeed(int count) {
    return '설치할 eSIM: $count';
  }

  @override
  String get levelsTitle => '레벨';

  @override
  String get ticketsEmpty => 'eSIM을 설치하면 티켓이 생깁니다. 티켓은 초기화되지 않습니다.';

  @override
  String get allTickets => '모든 티켓';

  @override
  String get statTrips => '여행';

  @override
  String get statData => '데이터';

  @override
  String get statDays => '연결 일수';

  @override
  String get rulesTitle => '적립 기준';

  @override
  String ruleLevel(String price) {
    return '현금으로 구매해 설치한 $price 이상의 eSIM이 레벨에 반영됩니다.';
  }

  @override
  String ruleGift(String price, String coins) {
    return '친구가 $price 이상의 선물을 설치하면: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return '초대한 친구가 $price 이상의 첫 eSIM을 이용하면 나에게 $inviter, 친구에게 $invitee. 연간 보상 초대: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return '마지막 레벨 이후 새 나라의 $price 이상 eSIM은 $coins. 나라별 연 1회.';
  }

  @override
  String ruleCoins(String price) {
    return '1코인 = $price. 코인은 eSIM에만 사용할 수 있으며 출금하거나 보낼 수 없습니다.';
  }

  @override
  String get ruleOrder => '코인을 사용한 주문은 레벨에 반영되지 않고 새 코인도 적립되지 않습니다.';

  @override
  String get ruleRefund => '환불 시 사용한 코인은 돌아오고 해당 eSIM으로 받은 보상은 회수됩니다.';

  @override
  String get ruleReset => '레벨은 1년에 한 번 다시 시작됩니다. 코인과 티켓은 유지됩니다.';

  @override
  String get coinHistory => '내역';

  @override
  String get coinHistoryEmpty => '아직 코인이 없습니다';

  @override
  String get coinSpend => 'eSIM에 사용하기';

  @override
  String get coinKindLevel => '새 레벨';

  @override
  String get coinKindGift => '선물 설치';

  @override
  String get coinKindReferral => '초대';

  @override
  String get coinKindCountry => '새 나라';

  @override
  String get coinKindSpend => '코인 결제';

  @override
  String get coinKindReturn => '코인 반환';

  @override
  String get coinKindClawback => '보상 회수';

  @override
  String get coinKindAdjustment => '조정';

  @override
  String get yourFriendId => '친구용 내 ID';

  @override
  String get addFriend => '친구 추가';

  @override
  String get friendIdHint => '친구의 ID를 입력하세요. 프로필 상단에 있습니다.';

  @override
  String get friendIdField => '친구 ID';

  @override
  String get actionFind => '찾기';

  @override
  String get friendNotFound => '존재하지 않는 ID입니다. 확인 후 다시 시도하세요.';

  @override
  String get sendRequest => '요청 보내기';

  @override
  String get requestSent => '요청을 보냈습니다';

  @override
  String get friendRequestIncoming => '회원님을 친구로 추가하려 합니다';

  @override
  String get alreadyFriends => '이미 친구입니다';

  @override
  String get thisIsYou => '내 ID입니다';

  @override
  String get actionAccept => '수락';

  @override
  String get actionDecline => '거절';

  @override
  String get actionCancelRequest => '요청 취소';

  @override
  String get friendsEmptyTitle => '함께 여행해요';

  @override
  String get friendsEmptyBody => 'ID로 친구를 추가하고 레벨을 확인하며 eSIM을 선물하세요.';

  @override
  String get friendRemove => '친구 삭제';

  @override
  String get friendBlock => '차단';

  @override
  String get friendUnblock => '차단 해제';

  @override
  String friendRemoveBody(String name) {
    return '$name님이 친구 목록에서 삭제됩니다.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name님은 요청이나 선물을 보낼 수 없게 됩니다.';
  }

  @override
  String get blockedTitle => '차단 목록';

  @override
  String get blockedEmpty => '차단한 사람이 없습니다';

  @override
  String get giveEsim => 'eSIM 선물하기';

  @override
  String get myGifts => '내 선물';

  @override
  String get giftsSent => '보낸 선물';

  @override
  String get giftsReceived => '받은 선물';

  @override
  String get giftsEmpty => '아직 선물이 없습니다';

  @override
  String giftTo(String name) {
    return '받는 사람: $name';
  }

  @override
  String giftFrom(String name) {
    return '$name님의 선물';
  }

  @override
  String get giftStatusPending => '대기 중';

  @override
  String giftSentYou(String name) {
    return '$name님이 선물을 보냈어요';
  }

  @override
  String get giftOpen => '선물 열기';

  @override
  String get giftDaysStart => '사용 일수는 현지에서 연결할 때부터 시작됩니다.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$name님이 설치하면 $coins';
  }

  @override
  String get giftOnTheWay => '선물을 보냈어요';

  @override
  String giftNotified(String name) {
    return '$name님에게 알림을 보냈습니다.';
  }

  @override
  String giftSentTo(String name) {
    return '$name님에게 선물을 보냈습니다';
  }

  @override
  String get someFriend => '친구';

  @override
  String get checkoutForFriend => '친구를 위한 eSIM';

  @override
  String get checkoutOneMore => '친구에게 하나 더';

  @override
  String get checkoutChooseFriend => '친구 선택';

  @override
  String get checkoutNoFriends => '선물하려면 먼저 친구를 추가하세요.';

  @override
  String giftPaper(int number) {
    return '포장지 $number';
  }

  @override
  String get giftMessage => '메시지 남기기';

  @override
  String checkoutUseCoins(int count) {
    return '코인 사용: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return '$price 중 $value 적용';
  }

  @override
  String get checkoutYourEsim => '내 eSIM';

  @override
  String checkoutGiftLine(String name) {
    return '$name님 선물';
  }

  @override
  String get checkoutToPay => '결제 금액';

  @override
  String checkoutPayCoins(int count) {
    return '코인으로 결제: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return '$name님의 휴대폰은 eSIM을 지원하지 않을 수 있습니다.';
  }

  @override
  String get checkoutLevelStep => '설치 후 레벨 +1';

  @override
  String get checkoutTooCheap => '이 eSIM은 금액이 낮아 레벨과 코인에 반영되지 않습니다';

  @override
  String get errorNotFriends => '선물은 친구에게만 보낼 수 있습니다.';

  @override
  String get errorFriendBlocked => '차단된 사용자입니다.';

  @override
  String get errorFriendLimit => '친구 수 한도에 도달했습니다.';

  @override
  String get errorGiftUnavailable => '사용할 수 없는 선물입니다.';

  @override
  String get errorInsufficientCoins => 'Way Coin이 부족합니다.';

  @override
  String eventLevelUpBody(String name) {
    return '이제 회원님은 $name입니다.';
  }

  @override
  String eventTicket(String name) {
    return '새 티켓: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name님이 선물을 설치했어요';
  }

  @override
  String eventCoinBalance(String coins) {
    return '현재 $coins를 보유하고 있습니다.';
  }

  @override
  String get eventSeasonTitle => '새해, 새로운 여정';

  @override
  String eventSeasonBody(int level) {
    return '지난 시즌은 레벨 $level에서 마쳤습니다. 레벨과 보상이 다시 시작됩니다.';
  }

  @override
  String get eventSeasonKeep => '코인과 티켓은 유지됩니다.';

  @override
  String referralCoinsHero(String coins) {
    return '친구 초대하고 $coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return '친구는 $coins를 받습니다. 친구의 $price 이상 첫 eSIM이 설치되면 두 분 모두에게 지급됩니다.';
  }

  @override
  String referralCoinsLimit(int count) {
    return '연간 보상 초대: $count';
  }

  @override
  String get scanQr => 'QR 코드 스캔';

  @override
  String get scanQrNoCamera => '카메라를 사용할 수 없습니다. 휴대전화 설정에서 허용하거나 ID를 입력하세요.';

  @override
  String get friendQrHint => '친구가 이 코드를 스캔하면 나를 추가할 수 있습니다';

  @override
  String get photoTitle => '프로필 사진';

  @override
  String get photoVisible => '친구에게 표시됩니다.';

  @override
  String get photoChoose => '사진 선택';

  @override
  String get photoRemove => '사진 삭제';

  @override
  String get photoFailed => '사진을 열 수 없습니다. 다른 사진을 선택해 보세요.';
}
