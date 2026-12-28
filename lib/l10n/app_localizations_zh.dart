// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => '首页';

  @override
  String get tabMyEsim => '我的 eSIM';

  @override
  String get tabProfile => '我的';

  @override
  String greetingNamed(String name) {
    return '你好，$name！';
  }

  @override
  String get greeting => '你好！';

  @override
  String get signIn => '登录';

  @override
  String get searchHint => '你需要在哪里使用 eSIM？';

  @override
  String get supportFabLabel => '客服';

  @override
  String get homeLocal => '单国';

  @override
  String get homeRegional => '区域';

  @override
  String priceFrom(String price) {
    return '起价 $price';
  }

  @override
  String get myEsimTitle => '我的 eSIM';

  @override
  String get myEsimCurrent => '使用中';

  @override
  String get myEsimArchive => '已归档';

  @override
  String get myEsimEmptyTitle => '还没有 eSIM';

  @override
  String get myEsimEmptyBody => '为你的旅行购买套餐，只需几分钟。';

  @override
  String get buyEsim => '获取 eSIM';

  @override
  String get howEsimWorks => 'eSIM 使用方法';

  @override
  String get profileTitle => '我的';

  @override
  String get profileGuestTitle => '登录后购买 eSIM';

  @override
  String get profileGuestBody => '购买记录、余额和 eSIM 都会保存在你的账户中。';

  @override
  String get signUp => '注册';

  @override
  String get settings => '设置';

  @override
  String get more => '更多';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsTheme => '主题';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get actionRetry => '重试';

  @override
  String get offlineBanner => '无网络连接';

  @override
  String get errorNetwork => '无法连接到互联网，请检查网络后重试。';

  @override
  String get errorTimeout => '请求超时，请重试。';

  @override
  String get errorServer => '我们这边出了点问题，请稍后再试。';

  @override
  String get errorUnauthorized => '登录已过期，请重新登录。';

  @override
  String get signedOutOnDevice => '此设备上的账号已退出。请重新登录。';

  @override
  String get errorNotFound => '未找到你要查找的内容。';

  @override
  String get errorUnknown => '出错了，请重试。';

  @override
  String get actionCopy => '复制';

  @override
  String get toastCopied => '已复制';

  @override
  String get actionContinue => '继续';

  @override
  String get actionCancel => '取消';

  @override
  String get actionClose => '关闭';

  @override
  String get actionGotIt => '知道了';

  @override
  String get actionLater => '稍后';

  @override
  String get actionPasteCode => '粘贴验证码';

  @override
  String get settingsGallery => '设计图库（调试）';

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
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => '无限流量';

  @override
  String dailyAllowance(String size) {
    return '每天 $size';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return '无限流量 · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个国家/地区',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => '什么是 eSIM？';

  @override
  String get bannerEsimBody => '数字 SIM 卡：几分钟即可设置，无需实体卡';

  @override
  String get bannerEsimAction => '使用方法 →';

  @override
  String bannerInviteTitle(String reward) {
    return '邀请好友，获得 $reward';
  }

  @override
  String get bannerInviteAction => '去邀请 →';

  @override
  String get bannerTravelTitle => '每次旅行都在线';

  @override
  String get bannerTravelBody => '热门目的地的本地套餐';

  @override
  String get bannerTravelAction => '查看国家 →';

  @override
  String get catalogEmpty => '暂无目的地';

  @override
  String get searchRecent => '最近搜索';

  @override
  String get searchClear => '清除';

  @override
  String get searchCountries => '国家/地区';

  @override
  String get searchRegions => '区域';

  @override
  String searchNoResults(String query) {
    return '未找到“$query”';
  }

  @override
  String get searchNoResultsHint => '试试国家名称或代码，例如“土耳其”或“US”。';

  @override
  String get searchBack => '返回';

  @override
  String get compatSheetTitle => '我的手机支持 eSIM 吗？';

  @override
  String get compatSheetIos =>
      'Waysim 无法自动确认这部 iPhone 是否具备 eSIM 硬件。部分地区版本使用两张实体 SIM 卡，因此 eSIM 套餐可能无法在此手机上使用。';

  @override
  String get compatSheetAndroid => 'Waysim 无法确认此设备是否支持 eSIM。购买套餐前请查看制造商的设备规格。';

  @override
  String get compatUnverifiedRow => 'eSIM 支持情况尚未确认';

  @override
  String get compatModelSupportedRow => 'iPhone 12 Pro 在大多数地区支持 eSIM';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro 的 A2341、A2406 和 A2407 型号支持 eSIM。在中国大陆、香港和澳门销售的 A2408 版本使用两张实体 SIM 卡。iOS 不会向 Waysim 提供这个地区型号。';

  @override
  String get compatWarningTitle => '你的手机可能不支持 eSIM';

  @override
  String get compatWarningBody => '你仍可购买此套餐，但在不支持 eSIM 的手机上无法使用。仍要继续吗？';

  @override
  String get actionContinueAnyway => '仍然继续';

  @override
  String get packagesUnlimited => '无限流量';

  @override
  String get packagesLimited => '限量流量';

  @override
  String get packagesChoose => '选择套餐';

  @override
  String get esimActivatingNote =>
      '在部分国家/地区，eSIM 要到你抵达且手机找到当地网络后才会激活。在此之前，设置中可能显示“正在激活…”。这是正常的，请不要删除 eSIM。';

  @override
  String get packagesEmpty => '此类别暂无套餐';

  @override
  String get packageDetailsLink => '套餐详情';

  @override
  String buyFor(String price) {
    return '$price 购买';
  }

  @override
  String get purchaseDisclaimer => '下单即表示你确认设备支持 eSIM 且未锁定运营商。';

  @override
  String get oneTimePurchase => '一次性购买，无订阅，不自动续费。';

  @override
  String get detailCoverage => '覆盖范围';

  @override
  String get detailData => '流量';

  @override
  String detailDataFull(String size) {
    return '$size 全速流量';
  }

  @override
  String detailDataUnlimited(String size) {
    return '无限流量，每天 $size 全速';
  }

  @override
  String get detailValidity => '有效期';

  @override
  String get detailValidityNote => '自 eSIM 首次连接到目的地网络时开始计算';

  @override
  String get detailNetwork => '网络';

  @override
  String get detailHotspot => '热点共享';

  @override
  String get detailTopUp => '续充';

  @override
  String get detailCalls => '通话和短信';

  @override
  String get detailInstall => '安装';

  @override
  String get detailAvailable => '支持';

  @override
  String get detailUnavailable => '不支持';

  @override
  String get detailDataOnly => '仅数据';

  @override
  String get detailCallsIncluded => '包含';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天内',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => '覆盖国家/地区';

  @override
  String get confirmTitle => '确认购买';

  @override
  String get confirmPrice => '价格';

  @override
  String get confirmBalanceNow => '当前余额';

  @override
  String get confirmBalanceAfter => '购买后余额';

  @override
  String get confirmConsent => '我要求立即开通 eSIM，并了解安装后无法取消购买。一次性购买，无订阅，不自动续费。';

  @override
  String confirmPay(String price) {
    return '支付 $price';
  }

  @override
  String get insufficientTitle => '余额不足';

  @override
  String insufficientBody(String missing) {
    return '购买此套餐还差 $missing。';
  }

  @override
  String insufficientAction(String amount) {
    return '充值 $amount';
  }

  @override
  String get orderPreparing => '正在开通你的 eSIM…';

  @override
  String get orderPreparingHint => '通常只需几秒钟。';

  @override
  String get orderSlow => '耗时比平时长。eSIM 准备好后我们会通知你。';

  @override
  String get orderFailedTitle => '无法完成订单';

  @override
  String get orderFailedBody => '如已扣款，款项已退回你的余额。';

  @override
  String orderPriceChanged(String price) {
    return '价格已变为 $price，请确认后重试。';
  }

  @override
  String get orderBackToPlans => '返回套餐';

  @override
  String get actionGoToMyEsim => '前往“我的 eSIM”';

  @override
  String get esimReadyTitle => 'eSIM 已准备好！';

  @override
  String get esimReadyBody => '趁有 Wi-Fi 现在就安装。套餐天数仅在你到达目的地并联网后才开始计算。';

  @override
  String get esimInstall => '安装 eSIM';

  @override
  String get maintenanceBanner => '购买和充值暂时停用。';

  @override
  String get errorMaintenance => '购买暂时停用，请稍后再试。';

  @override
  String get errorPackageUnavailable => '此套餐已不可用。';

  @override
  String get errorOrderFailed => '无法完成订单。如已扣款，款项已退回你的余额。';

  @override
  String get errorTooManyRequests => '请求过多，请稍候。';

  @override
  String get errorOtpDailyLimit => '此邮箱今日的登录验证码次数已达上限，请明天再试。';

  @override
  String get errorAppCheckFailed => '无法验证此应用副本。请更新 Waysim 或稍后再试。';

  @override
  String get errorBoundToOtherDevice => '此 eSIM 已绑定到其他设备。';

  @override
  String get agoJustNow => '刚刚';

  @override
  String agoMinutes(int count) {
    return '$count 分钟前';
  }

  @override
  String agoHours(int count) {
    return '$count 小时前';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => '余额';

  @override
  String get statusProvisioning => '处理中';

  @override
  String get statusNotInstalled => '未安装';

  @override
  String get statusInstalled => '已安装';

  @override
  String get statusActive => '使用中';

  @override
  String get statusUsedUp => '已用完';

  @override
  String get statusExpired => '已过期';

  @override
  String get statusFailedRefunded => '未完成，已退款';

  @override
  String get myEsimArchiveEmpty => '归档为空';

  @override
  String esimLeftOf(String left, String total) {
    return '共 $total，剩余 $left';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩余 $count 天',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return '请在 $date 前安装';
  }

  @override
  String get esimValidityFromFirst => '自首次联网起计算有效期';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · $ago更新';
  }

  @override
  String esimUpdated(String ago) {
    return '$ago更新';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个国家/地区',
    );
    return '$name（$_temp0）';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => '安装';

  @override
  String get howTitle => 'eSIM 使用方法';

  @override
  String get howStep1Title => '选择套餐';

  @override
  String get howStep1Body => '找到你的目的地，选择所需流量和天数。';

  @override
  String get howStep2Title => '支付套餐费用';

  @override
  String get howStep2Body => '用银行卡或余额支付，一键完成。';

  @override
  String get howStep3Title => '出发前安装';

  @override
  String get howStep3Body => '趁有 Wi-Fi 时扫描二维码或一键安装，之后请勿删除 eSIM。';

  @override
  String get howStep4Title => '到达后开启';

  @override
  String get howStep4Body => '将 Waysim eSIM 选为移动数据，并为其开启数据漫游。';

  @override
  String get esimDetailTitle => 'eSIM 信息';

  @override
  String get installOneTap => '一键安装';

  @override
  String installOneTapNote(String date) {
    return '适用于 iOS 17.4 及以上的 iPhone · 请在 $date 前安装';
  }

  @override
  String get installByQr => '二维码安装';

  @override
  String get installQrNote => '用你出行时使用的手机摄像头扫描二维码：可在另一台设备上打开此页面或打印二维码。';

  @override
  String get installQrRetryNote =>
      '如果安装失败但没有提示激活码无效，请等待 5 分钟后再试一次。如果激活码已失效，请联系客户支持获取新码。';

  @override
  String get installArrivalNote => '到达目的地且手机找到当地网络后，eSIM 才会连接。';

  @override
  String get installStuckNote =>
      '安装一直停在“正在连接”？请关闭安装界面并查看 设置 → 蜂窝网络。如果 eSIM 已在其中，请不要删除。如果 iPhone 提示激活码已失效，请停止重试并联系客户支持获取新码。';

  @override
  String get installAlreadyIssued =>
      '这张 eSIM 已标记为已安装或已激活。请查看 设置 → 蜂窝网络。如果没有这张 eSIM，激活码可能已被使用；请联系客户支持获取新码。不要删除手机上已有的 eSIM。';

  @override
  String get installLinkFailed => '无法打开安装程序。请使用下方的二维码或手动安装。';

  @override
  String get installManual => '手动安装';

  @override
  String get esimSmdp => 'SM-DP+ 地址';

  @override
  String get esimActivationCode => '激活码';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => '完整激活码';

  @override
  String get esimFullActivationCodeHint =>
      '在三星或其他 Android 手机上，选择“添加 eSIM”→“扫描二维码”→“手动输入激活码”，然后粘贴上方的完整代码，包括开头的 LPA:1\$。菜单名称可能因手机而异。';

  @override
  String get installManualIosHint =>
      '在 iPhone 上打开 设置 → 蜂窝网络 → 添加 eSIM → 使用二维码 → 手动输入详细信息。粘贴上方的 SM-DP+ 地址和激活码，确认码留空。';

  @override
  String get esimKeepWarning => '套餐有效期间请勿从手机中删除 eSIM，只能在同一部手机上重新安装。';

  @override
  String get esimRoamingWarning => '为避免产生本国运营商的漫游费用，请关闭主 SIM 卡的数据漫游。';

  @override
  String get instructionsTitle => '安装步骤';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => '连接 Wi-Fi。';

  @override
  String get iosStep2 => '打开 设置 → 蜂窝网络 → 添加 eSIM。';

  @override
  String get iosStep3 => '选择“使用二维码”或“手动输入详细信息”。';

  @override
  String get iosStep4 => '将该线路命名为“Waysim”，主号码保留用于通话和 iMessage。';

  @override
  String get iosStep5 => '到达后开启 Waysim 线路和“数据漫游”，并将其选为蜂窝数据。';

  @override
  String get androidStep1 => '连接 Wi-Fi。';

  @override
  String get androidStep2 =>
      '在设置中找到“SIM 卡管理器”或“SIM 卡”，然后选择“添加 eSIM”（不同手机的菜单名称可能不同）。';

  @override
  String get androidStep3 => '选择“扫描二维码”。如果无法扫描，点按扫描界面下方的“手动输入”，粘贴上方的完整激活码。';

  @override
  String get androidStep4 => '将该线路命名为“Waysim”，主 SIM 卡保留用于通话。';

  @override
  String get androidStep5 => '到达后开启 Waysim 线路和数据漫游，并将其用于移动数据。';

  @override
  String get usageTitle => '流量使用';

  @override
  String get usageUnlimitedNote => '无限流量套餐，用量以运营商显示为准';

  @override
  String get topUpPackage => '续充套餐';

  @override
  String get topUpPlansTitle => '追加流量';

  @override
  String get topUpPlansSubtitle => '选择要追加到此 eSIM 的套餐';

  @override
  String get topUpPlansEmpty => '此 eSIM 暂无可追加的套餐。';

  @override
  String get topUpAddedTitle => '套餐已追加';

  @override
  String get topUpAddedBody => '新增的流量和天数已加到你的 eSIM。';

  @override
  String get loginTitle => '登录或注册';

  @override
  String get loginBody => '我们会向你的邮箱发送 6 位验证码，无需密码。';

  @override
  String get emailLabel => '电子邮箱';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get demoAccounts => '测试账号';

  @override
  String get demoNewAccount => '新账号';

  @override
  String get demoExistingAccount => '有历史记录的账号';

  @override
  String demoCodeHint(String code) {
    return '测试验证码：$code（不会发送邮件）';
  }

  @override
  String get inviteLabel => '邀请码（选填）';

  @override
  String get termsConsent => '我已年满 18 周岁并接受使用条款。数据处理方式见隐私政策。';

  @override
  String get termsConsentStart => '我已年满 18 周岁并接受';

  @override
  String get termsOfUseLink => '使用条款';

  @override
  String get termsConsentMiddle => '。数据处理方式见';

  @override
  String get privacyPolicyLink => '隐私政策';

  @override
  String get termsConsentEnd => '。';

  @override
  String get loginErrorEmail => '请输入有效的邮箱地址';

  @override
  String get loginErrorTerms => '请先接受条款以继续';

  @override
  String get codeTitle => '输入验证码';

  @override
  String get codeInstructions => '输入 6 位验证码以继续。';

  @override
  String get codeLabel => '邮件中的验证码';

  @override
  String resendIn(String time) {
    return '$time 后可重新发送';
  }

  @override
  String get resendNow => '重新发送';

  @override
  String get changeEmail => '更改邮箱';

  @override
  String get checkSpam => '没收到邮件？请检查垃圾邮件文件夹。';

  @override
  String get codeErrorWrong => '验证码错误，请重试。';

  @override
  String get codeErrorExpired => '验证码已过期，请重新获取。';

  @override
  String get codeErrorTooMany => '尝试次数过多，请稍后再试。';

  @override
  String get nameTitle => '我们该怎么称呼你？';

  @override
  String get nameBody => '选填，用于问候你。';

  @override
  String get nameHint => '你的名字';

  @override
  String get actionSkip => '跳过';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => '充值';

  @override
  String get orders => '订单';

  @override
  String get inviteFriends => '邀请好友';

  @override
  String get myDevices => '我的设备';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get signOut => '退出登录';

  @override
  String get signOutConfirmTitle => '退出登录？';

  @override
  String get signOutConfirmBody => '确定要退出当前账户吗？';

  @override
  String get settingsNotifications => '通知';

  @override
  String get notifEsimTitle => '通知';

  @override
  String get notifEsimBody => 'eSIM 状态、余额和流量使用';

  @override
  String get notifNewsTitle => '新闻和优惠';

  @override
  String get notifNewsBody => '折扣和新增国家';

  @override
  String aboutVersion(String version, String build) {
    return '版本 $version（$build）';
  }

  @override
  String get aboutTagline => '旅行移动网络';

  @override
  String get aboutApp => '关于应用';

  @override
  String get devicesTitle => '我的设备';

  @override
  String get devicesNote => '管理已登录您账户的设备。';

  @override
  String get deviceRemove => '移除设备';

  @override
  String get deviceRemoveTitle => '移除此设备？';

  @override
  String deviceRemoveBody(String device) {
    return '要在 $device 上退出 Waysim 吗？您可以在该设备上重新登录。';
  }

  @override
  String get deviceRemoved => '设备已移除。';

  @override
  String get deviceThis => '当前设备';

  @override
  String deviceLastSeen(String ago) {
    return '最近活动：$ago';
  }

  @override
  String get deleteTitle => '删除账户';

  @override
  String get deleteWarnTitle => '此操作无法撤销';

  @override
  String deleteBullet1(String balance) {
    return '你的余额（$balance）和奖励将被清零。';
  }

  @override
  String get deleteBullet2 => '尚未安装的套餐将被取消且不予退款。';

  @override
  String get deleteBullet3 => '已安装的 eSIM 在套餐到期前仍可使用。';

  @override
  String get deleteBullet4 => '个人数据将在 30 天内匿名化。支付记录将按法律要求的期限保留。';

  @override
  String get deleteRefundNote => '想退回未使用的充值？请在删除前联系客服。';

  @override
  String get deleteSupportLink => '联系客服';

  @override
  String deleteCodeBody(String email) {
    return '请输入发送到 $email 的 6 位验证码以确认。';
  }

  @override
  String get deleteConfirm => '删除我的账户';

  @override
  String get deleteDone => '账户已删除';

  @override
  String get topUpTitle => '充值余额';

  @override
  String get topUpCurrentBalance => '当前余额';

  @override
  String get topUpChooseAmount => '选择金额';

  @override
  String topUpAmountInvalid(String min, String max) {
    return '请输入 $min 至 $max 之间的金额';
  }

  @override
  String get topUpMethod => '支付方式';

  @override
  String get topUpNote => '余额仅可用于购买 eSIM 套餐，不可提现。未使用的充值可按退款政策退还。支付服务商可能收取手续费。';

  @override
  String topUpButton(String amount) {
    return '充值 $amount';
  }

  @override
  String get contactsTitle => '联系我们';

  @override
  String get topUpDoneTitle => '余额已充值';

  @override
  String topUpDoneBody(String amount) {
    return '$amount 已加入你的余额。';
  }

  @override
  String get actionDone => '完成';

  @override
  String get topUpExpiredTitle => '支付已过期';

  @override
  String get topUpExpiredBody => '这笔付款未完成，请重新开始付款。';

  @override
  String get actionTryAgain => '重试';

  @override
  String get ordersTitle => '订单';

  @override
  String get ordersTabPurchases => '购买';

  @override
  String get ordersTabTopUps => '充值';

  @override
  String get ordersTabActivity => '明细';

  @override
  String get ordersEmptyPurchases => '暂无购买记录';

  @override
  String get ordersEmptyTopUps => '暂无充值记录';

  @override
  String get ordersEmptyActivity => '暂无余额变动记录';

  @override
  String get paymentDetailTitle => '付款详情';

  @override
  String get paymentDetailTransaction => '交易详情';

  @override
  String get orderDetailTitle => '订单详情';

  @override
  String get activityDetailTitle => '交易详情';

  @override
  String get detailOrderNumber => '订单编号';

  @override
  String get detailStatus => '状态';

  @override
  String get detailPackage => '套餐';

  @override
  String get detailFailureReason => '失败原因';

  @override
  String get detailCompletedAt => '完成时间';

  @override
  String get detailEsimId => 'eSIM ID';

  @override
  String get detailOrderId => '订单 ID';

  @override
  String get detailViewEsim => '查看 eSIM';

  @override
  String get detailType => '类型';

  @override
  String get detailNote => '备注';

  @override
  String get detailBalanceAfter => '交易后余额';

  @override
  String get detailReference => '关联记录';

  @override
  String get detailEntryId => '交易 ID';

  @override
  String get detailViewReference => '查看关联详情';

  @override
  String get paymentDetailTopUpAmount => '充值金额';

  @override
  String get paymentDetailNumber => '付款编号';

  @override
  String get paymentDetailDate => '创建时间';

  @override
  String get paymentDetailCredited => '已充入余额';

  @override
  String get paymentDetailCreditedAt => '入账时间';

  @override
  String get paymentDetailId => '付款 ID';

  @override
  String get paymentDetailReview => '此付款需人工审核后才能更新余额。';

  @override
  String orderNumberDate(String number, String date) {
    return '订单 $number · $date';
  }

  @override
  String get orderCompleted => '已完成';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return '套餐追加 · $place +$plan';
  }

  @override
  String get referralTitle => '邀请好友';

  @override
  String referralHeroTitle(String reward) {
    return '每邀请一位好友可得 $reward';
  }

  @override
  String referralHeroBody(String reward) {
    return '好友使用你的邀请码注册后，你的余额将增加 $reward。';
  }

  @override
  String get referralYourCode => '你的邀请码';

  @override
  String get referralShare => '分享邀请';

  @override
  String referralShareText(String code) {
    return '准备出行？看看 Waysim 的 eSIM 套餐。注册时使用我的邀请码：\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return '准备出行？看看 Waysim 的 eSIM 套餐。通过我的邀请链接注册：\n$link\n\n邀请码：$code';
  }

  @override
  String get referralStatInvited => '已邀请';

  @override
  String get referralStatCredited => '已到账';

  @override
  String get referralStatPending => '审核中';

  @override
  String get referralStatRejected => '已拒绝';

  @override
  String get referralRulesTitle => '规则';

  @override
  String get referralRule1 => '奖励仅可用于购买 eSIM 套餐，不可提现。';

  @override
  String get referralRule2 => '仅限 Waysim 新用户，每台设备只计一次奖励。';

  @override
  String get referralRule3 => '每月最多 10 次奖励。';

  @override
  String get referralRule4 => '邀请会被自动审核，自我邀请和虚假账户将被拒绝。';

  @override
  String get referralRule5 => '奖励金额在好友注册时确定。';

  @override
  String get referralFullTerms => '完整条款';

  @override
  String get referralYourInvites => '你的邀请';

  @override
  String referralInviteCredited(String reward) {
    return '已到账 +$reward';
  }

  @override
  String referralInviteSignedUp(String date) {
    return '注册：$date';
  }

  @override
  String get referralEmpty => '暂无邀请';

  @override
  String get supportSheetTitle => '需要什么帮助？';

  @override
  String get supportAiTitle => '在线 AI 聊天';

  @override
  String get supportAiBody => '全天候即时回复';

  @override
  String get supportMailTitle => '给我们写信';

  @override
  String get supportMailBody => '客服人员将通过邮件回复';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — 咨询，ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return '请在此描述你的问题。\n\n— 技术信息 —\nID：$id\n应用：$app\n系统：$system';
  }

  @override
  String supportMailFallback(String email) {
    return '未找到邮件应用。我们的邮箱：$email。';
  }

  @override
  String get actionCopyAddress => '复制邮箱地址';

  @override
  String get chatTitle => 'Waysim 助手';

  @override
  String get chatBadge => '由 AI 回复';

  @override
  String get chatDisclaimer => 'AI 可能出错。它看不到你的付款，也不会修改余额。请勿发送密码或银行卡信息。';

  @override
  String get chatGreeting => '你好！我是 Waysim 的 AI 助手。你可以问我如何选择套餐、安装 eSIM 或在国外联网。';

  @override
  String get chatChipInstall => '如何安装 eSIM？';

  @override
  String get chatChipChoose => '该选哪个套餐？';

  @override
  String get chatChipNetwork => '我的 eSIM 无法联网';

  @override
  String get chatNotHelped => '没解决问题？';

  @override
  String get chatContactHuman => '联系客服';

  @override
  String get chatInputHint => '输入消息';

  @override
  String get chatHistoryNote => '聊天记录保存 30 天';

  @override
  String get updateRequiredTitle => '请更新应用';

  @override
  String get updateRequiredBody => '此版本已不再支持。请更新 Waysim 以继续购买和使用 eSIM。';

  @override
  String get updateRequiredAction => '更新';

  @override
  String get integrityWarningTitle => '此设备无法获得邀请奖励';

  @override
  String get integrityWarningBody => '你的手机似乎被修改过（root、越狱或模拟器）。其他功能不受影响。';

  @override
  String get noConnectionTitle => '当前无网络';

  @override
  String get noConnectionBody =>
      'Waysim 需要联网才能加载套餐和你的 eSIM。请检查 Wi‑Fi 或移动数据后重试。';

  @override
  String get noConnectionWaiting => '正在等待网络连接…';

  @override
  String get noConnectionContinue => '离线继续';

  @override
  String get statusSuspended => '已暂停';

  @override
  String get statusCancelled => '已取消';

  @override
  String get statusRevoked => '已撤销';

  @override
  String get statusFailed => '失败';

  @override
  String get paymentReview => '付款审核中';

  @override
  String get paymentPending => '处理中';

  @override
  String get supportTeam => '客服团队';

  @override
  String get supportLiveDisclaimer => '您的消息将发送给 Waysim 客服团队。';

  @override
  String get supportLiveGreeting => '请发送您有关 Waysim 或 eSIM 的问题。';

  @override
  String get inviteCodeInvalid => '邀请码无效，请检查后重试。';

  @override
  String get paymentFailed => '付款未完成';

  @override
  String get paymentFailedBody => '这笔付款未完成。如果已扣款，请联系客服。';

  @override
  String get activationOnInstall => '有效期从安装 eSIM 时开始。';

  @override
  String get notifPromptTitle => '开启通知，获得更好的 Waysim 体验';

  @override
  String get notifPromptBody => '接收流量不足等提醒。我们也会偶尔发送优惠信息，您可随时在个人资料中更改通知偏好。';

  @override
  String get notifPromptLater => '稍后再说';

  @override
  String get notifPromptEnable => '开启';

  @override
  String get compatNoRow => '您的设备不支持 eSIM';

  @override
  String get compatNoSheetTitle => '检查您的设备';

  @override
  String get compatNoBody => '您可能无法在此设备上使用 Waysim。';

  @override
  String get compatNoOtherLead => '如果您是为其他设备购买，请';

  @override
  String get compatNoOtherBold => '确保该设备支持 eSIM 且未被运营商或网络锁定。';

  @override
  String get compatYesRow => '你的设备支持 eSIM';

  @override
  String get compatYesLead => '太好了！如果你的设备是通过运营商购买的，';

  @override
  String get compatYesBold => '请确认它没有被运营商或网络锁定。';

  @override
  String get compatLockTitle => '如何检查设备是否被运营商或网络锁定';

  @override
  String get compatLockIos =>
      '打开“设置 → 通用 → 关于本机”。“运营商锁”应显示“无 SIM 卡限制”。运营商锁可能导致旅行 eSIM 无法使用。';

  @override
  String get compatLockAndroid =>
      '打开设备设置，查找 SIM 卡、运营商或网络锁定相关选项（例如 设置 → 连接 → SIM 卡管理）。如果没有锁定或限制，就可以使用了！';

  @override
  String get compatLockTip => '如果显示有锁定或限制，你可能需要联系你的移动运营商。';

  @override
  String get compatNoCheckDevices => '查看支持的设备';

  @override
  String get installTroubleTitle => '安装不成功？';

  @override
  String get installTroubleStep1 => '使用稳定的 Wi-Fi，并关闭 VPN。';

  @override
  String get installTroubleStep2 =>
      '先查看 设置 → 蜂窝网络。如果 eSIM 已在其中，请不要删除。如果没有 eSIM 且未出现激活码无效提示，请重启手机后再试一次。';

  @override
  String get installTroubleStepResetIos =>
      '仅当 Wi-Fi 或蜂窝数据本身无法使用时：设置 → 通用 → 传输或还原 iPhone → 还原 → 还原网络设置。已保存的 Wi-Fi 密码会被清除。此操作无法修复无效的 eSIM 激活码。';

  @override
  String get installTroubleStepResetAndroid =>
      '仅当 Wi-Fi 或移动数据本身无法使用时：设置 → 系统 → 重置选项 → 重置 Wi-Fi、移动网络和蓝牙。已保存的 Wi-Fi 密码会被清除。此操作无法修复无效的 eSIM 激活码。';

  @override
  String get installTroubleStep4 =>
      '如果手机提示激活码已失效，请不要重复使用相同的二维码或手动激活码。请联系客户支持获取新码，不要删除手机上已有的 eSIM。';

  @override
  String get installTroubleStep5 => '仍然不行？请在应用内联系客服。';

  @override
  String installStuckTitle(int minutes) {
    return '已安装 $minutes 分钟';
  }

  @override
  String get installStuckBody =>
      '请关闭安装界面并查看 设置 → 蜂窝网络。如果手机提示激活码已失效，请联系客户支持获取新码。还原网络设置不会让激活码重新生效。';

  @override
  String get installStuckRestart => '重新计时';

  @override
  String get installCancelledByProvider => '此 eSIM 显示为已取消。还原网络设置无法恢复其代码。请联系客服。';

  @override
  String get installNetworkResetGuide => '还原网络设置步骤';

  @override
  String get installNetworkResetWarning =>
      '“还原网络设置”不会删除已安装的 eSIM，但会清除已保存的 Wi-Fi 密码并重置蜂窝网络、VPN 和 APN 设置，当前连接可能暂时中断。不要选择“删除所有 eSIM”。';

  @override
  String get installNetworkResetSettingsHint =>
      '在 iPhone 上会先打开 Waysim 设置。点左上角的“设置”，然后前往“通用”→“传输或还原 iPhone”→“还原”→“还原网络设置”。';

  @override
  String get installResetStep1 => '打开 iPhone 的“设置”App';

  @override
  String get installResetStep2 => '通用';

  @override
  String get installResetStep3 => '传输或还原 iPhone';

  @override
  String get installResetStep4 => '还原';

  @override
  String get installResetStep5 => '还原网络设置';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody => 'eSIM 安装好了吗？如果卡住了，请打开应用查看解决步骤。';

  @override
  String get installOpenSettings => '打开设置';

  @override
  String get installOpenSettingsHint => '打开手机设置。';

  @override
  String get cardWaitingTitle => '正在确认付款';

  @override
  String get cardWaitingBody => '通常只需几秒钟，页面会自动更新。';

  @override
  String get cardProcessingTitle => '付款处理中';

  @override
  String get cardProcessingBody => '处理时间比平时长。你可以关闭此页面，付款完成后我们会通知你。';

  @override
  String get cardFailedBody => '付款未成功。请重试或使用其他银行卡。';

  @override
  String get cardOnBalanceBody => '订单未能完成，付款已存入你的余额。请重新选择套餐并用余额支付。';

  @override
  String get paymentRefunded => '已退款';

  @override
  String get paymentCardRefund => '退款至银行卡';

  @override
  String get paymentOrderTitle => '购买 eSIM';

  @override
  String get orderTopUpTitle => '余额充值';

  @override
  String get onboardingLandedTitle => '您已落地，\n网络却没有。';

  @override
  String get onboardingLandedBody => '地图加载不出来，打不了车，机场 Wi-Fi 又要求注册。';

  @override
  String get onboardingLandedAction => '太熟悉了，怎么办？';

  @override
  String get onboardingWhereTitle => '想去哪里？';

  @override
  String get onboardingWhereBody => '覆盖 200 多个国家和地区。轻点几下，选好目的地和套餐。';

  @override
  String get onboardingEsimTitle => '无需实体卡，\n无需取卡针。';

  @override
  String get onboardingEsimBody => '在应用内几分钟即可安装 eSIM。建议在家连接 Wi-Fi 时安装。';

  @override
  String get onboardingOnlineTitle => '一落地，\n就在线';

  @override
  String get onboardingOnlineBody => '开启 Waysim eSIM，地图、聊天和打车立即可用。';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '出发';

  @override
  String topUpStorePrice(String price) {
    return '需支付 $price';
  }

  @override
  String get topUpUnavailable => '暂时无法充值，请稍后再试。';

  @override
  String get achievements => '成就';

  @override
  String get friends => '好友';

  @override
  String get myTickets => '我的机票';

  @override
  String levelLabel(int level) {
    return '等级 $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚金币',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return '您的年度将于 $date 结束，剩余 $days。之后等级重新开始。';
  }

  @override
  String levelToNext(int level, int count) {
    return '升至 $level 级还需 eSIM：$count';
  }

  @override
  String get levelTop => '您已走完全部路线';

  @override
  String levelNeed(int count) {
    return '需安装的 eSIM：$count';
  }

  @override
  String get levelsTitle => '等级';

  @override
  String get ticketsEmpty => '安装 eSIM 后会获得一张机票。机票永不清零。';

  @override
  String get allTickets => '全部机票';

  @override
  String get statTrips => '行程';

  @override
  String get statData => '流量';

  @override
  String get statDays => '在线天数';

  @override
  String get rulesTitle => '计入规则';

  @override
  String ruleLevel(String price) {
    return '用现金购买并安装的 $price 及以上 eSIM 计入等级。';
  }

  @override
  String ruleGift(String price, String coins) {
    return '好友安装您赠送的 $price 及以上礼物后：$coins。';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return '受邀好友使用首张 $price 及以上 eSIM 后：您得 $inviter，好友得 $invitee。每年可获奖励的邀请数：$count。';
  }

  @override
  String ruleCountry(String price, String coins) {
    return '达到最高等级后，新国家的 $price 及以上 eSIM 可得 $coins。每个国家每年一次。';
  }

  @override
  String ruleCoins(String price) {
    return '1 枚金币 = $price。金币仅可用于 eSIM，不可提现或转赠。';
  }

  @override
  String get ruleOrder => '使用金币支付的订单不计入等级，也不会获得新金币。';

  @override
  String get ruleRefund => '退款时，已花费的金币会返还，该 eSIM 获得的奖励将收回。';

  @override
  String get ruleReset => '等级每年重新开始。金币和机票保留。';

  @override
  String get coinHistory => '记录';

  @override
  String get coinHistoryEmpty => '暂无金币';

  @override
  String get coinSpend => '用于购买 eSIM';

  @override
  String get coinKindLevel => '新等级';

  @override
  String get coinKindGift => '礼物已安装';

  @override
  String get coinKindReferral => '邀请';

  @override
  String get coinKindCountry => '新国家';

  @override
  String get coinKindSpend => '金币支付';

  @override
  String get coinKindReturn => '金币返还';

  @override
  String get coinKindClawback => '奖励收回';

  @override
  String get coinKindAdjustment => '调整';

  @override
  String get yourFriendId => '您的好友 ID';

  @override
  String get addFriend => '添加好友';

  @override
  String get friendIdHint => '请输入好友的 ID，它显示在对方个人资料顶部。';

  @override
  String get friendIdField => '好友 ID';

  @override
  String get actionFind => '查找';

  @override
  String get friendNotFound => '没有这个 ID，请检查后重试。';

  @override
  String get sendRequest => '发送请求';

  @override
  String get requestSent => '请求已发送';

  @override
  String get friendRequestIncoming => '想添加您为好友';

  @override
  String get alreadyFriends => '你们已经是好友';

  @override
  String get thisIsYou => '这是您自己的 ID';

  @override
  String get actionAccept => '接受';

  @override
  String get actionDecline => '拒绝';

  @override
  String get actionCancelRequest => '取消请求';

  @override
  String get friendsEmptyTitle => '结伴出行';

  @override
  String get friendsEmptyBody => '通过 ID 添加好友，查看对方等级，并赠送 eSIM。';

  @override
  String get friendRemove => '删除好友';

  @override
  String get friendBlock => '拉黑';

  @override
  String get friendUnblock => '取消拉黑';

  @override
  String friendRemoveBody(String name) {
    return '$name 将从您的好友中移除。';
  }

  @override
  String friendBlockBody(String name) {
    return '$name 将无法向您发送请求或礼物。';
  }

  @override
  String get blockedTitle => '黑名单';

  @override
  String get blockedEmpty => '您没有拉黑任何人';

  @override
  String get giveEsim => '赠送 eSIM';

  @override
  String get myGifts => '我的礼物';

  @override
  String get giftsSent => '已送出';

  @override
  String get giftsReceived => '已收到';

  @override
  String get giftsEmpty => '暂无礼物';

  @override
  String giftTo(String name) {
    return '送给 $name';
  }

  @override
  String giftFrom(String name) {
    return '来自 $name 的礼物';
  }

  @override
  String get giftStatusPending => '待安装';

  @override
  String giftSentYou(String name) {
    return '$name 送给您一份礼物';
  }

  @override
  String get giftOpen => '打开礼物';

  @override
  String get giftDaysStart => '天数从您在当地连接时开始计算。';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$name 安装后获得 $coins';
  }

  @override
  String get giftOnTheWay => '礼物已在路上';

  @override
  String giftNotified(String name) {
    return '$name 刚刚收到通知。';
  }

  @override
  String giftSentTo(String name) {
    return '送给 $name 的礼物已发出';
  }

  @override
  String get someFriend => '好友';

  @override
  String get checkoutForFriend => '这张 eSIM 送给好友';

  @override
  String get checkoutOneMore => '再送好友一张';

  @override
  String get checkoutChooseFriend => '选择好友';

  @override
  String get checkoutNoFriends => '请先添加好友，再赠送礼物。';

  @override
  String giftPaper(int number) {
    return '包装纸 $number';
  }

  @override
  String get giftMessage => '附上留言';

  @override
  String checkoutUseCoins(int count) {
    return '使用金币：$count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return '可抵扣 $price 中的 $value';
  }

  @override
  String get checkoutYourEsim => '您的 eSIM';

  @override
  String checkoutGiftLine(String name) {
    return '送给 $name 的礼物';
  }

  @override
  String get checkoutToPay => '应付';

  @override
  String checkoutPayCoins(int count) {
    return '用金币支付：$count';
  }

  @override
  String checkoutNoEsim(String name) {
    return '$name 的手机可能不支持 eSIM。';
  }

  @override
  String get checkoutLevelStep => '安装后等级进度 +1';

  @override
  String get checkoutTooCheap => '此 eSIM 金额过低，不计入等级和金币';

  @override
  String get errorNotFriends => '只能向好友赠送礼物。';

  @override
  String get errorFriendBlocked => '该用户已被拉黑。';

  @override
  String get errorFriendLimit => '好友数量已达上限。';

  @override
  String get errorGiftUnavailable => '此礼物不可用。';

  @override
  String get errorInsufficientCoins => 'Way Coin 不足。';

  @override
  String eventLevelUpBody(String name) {
    return '您现在是：$name。';
  }

  @override
  String eventTicket(String name) {
    return '新机票：$name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name 已安装您的礼物';
  }

  @override
  String eventCoinBalance(String coins) {
    return '您现在有 $coins。';
  }

  @override
  String get eventSeasonTitle => '新的一年，新的路线';

  @override
  String eventSeasonBody(int level) {
    return '上一年度您停在 $level 级。等级和奖励重新开始。';
  }

  @override
  String get eventSeasonKeep => '金币和机票保留。';

  @override
  String referralCoinsHero(String coins) {
    return '邀请好友得 $coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return '好友可得 $coins。对方首张 $price 及以上 eSIM 安装后，双方即可获得金币。';
  }

  @override
  String referralCoinsLimit(int count) {
    return '每年可获奖励的邀请数：$count';
  }

  @override
  String get scanQr => '扫描二维码';

  @override
  String get scanQrNoCamera => '无法使用相机。请在手机设置中允许，或输入 ID。';

  @override
  String get friendQrHint => '好友扫描此二维码即可添加您';

  @override
  String get photoTitle => '头像';

  @override
  String get photoVisible => '您的好友可以看到。';

  @override
  String get photoChoose => '选择照片';

  @override
  String get photoRemove => '移除照片';

  @override
  String get photoFailed => '无法打开照片，请换一张试试。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => '首頁';

  @override
  String get tabMyEsim => '我的 eSIM';

  @override
  String get tabProfile => '個人檔案';

  @override
  String greetingNamed(String name) {
    return '$name，你好！';
  }

  @override
  String get greeting => '你好！';

  @override
  String get signIn => '登入';

  @override
  String get searchHint => '你在哪裡需要 eSIM？';

  @override
  String get supportFabLabel => '客服';

  @override
  String get homeLocal => '單一國家';

  @override
  String get homeRegional => '區域';

  @override
  String priceFrom(String price) {
    return '$price 起';
  }

  @override
  String get myEsimTitle => '我的 eSIM';

  @override
  String get myEsimCurrent => '目前';

  @override
  String get myEsimArchive => '封存';

  @override
  String get myEsimEmptyTitle => '還沒有 eSIM';

  @override
  String get myEsimEmptyBody => '為你的旅程購買方案，只需幾分鐘。';

  @override
  String get buyEsim => '購買 eSIM';

  @override
  String get howEsimWorks => 'eSIM 如何運作';

  @override
  String get profileTitle => '個人檔案';

  @override
  String get profileGuestTitle => '登入以購買 eSIM';

  @override
  String get profileGuestBody => '購買紀錄、餘額和 eSIM 都會儲存在你的帳號中。';

  @override
  String get signUp => '註冊';

  @override
  String get settings => '設定';

  @override
  String get more => '更多';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsTheme => '主題';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get actionRetry => '重試';

  @override
  String get offlineBanner => '沒有連線';

  @override
  String get errorNetwork => '沒有網際網路連線。請檢查網路後再試一次。';

  @override
  String get errorTimeout => '要求逾時，請再試一次。';

  @override
  String get errorServer => '我們這邊發生問題，請稍後再試。';

  @override
  String get errorUnauthorized => '你的登入已過期，請重新登入。';

  @override
  String get signedOutOnDevice => '你已在此裝置上登出，請重新登入。';

  @override
  String get errorNotFound => '找不到你要的內容。';

  @override
  String get errorUnknown => '發生問題，請再試一次。';

  @override
  String get actionCopy => '複製';

  @override
  String get toastCopied => '已複製';

  @override
  String get actionContinue => '繼續';

  @override
  String get actionCancel => '取消';

  @override
  String get actionClose => '關閉';

  @override
  String get actionGotIt => '知道了';

  @override
  String get actionLater => '稍後';

  @override
  String get actionPasteCode => '貼上代碼';

  @override
  String get settingsGallery => '設計圖庫（偵錯）';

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
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => '無限';

  @override
  String dailyAllowance(String size) {
    return '每天 $size';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return '無限 · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個國家/地區',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => '什麼是 eSIM？';

  @override
  String get bannerEsimBody => '數位 SIM 卡：幾分鐘即可設定，無需實體卡';

  @override
  String get bannerEsimAction => '如何運作 →';

  @override
  String bannerInviteTitle(String reward) {
    return '邀請好友，獲得 $reward';
  }

  @override
  String get bannerInviteAction => '邀請 →';

  @override
  String get bannerTravelTitle => '每趟旅程都能上網';

  @override
  String get bannerTravelBody => '熱門目的地的當地方案';

  @override
  String get bannerTravelAction => '查看國家 →';

  @override
  String get catalogEmpty => '還沒有目的地';

  @override
  String get searchRecent => '最近搜尋';

  @override
  String get searchClear => '清除';

  @override
  String get searchCountries => '國家';

  @override
  String get searchRegions => '區域';

  @override
  String searchNoResults(String query) {
    return '找不到「$query」的結果';
  }

  @override
  String get searchNoResultsHint => '試試國家名稱或代碼，例如「土耳其」或「US」。';

  @override
  String get searchBack => '返回';

  @override
  String get compatSheetTitle => '我的手機支援 eSIM 嗎？';

  @override
  String get compatSheetIos =>
      'Waysim 無法自動確認這部 iPhone 的 eSIM 硬體。部分地區的機型使用兩張實體 SIM 卡，因此 eSIM 方案可能無法在這部手機上使用。';

  @override
  String get compatSheetAndroid => 'Waysim 無法確認此裝置是否支援 eSIM。購買方案前，請先查看製造商的規格。';

  @override
  String get compatUnverifiedRow => '尚未確認是否支援 eSIM';

  @override
  String get compatModelSupportedRow => 'iPhone 12 Pro 在大多數地區支援 eSIM';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro 機型 A2341、A2406 和 A2407 支援 eSIM。在中國大陸、香港和澳門販售的 A2408 使用兩張實體 SIM 卡。iOS 不會向 Waysim 提供此機型編號。';

  @override
  String get compatWarningTitle => '你的手機可能不支援 eSIM';

  @override
  String get compatWarningBody => '你仍可購買此方案，但 eSIM 無法在不支援 eSIM 的手機上使用。要繼續嗎？';

  @override
  String get actionContinueAnyway => '仍要繼續';

  @override
  String get packagesUnlimited => '無限';

  @override
  String get packagesLimited => '固定流量';

  @override
  String get packagesChoose => '選擇方案';

  @override
  String get esimActivatingNote =>
      '在部分國家，eSIM 要等你抵達且手機找到當地網路後才會啟用。在此之前，設定中可能會顯示「正在啟用…」。這是正常的：請勿刪除 eSIM。';

  @override
  String get packagesEmpty => '此類別沒有方案';

  @override
  String get packageDetailsLink => '方案詳細資訊';

  @override
  String buyFor(String price) {
    return '以 $price 購買';
  }

  @override
  String get purchaseDisclaimer => '下單即表示你確認裝置支援 eSIM，且未被電信業者鎖定。';

  @override
  String get oneTimePurchase => '一次性購買，無訂閱，也不會自動續約。';

  @override
  String get detailCoverage => '涵蓋範圍';

  @override
  String get detailData => '數據';

  @override
  String detailDataFull(String size) {
    return '$size 全速';
  }

  @override
  String detailDataUnlimited(String size) {
    return '無限，每天 $size 全速';
  }

  @override
  String get detailValidity => '有效期限';

  @override
  String get detailValidityNote => '自 eSIM 在目的地首次連上網路起計算';

  @override
  String get detailNetwork => '網路';

  @override
  String get detailHotspot => '個人熱點';

  @override
  String get detailTopUp => '加值';

  @override
  String get detailCalls => '通話與簡訊';

  @override
  String get detailInstall => '安裝';

  @override
  String get detailAvailable => '可用';

  @override
  String get detailUnavailable => '不可用';

  @override
  String get detailDataOnly => '僅限數據';

  @override
  String get detailCallsIncluded => '已包含';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天內',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => '涵蓋國家';

  @override
  String get confirmTitle => '確認購買';

  @override
  String get confirmPrice => '價格';

  @override
  String get confirmBalanceNow => '目前餘額';

  @override
  String get confirmBalanceAfter => '購買後餘額';

  @override
  String get confirmConsent => '我希望立即取得 eSIM，並了解安裝後無法取消購買。一次性購買，無訂閱，也不會自動續約。';

  @override
  String confirmPay(String price) {
    return '支付 $price';
  }

  @override
  String get insufficientTitle => '餘額不足';

  @override
  String insufficientBody(String missing) {
    return '購買此方案還需要 $missing。';
  }

  @override
  String insufficientAction(String amount) {
    return '加值 $amount';
  }

  @override
  String get orderPreparing => '正在準備你的 eSIM…';

  @override
  String get orderPreparingHint => '通常只需幾秒鐘。';

  @override
  String get orderSlow => '時間比平常久。eSIM 準備好後，我們會傳送通知。';

  @override
  String get orderFailedTitle => '無法完成訂單';

  @override
  String get orderFailedBody => '如果已扣款，款項已退回你的餘額。';

  @override
  String orderPriceChanged(String price) {
    return '價格已變更為 $price。請確認後再試一次。';
  }

  @override
  String get orderBackToPlans => '返回方案';

  @override
  String get actionGoToMyEsim => '前往「我的 eSIM」';

  @override
  String get esimReadyTitle => 'eSIM 已準備就緒！';

  @override
  String get esimReadyBody => '趁現在有 Wi-Fi 趕快安裝。方案天數要等你在目的地連線後才開始計算。';

  @override
  String get esimInstall => '安裝 eSIM';

  @override
  String get maintenanceBanner => '購買和加值已暫停。';

  @override
  String get errorMaintenance => '購買已暫停，請稍後再試。';

  @override
  String get errorPackageUnavailable => '此方案已不再提供。';

  @override
  String get errorOrderFailed => '無法完成訂單。如果已扣款，款項已退回你的餘額。';

  @override
  String get errorTooManyRequests => '要求次數過多，請稍候。';

  @override
  String get errorOtpDailyLimit => '此電子郵件今天的登入驗證碼已達上限，請明天再試。';

  @override
  String get errorAppCheckFailed => '我們無法驗證此應用程式。請更新 Waysim 或稍後再試。';

  @override
  String get errorBoundToOtherDevice => '此 eSIM 已綁定其他裝置。';

  @override
  String get agoJustNow => '剛剛';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分鐘前',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小時前',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => '餘額';

  @override
  String get statusProvisioning => '處理中';

  @override
  String get statusNotInstalled => '未安裝';

  @override
  String get statusInstalled => '已安裝';

  @override
  String get statusActive => '使用中';

  @override
  String get statusUsedUp => '已用完';

  @override
  String get statusExpired => '已過期';

  @override
  String get statusFailedRefunded => '失敗，已退款';

  @override
  String get myEsimArchiveEmpty => '封存中沒有內容';

  @override
  String esimLeftOf(String left, String total) {
    return '剩餘 $left，共 $total';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩餘 $count 天',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return '請於 $date 前安裝';
  }

  @override
  String get esimValidityFromFirst => '有效期限自首次連線起計算';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · $ago更新';
  }

  @override
  String esimUpdated(String ago) {
    return '$ago更新';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個國家/地區',
    );
    return '$name（$_temp0）';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => '安裝';

  @override
  String get howTitle => 'eSIM 如何運作';

  @override
  String get howStep1Title => '選擇方案';

  @override
  String get howStep1Body => '找到你的目的地，選擇需要的數據量和天數。';

  @override
  String get howStep2Title => '支付方案費用';

  @override
  String get howStep2Body => '用卡片或餘額付款，一鍵完成。';

  @override
  String get howStep3Title => '出發前安裝';

  @override
  String get howStep3Body => '趁有 Wi-Fi 時掃描 QR 碼或一鍵安裝。之後請勿刪除 eSIM。';

  @override
  String get howStep4Title => '抵達後開啟';

  @override
  String get howStep4Body => '將 Waysim eSIM 設為行動數據，並為它開啟數據漫遊。';

  @override
  String get esimDetailTitle => 'eSIM 詳細資訊';

  @override
  String get installOneTap => '一鍵安裝';

  @override
  String installOneTapNote(String date) {
    return '適用於 iOS 17.4 或以上版本的 iPhone · 請於 $date 前安裝';
  }

  @override
  String get installByQr => '使用 QR 碼安裝';

  @override
  String get installQrNote => '用你要帶去旅行的手機相機掃描 QR 碼：在另一部裝置上開啟此畫面，或將 QR 碼列印出來。';

  @override
  String get installQrRetryNote =>
      '如果安裝失敗但沒有顯示代碼無效，請等 5 分鐘再試一次。如果代碼已失效，請聯絡客服更換。';

  @override
  String get installArrivalNote => '當你抵達目的地且手機找到當地網路時，eSIM 就會連線。';

  @override
  String get installStuckNote =>
      '安裝停在「正在連線」？請關閉並查看設定 → 行動服務。如果 eSIM 已在那裡，請勿刪除。如果 iPhone 顯示代碼已失效，請勿重試該代碼，並聯絡客服更換。';

  @override
  String get installAlreadyIssued =>
      '此 eSIM 已標示為已安裝或使用中。請查看設定 → 行動服務。如果找不到，代碼可能已被使用，請聯絡客服更換。請勿刪除手機上已有的 eSIM。';

  @override
  String get installLinkFailed => '無法開啟安裝程式。請使用下方的 QR 碼或手動安裝。';

  @override
  String get installManual => '手動安裝';

  @override
  String get esimSmdp => 'SM-DP+ 位址';

  @override
  String get esimActivationCode => '啟用碼';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => '完整啟用碼';

  @override
  String get esimFullActivationCodeHint =>
      '在 Samsung/Android 上，選擇新增 eSIM → 掃描 QR 碼 → 手動輸入啟用碼，然後貼上上方以 LPA:1\$ 開頭的完整代碼。選單名稱可能因手機而異。';

  @override
  String get installManualIosHint =>
      '在 iPhone 上，開啟設定 → 行動服務 → 加入 eSIM → 使用 QR 碼 → 手動輸入詳細資訊。貼上上方的 SM-DP+ 位址和啟用碼，確認碼請留空。';

  @override
  String get esimKeepWarning => '方案有效期間，請勿從手機刪除 eSIM。你只能在同一部手機上重新安裝。';

  @override
  String get esimRoamingWarning => '為避免原電信業者收取漫遊費，請關閉主要 SIM 卡的數據漫遊。';

  @override
  String get instructionsTitle => '說明';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => '連接 Wi-Fi。';

  @override
  String get iosStep2 => '開啟設定 → 行動服務 → 加入 eSIM。';

  @override
  String get iosStep3 => '選擇「使用 QR 碼」或「手動輸入詳細資訊」。';

  @override
  String get iosStep4 => '將門號命名為「Waysim」。通話和 iMessage 請繼續使用主要號碼。';

  @override
  String get iosStep5 => '抵達後，開啟 Waysim 門號和數據漫遊，並將它設為行動數據。';

  @override
  String get androidStep1 => '連接 Wi-Fi。';

  @override
  String get androidStep2 => '在設定中找到 SIM 卡管理員或 SIM 卡，然後選擇新增 eSIM（選單名稱因手機而異）。';

  @override
  String get androidStep3 => '選擇「掃描 QR 碼」。如果無法掃描，請點選掃描器下方的手動輸入，並貼上上方的完整啟用碼。';

  @override
  String get androidStep4 => '將門號命名為「Waysim」，通話請繼續使用主要 SIM 卡。';

  @override
  String get androidStep5 => '抵達後，開啟 Waysim 門號和數據漫遊，並用它使用行動數據。';

  @override
  String get usageTitle => '數據用量';

  @override
  String get usageUnlimitedNote => '無限方案：用量由電信業者顯示';

  @override
  String get topUpPackage => '為方案加值';

  @override
  String get topUpPlansTitle => '新增數據';

  @override
  String get topUpPlansSubtitle => '選擇要加到此 eSIM 的方案';

  @override
  String get topUpPlansEmpty => '此 eSIM 沒有可加購的方案。';

  @override
  String get topUpAddedTitle => '已新增方案';

  @override
  String get topUpAddedBody => '新的數據和天數已加到你的 eSIM。';

  @override
  String get loginTitle => '登入或註冊';

  @override
  String get loginBody => '我們會將 6 位數驗證碼寄到你的電子郵件，無需密碼。';

  @override
  String get emailLabel => '電子郵件';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get demoAccounts => '測試帳號';

  @override
  String get demoNewAccount => '新帳號';

  @override
  String get demoExistingAccount => '有紀錄的帳號';

  @override
  String demoCodeHint(String code) {
    return '測試驗證碼：$code（不會寄送電子郵件）';
  }

  @override
  String get inviteLabel => '邀請碼（選填）';

  @override
  String get termsConsent => '我已年滿 18 歲並接受使用條款。我們如何處理資料，請參閱隱私權政策。';

  @override
  String get termsConsentStart => '我已年滿 18 歲並接受';

  @override
  String get termsOfUseLink => '使用條款';

  @override
  String get termsConsentMiddle => '。我們如何處理資料，請參閱';

  @override
  String get privacyPolicyLink => '隱私權政策';

  @override
  String get termsConsentEnd => '。';

  @override
  String get loginErrorEmail => '請輸入有效的電子郵件地址';

  @override
  String get loginErrorTerms => '請接受條款以繼續';

  @override
  String get codeTitle => '輸入驗證碼';

  @override
  String get codeInstructions => '請輸入 6 位數驗證碼以繼續。';

  @override
  String get codeLabel => '電子郵件中的驗證碼';

  @override
  String resendIn(String time) {
    return '$time 後可重新傳送';
  }

  @override
  String get resendNow => '重新傳送';

  @override
  String get changeEmail => '變更電子郵件';

  @override
  String get checkSpam => '沒收到郵件？請查看垃圾郵件匣。';

  @override
  String get codeErrorWrong => '驗證碼錯誤，請再試一次。';

  @override
  String get codeErrorExpired => '此驗證碼已過期，請重新取得。';

  @override
  String get codeErrorTooMany => '嘗試次數過多，請稍後再試。';

  @override
  String get nameTitle => '我們該怎麼稱呼你？';

  @override
  String get nameBody => '選填：我們會用來跟你打招呼。';

  @override
  String get nameHint => '你的名字';

  @override
  String get actionSkip => '略過';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => '加值';

  @override
  String get orders => '訂單';

  @override
  String get inviteFriends => '邀請好友';

  @override
  String get myDevices => '我的裝置';

  @override
  String get deleteAccount => '刪除帳號';

  @override
  String get signOut => '登出';

  @override
  String get signOutConfirmTitle => '要登出嗎？';

  @override
  String get signOutConfirmBody => '確定要登出你的帳號嗎？';

  @override
  String get settingsNotifications => '通知';

  @override
  String get notifEsimTitle => '通知';

  @override
  String get notifEsimBody => 'eSIM 狀態、餘額和數據用量';

  @override
  String get notifNewsTitle => '最新消息與優惠';

  @override
  String get notifNewsBody => '折扣和新增國家';

  @override
  String aboutVersion(String version, String build) {
    return '版本 $version（$build）';
  }

  @override
  String get aboutTagline => '旅行專用行動網路';

  @override
  String get aboutApp => '關於應用程式';

  @override
  String get devicesTitle => '我的裝置';

  @override
  String get devicesNote => '管理已登入你帳號的裝置。';

  @override
  String get deviceRemove => '移除裝置';

  @override
  String get deviceRemoveTitle => '要移除此裝置嗎？';

  @override
  String deviceRemoveBody(String device) {
    return '要在 $device 上登出 Waysim 嗎？你可以在該裝置上重新登入。';
  }

  @override
  String get deviceRemoved => '已移除裝置。';

  @override
  String get deviceThis => '此裝置';

  @override
  String deviceLastSeen(String ago) {
    return '上次使用：$ago';
  }

  @override
  String get deleteTitle => '刪除帳號';

  @override
  String get deleteWarnTitle => '此操作無法復原';

  @override
  String deleteBullet1(String balance) {
    return '你的餘額（$balance）和獎金將會消失。';
  }

  @override
  String get deleteBullet2 => '尚未安裝的方案將被取消，且不予退款。';

  @override
  String get deleteBullet3 => '已安裝的 eSIM 可繼續使用至方案結束。';

  @override
  String get deleteBullet4 => '個人資料會在 30 天內匿名化。付款紀錄會依法律規定的期限保存。';

  @override
  String get deleteRefundNote => '想退還未使用的加值嗎？請在刪除前聯絡客服。';

  @override
  String get deleteSupportLink => '聯絡客服';

  @override
  String deleteCodeBody(String email) {
    return '請輸入我們寄到 $email 的 6 位數驗證碼以確認。';
  }

  @override
  String get deleteConfirm => '刪除我的帳號';

  @override
  String get deleteDone => '帳號已刪除';

  @override
  String get topUpTitle => '餘額加值';

  @override
  String get topUpCurrentBalance => '目前餘額';

  @override
  String get topUpChooseAmount => '選擇金額';

  @override
  String topUpAmountInvalid(String min, String max) {
    return '請輸入 $min 至 $max 的金額';
  }

  @override
  String get topUpMethod => '付款方式';

  @override
  String get topUpNote => '餘額只能用於購買 eSIM 方案，無法提領。未使用的加值可依退款政策退款。付款服務可能會收取手續費。';

  @override
  String topUpButton(String amount) {
    return '加值 $amount';
  }

  @override
  String get contactsTitle => '聯絡我們';

  @override
  String get topUpDoneTitle => '餘額加值成功';

  @override
  String topUpDoneBody(String amount) {
    return '已將 $amount 加到你的餘額。';
  }

  @override
  String get actionDone => '完成';

  @override
  String get topUpExpiredTitle => '付款已過期';

  @override
  String get topUpExpiredBody => '這筆付款未完成，請重新開始付款。';

  @override
  String get actionTryAgain => '再試一次';

  @override
  String get ordersTitle => '訂單';

  @override
  String get ordersTabPurchases => '購買';

  @override
  String get ordersTabTopUps => '加值';

  @override
  String get ordersTabActivity => '動態';

  @override
  String get ordersEmptyPurchases => '還沒有購買紀錄';

  @override
  String get ordersEmptyTopUps => '還沒有加值紀錄';

  @override
  String get ordersEmptyActivity => '還沒有餘額動態';

  @override
  String get paymentDetailTitle => '付款詳細資訊';

  @override
  String get paymentDetailTransaction => '交易詳細資訊';

  @override
  String get orderDetailTitle => '訂單詳細資訊';

  @override
  String get activityDetailTitle => '動態詳細資訊';

  @override
  String get detailOrderNumber => '訂單編號';

  @override
  String get detailStatus => '狀態';

  @override
  String get detailPackage => '方案';

  @override
  String get detailFailureReason => '失敗原因';

  @override
  String get detailCompletedAt => '完成時間';

  @override
  String get detailEsimId => 'eSIM ID';

  @override
  String get detailOrderId => '訂單 ID';

  @override
  String get detailViewEsim => '查看 eSIM';

  @override
  String get detailType => '類型';

  @override
  String get detailNote => '備註';

  @override
  String get detailBalanceAfter => '之後的餘額';

  @override
  String get detailReference => '相關紀錄';

  @override
  String get detailEntryId => '動態 ID';

  @override
  String get detailViewReference => '查看相關詳細資訊';

  @override
  String get paymentDetailTopUpAmount => '加值金額';

  @override
  String get paymentDetailNumber => '付款編號';

  @override
  String get paymentDetailDate => '建立時間';

  @override
  String get paymentDetailCredited => '已加到餘額';

  @override
  String get paymentDetailCreditedAt => '入帳時間';

  @override
  String get paymentDetailId => '付款 ID';

  @override
  String get paymentDetailReview => '這筆付款需要人工審核後才能更新餘額。';

  @override
  String orderNumberDate(String number, String date) {
    return '訂單 $number · $date';
  }

  @override
  String get orderCompleted => '已完成';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return '方案加值 · $place +$plan';
  }

  @override
  String get referralTitle => '邀請好友';

  @override
  String referralHeroTitle(String reward) {
    return '每邀請一位好友獲得 $reward';
  }

  @override
  String referralHeroBody(String reward) {
    return '好友用你的邀請碼註冊，你的餘額就會增加 $reward。';
  }

  @override
  String get referralYourCode => '你的邀請碼';

  @override
  String get referralShare => '分享邀請';

  @override
  String referralShareText(String code) {
    return '即將出遊？來看看 Waysim 的 eSIM 方案。註冊時請使用我的邀請碼：\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return '即將出遊？來看看 Waysim 的 eSIM 方案。透過我的邀請連結註冊：\n$link\n\n邀請碼：$code';
  }

  @override
  String get referralStatInvited => '已邀請';

  @override
  String get referralStatCredited => '已入帳';

  @override
  String get referralStatPending => '審核中';

  @override
  String get referralStatRejected => '已拒絕';

  @override
  String get referralRulesTitle => '規則';

  @override
  String get referralRule1 => '獎金只能用於購買 eSIM 方案，無法提領。';

  @override
  String get referralRule2 => '僅限 Waysim 新用戶，每部裝置一次獎金。';

  @override
  String get referralRule3 => '每月最多 10 次獎金。';

  @override
  String get referralRule4 => '邀請會自動審核。自我邀請和假帳號將被拒絕。';

  @override
  String get referralRule5 => '獎金金額在好友註冊時確定。';

  @override
  String get referralFullTerms => '完整條款';

  @override
  String get referralYourInvites => '你的邀請';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward 已入帳';
  }

  @override
  String referralInviteSignedUp(String date) {
    return '註冊日期：$date';
  }

  @override
  String get referralEmpty => '還沒有邀請';

  @override
  String get supportSheetTitle => '需要什麼協助？';

  @override
  String get supportAiTitle => '線上 AI 聊天';

  @override
  String get supportAiBody => '全天候即時回覆';

  @override
  String get supportMailTitle => '寫信給我們';

  @override
  String get supportMailBody => '專人會以電子郵件回覆';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — 諮詢，ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return '請在此描述你的問題。\n\n— 技術資訊 —\nID: $id\n應用程式: $app\n系統: $system';
  }

  @override
  String supportMailFallback(String email) {
    return '找不到郵件應用程式。我們的地址是 $email。';
  }

  @override
  String get actionCopyAddress => '複製地址';

  @override
  String get chatTitle => 'Waysim 助理';

  @override
  String get chatBadge => '由 AI 提供';

  @override
  String get chatDisclaimer => 'AI 可能會出錯。它看不到你的付款，也無法變更你的餘額。請勿傳送密碼或卡片資料。';

  @override
  String get chatGreeting => '你好！我是 Waysim AI 助理。歡迎詢問如何選擇方案、安裝 eSIM 或在國外連線。';

  @override
  String get chatChipInstall => '如何安裝 eSIM？';

  @override
  String get chatChipChoose => '我該選哪個方案？';

  @override
  String get chatChipNetwork => '我的 eSIM 無法連線';

  @override
  String get chatNotHelped => '沒有幫助？';

  @override
  String get chatContactHuman => '聯絡客服';

  @override
  String get chatInputHint => '輸入訊息';

  @override
  String get chatHistoryNote => '聊天紀錄會保留 30 天';

  @override
  String get updateRequiredTitle => '請更新應用程式';

  @override
  String get updateRequiredBody => '此版本已不再支援。請更新 Waysim 以繼續購買和使用 eSIM。';

  @override
  String get updateRequiredAction => '更新';

  @override
  String get integrityWarningTitle => '此裝置無法獲得邀請獎金';

  @override
  String get integrityWarningBody => '你的手機似乎經過修改（root、越獄或模擬器）。其他功能都可正常使用。';

  @override
  String get noConnectionTitle => '你已離線';

  @override
  String get noConnectionBody =>
      'Waysim 需要網際網路才能載入方案和你的 eSIM。請檢查 Wi‑Fi 或行動數據後再試一次。';

  @override
  String get noConnectionWaiting => '正在等待連線…';

  @override
  String get noConnectionContinue => '離線繼續';

  @override
  String get statusSuspended => '已暫停';

  @override
  String get statusCancelled => '已取消';

  @override
  String get statusRevoked => '已撤銷';

  @override
  String get statusFailed => '失敗';

  @override
  String get paymentReview => '付款審核中';

  @override
  String get paymentPending => '待處理';

  @override
  String get supportTeam => '客服團隊';

  @override
  String get supportLiveDisclaimer => '你的訊息會傳送給 Waysim 客服團隊。';

  @override
  String get supportLiveGreeting => '請傳送關於 Waysim 或 eSIM 的問題給我們。';

  @override
  String get inviteCodeInvalid => '邀請碼無效，請確認後再試一次。';

  @override
  String get paymentFailed => '付款未完成';

  @override
  String get paymentFailedBody => '這筆付款未完成。如果已扣款，請聯絡客服。';

  @override
  String get activationOnInstall => '自安裝 eSIM 起計算。';

  @override
  String get notifPromptTitle => '允許通知，享受最佳 Waysim 體驗';

  @override
  String get notifPromptBody => '接收數據不足等提醒。我們偶爾也會傳送優惠，你可以隨時在個人檔案中變更通知偏好設定。';

  @override
  String get notifPromptLater => '以後再說';

  @override
  String get notifPromptEnable => '開啟';

  @override
  String get compatNoRow => '你的裝置不支援 eSIM';

  @override
  String get compatNoSheetTitle => '檢查你的裝置';

  @override
  String get compatNoBody => '你可能無法在此裝置上使用 Waysim。';

  @override
  String get compatNoOtherLead => '如果你是為其他裝置購買，';

  @override
  String get compatNoOtherBold => '請確認它支援 eSIM，且未被電信業者或網路鎖定。';

  @override
  String get compatYesRow => '你的裝置支援 eSIM';

  @override
  String get compatYesLead => '太好了！如果你的裝置是透過電信業者取得，';

  @override
  String get compatYesBold => '請確認它未被電信業者或網路鎖定。';

  @override
  String get compatLockTitle => '如何檢查裝置是否被電信業者或網路鎖定';

  @override
  String get compatLockIos =>
      '開啟設定 → 一般 → 關於本機。「電信業者鎖定」應顯示「無 SIM 卡限制」。電信業者鎖定可能會導致旅遊 eSIM 無法使用。';

  @override
  String get compatLockAndroid =>
      '開啟裝置設定，尋找 SIM 卡、電信業者或網路鎖定（例如設定 → 連接 → SIM 卡管理員）。如果沒有顯示鎖定或限制，就沒問題了！';

  @override
  String get compatLockTip => '如果顯示鎖定或限制，你可能需要聯絡電信業者。';

  @override
  String get compatNoCheckDevices => '查看支援的裝置';

  @override
  String get installTroubleTitle => '無法安裝？';

  @override
  String get installTroubleStep1 => '使用穩定的 Wi-Fi 並關閉 VPN。';

  @override
  String get installTroubleStep2 =>
      '請先查看設定 → 行動服務。如果 eSIM 已在那裡，請勿刪除。如果沒有，也沒出現代碼無效的錯誤，請重新啟動手機後再試一次。';

  @override
  String get installTroubleStepResetIos =>
      '僅在 Wi-Fi 或行動數據本身無法使用時：設定 → 一般 → 移轉或重置 iPhone → 重置 → 重置網路設定。這會移除已儲存的 Wi-Fi 密碼，但無法修復無效的 eSIM 代碼。';

  @override
  String get installTroubleStepResetAndroid =>
      '僅在 Wi-Fi 或行動數據本身無法使用時：設定 → 系統 → 重設選項 → 重設 Wi-Fi、行動網路和藍牙。這會移除已儲存的 Wi-Fi 密碼，但無法修復無效的 eSIM 代碼。';

  @override
  String get installTroubleStep4 =>
      '如果手機顯示代碼已失效，請勿重試相同的 QR 碼或手動代碼。請聯絡客服更換；請勿刪除手機上已有的 eSIM。';

  @override
  String get installTroubleStep5 => '還是不行？請從應用程式聯絡客服。';

  @override
  String installStuckTitle(int minutes) {
    return '已安裝 $minutes 分鐘';
  }

  @override
  String get installStuckBody =>
      '請關閉安裝程式並查看設定 → 行動服務。如果手機顯示代碼已失效，請聯絡客服更換。重置網路設定不會更新代碼。';

  @override
  String get installStuckRestart => '重新計時';

  @override
  String get installCancelledByProvider => '此 eSIM 已標示為取消。重置網路設定無法恢復代碼，請聯絡客服。';

  @override
  String get installNetworkResetGuide => '網路重置步驟';

  @override
  String get installNetworkResetWarning =>
      '重置網路設定不會刪除已儲存的 eSIM。它會移除 Wi-Fi 密碼，並重置行動服務、VPN 和 APN 設定，因此連線可能會暫時中斷。請勿選擇刪除所有 eSIM。';

  @override
  String get installNetworkResetSettingsHint =>
      '在 iPhone 上會開啟 Waysim 設定。請點選左上角的設定，然後前往一般 → 移轉或重置 iPhone → 重置 → 重置網路設定。';

  @override
  String get installResetStep1 => '開啟 iPhone 的設定 App';

  @override
  String get installResetStep2 => '一般';

  @override
  String get installResetStep3 => '移轉或重置 iPhone';

  @override
  String get installResetStep4 => '重置';

  @override
  String get installResetStep5 => '重置網路設定';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody => 'eSIM 安裝好了嗎？如果卡住了，請開啟應用程式查看解決步驟。';

  @override
  String get installOpenSettings => '開啟設定';

  @override
  String get installOpenSettingsHint => '開啟手機的設定。';

  @override
  String get cardWaitingTitle => '正在確認你的付款';

  @override
  String get cardWaitingBody => '通常只需幾秒鐘，畫面會自動更新。';

  @override
  String get cardProcessingTitle => '付款處理中';

  @override
  String get cardProcessingBody => '時間比平常久。你可以關閉此畫面，付款完成後我們會傳送通知。';

  @override
  String get cardFailedBody => '付款未成功。請再試一次或使用其他卡片。';

  @override
  String get cardOnBalanceBody => '我們無法完成訂單，因此已將付款加到你的餘額。請重新選擇方案並用餘額付款。';

  @override
  String get paymentRefunded => '已退款';

  @override
  String get paymentCardRefund => '退款至卡片';

  @override
  String get paymentOrderTitle => '購買 eSIM';

  @override
  String get orderTopUpTitle => '餘額加值';

  @override
  String get onboardingLandedTitle => '您已落地，\n網路卻沒有。';

  @override
  String get onboardingLandedBody => '地圖載入不了，叫不到車，機場 Wi-Fi 又要求註冊。';

  @override
  String get onboardingLandedAction => '太熟悉了，怎麼辦？';

  @override
  String get onboardingWhereTitle => '想去哪裡？';

  @override
  String get onboardingWhereBody => '覆蓋 200 多個國家和地區。輕點幾下，選好目的地和方案。';

  @override
  String get onboardingEsimTitle => '無需實體卡，\n無需取卡針。';

  @override
  String get onboardingEsimBody => '在應用程式內幾分鐘即可安裝 eSIM。建議在家連接 Wi-Fi 時安裝。';

  @override
  String get onboardingOnlineTitle => '一落地，\n就在線上';

  @override
  String get onboardingOnlineBody => '開啟 Waysim eSIM，地圖、聊天和叫車立即可用。';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '出發';

  @override
  String topUpStorePrice(String price) {
    return '需支付 $price';
  }

  @override
  String get topUpUnavailable => '暫時無法儲值，請稍後再試。';

  @override
  String get achievements => '成就';

  @override
  String get friends => '好友';

  @override
  String get myTickets => '我的機票';

  @override
  String levelLabel(int level) {
    return '等級 $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚金幣',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return '您的年度將於 $date 結束，剩餘 $days。之後等級重新開始。';
  }

  @override
  String levelToNext(int level, int count) {
    return '升至 $level 級還需 eSIM：$count';
  }

  @override
  String get levelTop => '您已走完全部路線';

  @override
  String levelNeed(int count) {
    return '需安裝的 eSIM：$count';
  }

  @override
  String get levelsTitle => '等級';

  @override
  String get ticketsEmpty => '安裝 eSIM 後會獲得一張機票。機票永不歸零。';

  @override
  String get allTickets => '全部機票';

  @override
  String get statTrips => '行程';

  @override
  String get statData => '流量';

  @override
  String get statDays => '上網天數';

  @override
  String get rulesTitle => '計入規則';

  @override
  String ruleLevel(String price) {
    return '以現金購買並安裝的 $price 以上 eSIM 會計入等級。';
  }

  @override
  String ruleGift(String price, String coins) {
    return '好友安裝您贈送的 $price 以上禮物後：$coins。';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return '受邀好友使用首張 $price 以上 eSIM 後：您得 $inviter，好友得 $invitee。每年可獲獎勵的邀請數：$count。';
  }

  @override
  String ruleCountry(String price, String coins) {
    return '達到最高等級後，新國家的 $price 以上 eSIM 可得 $coins。每個國家每年一次。';
  }

  @override
  String ruleCoins(String price) {
    return '1 枚金幣 = $price。金幣僅可用於 eSIM，不可提領或轉贈。';
  }

  @override
  String get ruleOrder => '使用金幣支付的訂單不計入等級，也不會獲得新金幣。';

  @override
  String get ruleRefund => '退款時，已花費的金幣會退還，該 eSIM 獲得的獎勵將收回。';

  @override
  String get ruleReset => '等級每年重新開始。金幣和機票保留。';

  @override
  String get coinHistory => '紀錄';

  @override
  String get coinHistoryEmpty => '尚無金幣';

  @override
  String get coinSpend => '用於購買 eSIM';

  @override
  String get coinKindLevel => '新等級';

  @override
  String get coinKindGift => '禮物已安裝';

  @override
  String get coinKindReferral => '邀請';

  @override
  String get coinKindCountry => '新國家';

  @override
  String get coinKindSpend => '金幣支付';

  @override
  String get coinKindReturn => '金幣退還';

  @override
  String get coinKindClawback => '獎勵收回';

  @override
  String get coinKindAdjustment => '調整';

  @override
  String get yourFriendId => '您的好友 ID';

  @override
  String get addFriend => '新增好友';

  @override
  String get friendIdHint => '請輸入好友的 ID，它顯示在對方個人檔案上方。';

  @override
  String get friendIdField => '好友 ID';

  @override
  String get actionFind => '尋找';

  @override
  String get friendNotFound => '沒有這個 ID，請檢查後重試。';

  @override
  String get sendRequest => '傳送邀請';

  @override
  String get requestSent => '邀請已傳送';

  @override
  String get friendRequestIncoming => '想加您為好友';

  @override
  String get alreadyFriends => '你們已經是好友';

  @override
  String get thisIsYou => '這是您自己的 ID';

  @override
  String get actionAccept => '接受';

  @override
  String get actionDecline => '拒絕';

  @override
  String get actionCancelRequest => '取消邀請';

  @override
  String get friendsEmptyTitle => '結伴出遊';

  @override
  String get friendsEmptyBody => '透過 ID 新增好友，查看對方等級，並贈送 eSIM。';

  @override
  String get friendRemove => '刪除好友';

  @override
  String get friendBlock => '封鎖';

  @override
  String get friendUnblock => '解除封鎖';

  @override
  String friendRemoveBody(String name) {
    return '$name 將從您的好友中移除。';
  }

  @override
  String friendBlockBody(String name) {
    return '$name 將無法向您傳送邀請或禮物。';
  }

  @override
  String get blockedTitle => '封鎖名單';

  @override
  String get blockedEmpty => '您沒有封鎖任何人';

  @override
  String get giveEsim => '贈送 eSIM';

  @override
  String get myGifts => '我的禮物';

  @override
  String get giftsSent => '已送出';

  @override
  String get giftsReceived => '已收到';

  @override
  String get giftsEmpty => '尚無禮物';

  @override
  String giftTo(String name) {
    return '送給 $name';
  }

  @override
  String giftFrom(String name) {
    return '來自 $name 的禮物';
  }

  @override
  String get giftStatusPending => '待安裝';

  @override
  String giftSentYou(String name) {
    return '$name 送您一份禮物';
  }

  @override
  String get giftOpen => '打開禮物';

  @override
  String get giftDaysStart => '天數從您在當地連線時開始計算。';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$name 安裝後獲得 $coins';
  }

  @override
  String get giftOnTheWay => '禮物已在路上';

  @override
  String giftNotified(String name) {
    return '$name 剛剛收到通知。';
  }

  @override
  String giftSentTo(String name) {
    return '送給 $name 的禮物已送出';
  }

  @override
  String get someFriend => '好友';

  @override
  String get checkoutForFriend => '這張 eSIM 送給好友';

  @override
  String get checkoutOneMore => '再送好友一張';

  @override
  String get checkoutChooseFriend => '選擇好友';

  @override
  String get checkoutNoFriends => '請先新增好友，再贈送禮物。';

  @override
  String giftPaper(int number) {
    return '包裝紙 $number';
  }

  @override
  String get giftMessage => '附上留言';

  @override
  String checkoutUseCoins(int count) {
    return '使用金幣：$count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return '可折抵 $price 中的 $value';
  }

  @override
  String get checkoutYourEsim => '您的 eSIM';

  @override
  String checkoutGiftLine(String name) {
    return '送給 $name 的禮物';
  }

  @override
  String get checkoutToPay => '應付';

  @override
  String checkoutPayCoins(int count) {
    return '用金幣支付：$count';
  }

  @override
  String checkoutNoEsim(String name) {
    return '$name 的手機可能不支援 eSIM。';
  }

  @override
  String get checkoutLevelStep => '安裝後等級進度 +1';

  @override
  String get checkoutTooCheap => '此 eSIM 金額過低，不計入等級和金幣';

  @override
  String get errorNotFriends => '只能贈送禮物給好友。';

  @override
  String get errorFriendBlocked => '該使用者已被封鎖。';

  @override
  String get errorFriendLimit => '好友人數已達上限。';

  @override
  String get errorGiftUnavailable => '此禮物無法使用。';

  @override
  String get errorInsufficientCoins => 'Way Coin 不足。';

  @override
  String eventLevelUpBody(String name) {
    return '您現在是：$name。';
  }

  @override
  String eventTicket(String name) {
    return '新機票：$name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name 已安裝您的禮物';
  }

  @override
  String eventCoinBalance(String coins) {
    return '您現在有 $coins。';
  }

  @override
  String get eventSeasonTitle => '新的一年，新的路線';

  @override
  String eventSeasonBody(int level) {
    return '上一年度您停在 $level 級。等級和獎勵重新開始。';
  }

  @override
  String get eventSeasonKeep => '金幣和機票保留。';

  @override
  String referralCoinsHero(String coins) {
    return '邀請好友得 $coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return '好友可得 $coins。對方首張 $price 以上 eSIM 安裝後，雙方即可獲得金幣。';
  }

  @override
  String referralCoinsLimit(int count) {
    return '每年可獲獎勵的邀請數：$count';
  }

  @override
  String get scanQr => '掃描 QR 碼';

  @override
  String get scanQrNoCamera => '無法使用相機。請在手機設定中允許，或輸入 ID。';

  @override
  String get friendQrHint => '好友掃描此 QR 碼即可新增您';

  @override
  String get photoTitle => '大頭貼照';

  @override
  String get photoVisible => '您的好友可以看到。';

  @override
  String get photoChoose => '選擇照片';

  @override
  String get photoRemove => '移除照片';

  @override
  String get photoFailed => '無法開啟照片，請換一張試試。';
}
