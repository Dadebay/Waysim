// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'ホーム';

  @override
  String get tabMyEsim => 'マイeSIM';

  @override
  String get tabProfile => 'プロフィール';

  @override
  String greetingNamed(String name) {
    return 'こんにちは、$nameさん！';
  }

  @override
  String get greeting => 'こんにちは！';

  @override
  String get signIn => 'ログイン';

  @override
  String get searchHint => 'どこでeSIMを使いますか？';

  @override
  String get supportFabLabel => 'サポート';

  @override
  String get homeLocal => '国別';

  @override
  String get homeRegional => '地域別';

  @override
  String priceFrom(String price) {
    return '$priceから';
  }

  @override
  String get myEsimTitle => 'マイeSIM';

  @override
  String get myEsimCurrent => '利用中';

  @override
  String get myEsimArchive => 'アーカイブ';

  @override
  String get myEsimEmptyTitle => 'eSIMはまだありません';

  @override
  String get myEsimEmptyBody => '旅行用のプランを購入しましょう。数分で完了します。';

  @override
  String get buyEsim => 'eSIMを購入';

  @override
  String get howEsimWorks => 'eSIMの仕組み';

  @override
  String get profileTitle => 'プロフィール';

  @override
  String get profileGuestTitle => 'ログインしてeSIMを購入';

  @override
  String get profileGuestBody => '購入履歴、残高、eSIMはアカウントに保存されます。';

  @override
  String get signUp => '新規登録';

  @override
  String get settings => '設定';

  @override
  String get more => 'その他';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get actionRetry => '再試行';

  @override
  String get offlineBanner => '接続なし';

  @override
  String get errorNetwork => 'インターネットに接続されていません。ネットワークを確認して、もう一度お試しください。';

  @override
  String get errorTimeout => 'リクエストがタイムアウトしました。もう一度お試しください。';

  @override
  String get errorServer => 'サーバーで問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get errorUnauthorized => 'セッションの有効期限が切れました。もう一度ログインしてください。';

  @override
  String get signedOutOnDevice => 'このデバイスからログアウトされました。もう一度ログインしてください。';

  @override
  String get errorNotFound => 'お探しのものが見つかりませんでした。';

  @override
  String get errorUnknown => '問題が発生しました。もう一度お試しください。';

  @override
  String get actionCopy => 'コピー';

  @override
  String get toastCopied => 'コピーしました';

  @override
  String get actionContinue => '続ける';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionClose => '閉じる';

  @override
  String get actionGotIt => '了解';

  @override
  String get actionLater => '後で';

  @override
  String get actionPasteCode => 'コードを貼り付け';

  @override
  String get settingsGallery => 'デザインギャラリー（デバッグ）';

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
      other: '$count日間',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => '無制限';

  @override
  String dailyAllowance(String size) {
    return '1日$size';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return '無制限・$daily・$days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか国',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'eSIMとは？';

  @override
  String get bannerEsimBody => 'デジタルのSIMカード。数分で設定でき、カードは不要です';

  @override
  String get bannerEsimAction => '仕組みを見る →';

  @override
  String bannerInviteTitle(String reward) {
    return '友達を招待して$rewardを獲得';
  }

  @override
  String get bannerInviteAction => '招待する →';

  @override
  String get bannerTravelTitle => 'どの旅でもオンライン';

  @override
  String get bannerTravelBody => '人気の旅行先の現地プラン';

  @override
  String get bannerTravelAction => '国を見る →';

  @override
  String get catalogEmpty => '行き先はまだありません';

  @override
  String get searchRecent => '最近の検索';

  @override
  String get searchClear => '消去';

  @override
  String get searchCountries => '国';

  @override
  String get searchRegions => '地域';

  @override
  String searchNoResults(String query) {
    return '「$query」に一致する結果はありません';
  }

  @override
  String get searchNoResultsHint => '「トルコ」や「US」など、国名または国コードでお試しください。';

  @override
  String get searchBack => '戻る';

  @override
  String get compatSheetTitle => '自分のスマホはeSIMに対応していますか？';

  @override
  String get compatSheetIos =>
      'WaysimではこのiPhoneのeSIMハードウェアを自動で確認できません。一部の地域モデルは物理SIMを2枚使うため、eSIMプランが使えない場合があります。';

  @override
  String get compatSheetAndroid =>
      'このデバイスでeSIMが使えるか確認できませんでした。プランを購入する前にメーカーの仕様をご確認ください。';

  @override
  String get compatUnverifiedRow => 'eSIM対応は未確認です';

  @override
  String get compatModelSupportedRow => 'iPhone 12 Proはほとんどの地域でeSIMに対応しています';

  @override
  String get compat12ProSheet =>
      'iPhone 12 ProのモデルA2341、A2406、A2407はeSIMに対応しています。中国本土、香港、マカオで販売されているA2408は物理SIMを2枚使います。iOSはこのモデル番号をWaysimに伝えません。';

  @override
  String get compatWarningTitle => 'お使いのスマホはeSIMに対応していない可能性があります';

  @override
  String get compatWarningBody => 'プランの購入はできますが、eSIM非対応のスマホではeSIMは使えません。続けますか？';

  @override
  String get actionContinueAnyway => 'このまま続ける';

  @override
  String get packagesUnlimited => '無制限';

  @override
  String get packagesLimited => '容量制';

  @override
  String get packagesChoose => 'プランを選択';

  @override
  String get esimActivatingNote =>
      '一部の国では、到着後にスマホが現地のネットワークを見つけてからeSIMが有効になります。それまで設定に「アクティベート中…」と表示されることがありますが、正常です。eSIMを削除しないでください。';

  @override
  String get packagesEmpty => 'このカテゴリのプランはありません';

  @override
  String get packageDetailsLink => 'プランの詳細';

  @override
  String buyFor(String price) {
    return '$priceで購入';
  }

  @override
  String get purchaseDisclaimer =>
      '注文すると、お使いのデバイスがeSIMに対応し、SIMロックがかかっていないことを確認したものとみなされます。';

  @override
  String get oneTimePurchase => '1回限りの購入です。定期購入や自動更新はありません。';

  @override
  String get detailCoverage => '対象エリア';

  @override
  String get detailData => 'データ';

  @override
  String detailDataFull(String size) {
    return '高速通信 $size';
  }

  @override
  String detailDataUnlimited(String size) {
    return '無制限、高速通信は1日$size';
  }

  @override
  String get detailValidity => '有効期間';

  @override
  String get detailValidityNote => '現地でeSIMが初めてネットワークに接続した時点から始まります';

  @override
  String get detailNetwork => 'ネットワーク';

  @override
  String get detailHotspot => 'テザリング';

  @override
  String get detailTopUp => '追加チャージ';

  @override
  String get detailCalls => '通話とSMS';

  @override
  String get detailInstall => 'インストール';

  @override
  String get detailAvailable => '利用可';

  @override
  String get detailUnavailable => '利用不可';

  @override
  String get detailDataOnly => 'データのみ';

  @override
  String get detailCallsIncluded => '込み';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日以内',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => '対象国';

  @override
  String get confirmTitle => '購入の確認';

  @override
  String get confirmPrice => '価格';

  @override
  String get confirmBalanceNow => '現在の残高';

  @override
  String get confirmBalanceAfter => '購入後の残高';

  @override
  String get confirmConsent =>
      'eSIMの即時発行を希望し、インストール後は購入をキャンセルできないことを理解しています。1回限りの購入で、定期購入や自動更新はありません。';

  @override
  String confirmPay(String price) {
    return '$priceを支払う';
  }

  @override
  String get insufficientTitle => '残高が不足しています';

  @override
  String insufficientBody(String missing) {
    return 'このプランの購入にはあと$missing必要です。';
  }

  @override
  String insufficientAction(String amount) {
    return '$amountをチャージ';
  }

  @override
  String get orderPreparing => 'eSIMを準備しています…';

  @override
  String get orderPreparingHint => '通常は数秒で完了します。';

  @override
  String get orderSlow => '通常より時間がかかっています。eSIMの準備ができたら通知でお知らせします。';

  @override
  String get orderFailedTitle => '注文を完了できませんでした';

  @override
  String get orderFailedBody => '請求が発生していた場合、代金は残高に戻されています。';

  @override
  String orderPriceChanged(String price) {
    return '価格が$priceに変わりました。確認してもう一度お試しください。';
  }

  @override
  String get orderBackToPlans => 'プラン一覧に戻る';

  @override
  String get actionGoToMyEsim => 'マイeSIMへ';

  @override
  String get esimReadyTitle => 'eSIMの準備ができました！';

  @override
  String get esimReadyBody => 'Wi-Fiがある今のうちにインストールしましょう。日数は現地で接続してから数え始めます。';

  @override
  String get esimInstall => 'eSIMをインストール';

  @override
  String get maintenanceBanner => '購入とチャージは一時停止中です。';

  @override
  String get errorMaintenance => '購入は一時停止中です。しばらくしてからもう一度お試しください。';

  @override
  String get errorPackageUnavailable => 'このプランは現在ご利用いただけません。';

  @override
  String get errorOrderFailed => '注文を完了できませんでした。請求が発生していた場合、代金は残高に戻されています。';

  @override
  String get errorTooManyRequests => 'リクエストが多すぎます。少しお待ちください。';

  @override
  String get errorOtpDailyLimit =>
      'このメールアドレスの1日のログインコード上限に達しました。明日もう一度お試しください。';

  @override
  String get errorAppCheckFailed =>
      'このアプリを確認できませんでした。Waysimをアップデートするか、しばらくしてからもう一度お試しください。';

  @override
  String get errorBoundToOtherDevice => 'このeSIMはすでに別のデバイスに紐付けられています。';

  @override
  String get agoJustNow => 'たった今';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分前',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間前',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日前',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => '残高';

  @override
  String get statusProvisioning => '処理中';

  @override
  String get statusNotInstalled => '未インストール';

  @override
  String get statusInstalled => 'インストール済み';

  @override
  String get statusActive => '有効';

  @override
  String get statusUsedUp => '使い切り';

  @override
  String get statusExpired => '期限切れ';

  @override
  String get statusFailedRefunded => '失敗（返金済み）';

  @override
  String get myEsimArchiveEmpty => 'アーカイブは空です';

  @override
  String esimLeftOf(String left, String total) {
    return '残り$left / $total';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count日',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return '$dateまでにインストール';
  }

  @override
  String get esimValidityFromFirst => '有効期間は初回接続時に始まります';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device・$agoに更新';
  }

  @override
  String esimUpdated(String ago) {
    return '$agoに更新';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか国',
    );
    return '$name（$_temp0）';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume・$duration';
  }

  @override
  String get actionInstall => 'インストール';

  @override
  String get howTitle => 'eSIMの仕組み';

  @override
  String get howStep1Title => 'プランを選ぶ';

  @override
  String get howStep1Body => '行き先を探して、必要なデータ量と日数を選びます。';

  @override
  String get howStep2Title => 'プランの代金を支払う';

  @override
  String get howStep2Body => 'カードまたは残高で、ワンタップで支払えます。';

  @override
  String get howStep3Title => '出発前にインストール';

  @override
  String get howStep3Body =>
      'Wi-Fiがあるうちに、QRコードをスキャンするかワンタップでインストールします。その後eSIMを削除しないでください。';

  @override
  String get howStep4Title => '到着したらオンにする';

  @override
  String get howStep4Body => 'モバイル通信にWaysimのeSIMを選び、データローミングをオンにします。';

  @override
  String get esimDetailTitle => 'eSIMの詳細';

  @override
  String get installOneTap => 'ワンタップでインストール';

  @override
  String installOneTapNote(String date) {
    return 'iOS 17.4以降のiPhone向け・$dateまでにインストール';
  }

  @override
  String get installByQr => 'QRコードでインストール';

  @override
  String get installQrNote =>
      '旅行に持っていくスマホのカメラでQRコードをスキャンします。この画面を別のデバイスで開くか、コードを印刷してください。';

  @override
  String get installQrRetryNote =>
      '無効なコードという表示なしに失敗した場合は、5分待ってもう一度だけお試しください。コードが無効になっている場合は、サポートに再発行を依頼してください。';

  @override
  String get installArrivalNote => 'eSIMは、現地に到着してスマホが現地のネットワークを見つけると接続します。';

  @override
  String get installStuckNote =>
      '「接続中」で止まっていますか？画面を閉じて、設定 → モバイル通信を確認してください。eSIMがあれば削除しないでください。コードが無効とiPhoneに表示された場合は、同じコードを再試行せず、サポートに再発行を依頼してください。';

  @override
  String get installAlreadyIssued =>
      'このeSIMはすでにインストール済みまたは有効になっています。設定 → モバイル通信を確認してください。見当たらない場合、コードが使用済みの可能性があります。サポートに再発行を依頼してください。スマホにあるeSIMは削除しないでください。';

  @override
  String get installLinkFailed => 'インストール画面を開けませんでした。下のQRコードか手動インストールをご利用ください。';

  @override
  String get installManual => '手動インストール';

  @override
  String get esimSmdp => 'SM-DP+アドレス';

  @override
  String get esimActivationCode => 'アクティベーションコード';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => '完全なアクティベーションコード';

  @override
  String get esimFullActivationCodeHint =>
      'Samsung/Androidでは、eSIMを追加 → QRコードをスキャン → アクティベーションコードを手動で入力を選び、LPA:1\$で始まる上のコード全体を貼り付けます。メニュー名は機種によって異なります。';

  @override
  String get installManualIosHint =>
      'iPhoneでは、設定 → モバイル通信 → eSIMを追加 → QRコードを使用 → 詳細情報を手動で入力を開きます。上のSM-DP+アドレスとアクティベーションコードを貼り付け、確認コードは空欄のままにします。';

  @override
  String get esimKeepWarning =>
      'プランの有効期間中は、スマホからeSIMを削除しないでください。再インストールできるのは同じスマホだけです。';

  @override
  String get esimRoamingWarning =>
      '普段の通信事業者のローミング料金を避けるため、主回線のデータローミングをオフにしてください。';

  @override
  String get instructionsTitle => '手順';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Wi-Fiに接続します。';

  @override
  String get iosStep2 => '設定 → モバイル通信 → eSIMを追加を開きます。';

  @override
  String get iosStep3 => '「QRコードを使用」または「詳細情報を手動で入力」を選びます。';

  @override
  String get iosStep4 => '回線名を「Waysim」にします。通話とiMessageには主回線をそのまま使います。';

  @override
  String get iosStep5 => '到着したら、Waysim回線とデータローミングをオンにし、モバイルデータ通信に選択します。';

  @override
  String get androidStep1 => 'Wi-Fiに接続します。';

  @override
  String get androidStep2 =>
      '設定でSIMマネージャーまたはSIMを探し、eSIMを追加を選びます（メニュー名は機種によって異なります）。';

  @override
  String get androidStep3 =>
      '「QRコードをスキャン」を選びます。スキャンできない場合は、下の手動入力をタップし、上の完全なアクティベーションコードを貼り付けます。';

  @override
  String get androidStep4 => '回線名を「Waysim」にし、通話には主回線のSIMを使います。';

  @override
  String get androidStep5 => '到着したら、Waysim回線とデータローミングをオンにし、モバイルデータに使います。';

  @override
  String get usageTitle => 'データ使用量';

  @override
  String get usageUnlimitedNote => '無制限プラン：使用量は通信事業者側で表示されます';

  @override
  String get topUpPackage => 'プランを追加チャージ';

  @override
  String get topUpPlansTitle => 'データを追加';

  @override
  String get topUpPlansSubtitle => 'このeSIMに追加するプランを選んでください';

  @override
  String get topUpPlansEmpty => 'このeSIMに追加できるプランはありません。';

  @override
  String get topUpAddedTitle => 'プランを追加しました';

  @override
  String get topUpAddedBody => '新しいデータと日数がeSIMに追加されました。';

  @override
  String get loginTitle => 'ログインまたは新規登録';

  @override
  String get loginBody => 'メールに6桁のコードを送ります。パスワードは不要です。';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get demoAccounts => 'テストアカウント';

  @override
  String get demoNewAccount => '新しいアカウント';

  @override
  String get demoExistingAccount => '履歴のあるアカウント';

  @override
  String demoCodeHint(String code) {
    return 'テストコード：$code（メールは送信されません）';
  }

  @override
  String get inviteLabel => '招待コード（任意）';

  @override
  String get termsConsent =>
      '私は18歳以上で、利用規約に同意します。データの取り扱いについてはプライバシーポリシーをご覧ください。';

  @override
  String get termsConsentStart => '私は18歳以上で、';

  @override
  String get termsOfUseLink => '利用規約';

  @override
  String get termsConsentMiddle => 'に同意します。データの取り扱いについては';

  @override
  String get privacyPolicyLink => 'プライバシーポリシー';

  @override
  String get termsConsentEnd => 'をご覧ください。';

  @override
  String get loginErrorEmail => '有効なメールアドレスを入力してください';

  @override
  String get loginErrorTerms => '続けるには規約に同意してください';

  @override
  String get codeTitle => 'コードを入力';

  @override
  String get codeInstructions => '続けるには6桁のコードを入力してください。';

  @override
  String get codeLabel => 'メールに記載のコード';

  @override
  String resendIn(String time) {
    return '$time後に再送信できます';
  }

  @override
  String get resendNow => '再送信';

  @override
  String get changeEmail => 'メールアドレスを変更';

  @override
  String get checkSpam => 'メールが届きませんか？迷惑メールフォルダをご確認ください。';

  @override
  String get codeErrorWrong => 'コードが違います。もう一度お試しください。';

  @override
  String get codeErrorExpired => 'このコードは期限切れです。新しいコードをリクエストしてください。';

  @override
  String get codeErrorTooMany => '試行回数が多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get nameTitle => 'お名前を教えてください';

  @override
  String get nameBody => '任意です。ご挨拶に使います。';

  @override
  String get nameHint => 'お名前';

  @override
  String get actionSkip => 'スキップ';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'チャージ';

  @override
  String get orders => '注文';

  @override
  String get inviteFriends => '友達を招待';

  @override
  String get myDevices => 'マイデバイス';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get signOut => 'ログアウト';

  @override
  String get signOutConfirmTitle => 'ログアウトしますか？';

  @override
  String get signOutConfirmBody => 'アカウントからログアウトしてもよろしいですか？';

  @override
  String get settingsNotifications => '通知';

  @override
  String get notifEsimTitle => '通知';

  @override
  String get notifEsimBody => 'eSIMの状態、残高、データ使用量';

  @override
  String get notifNewsTitle => 'お知らせと特典';

  @override
  String get notifNewsBody => '割引と新しい国';

  @override
  String aboutVersion(String version, String build) {
    return 'バージョン $version（$build）';
  }

  @override
  String get aboutTagline => '旅のためのモバイルインターネット';

  @override
  String get aboutApp => 'アプリについて';

  @override
  String get devicesTitle => 'マイデバイス';

  @override
  String get devicesNote => 'アカウントにログイン中のデバイスを管理します。';

  @override
  String get deviceRemove => 'デバイスを削除';

  @override
  String get deviceRemoveTitle => 'このデバイスを削除しますか？';

  @override
  String deviceRemoveBody(String device) {
    return '$deviceでWaysimからログアウトしますか？そのデバイスで再度ログインできます。';
  }

  @override
  String get deviceRemoved => 'デバイスを削除しました。';

  @override
  String get deviceThis => 'このデバイス';

  @override
  String deviceLastSeen(String ago) {
    return '最終利用：$ago';
  }

  @override
  String get deleteTitle => 'アカウントを削除';

  @override
  String get deleteWarnTitle => 'この操作は取り消せません';

  @override
  String deleteBullet1(String balance) {
    return '残高（$balance）とボーナスは失われます。';
  }

  @override
  String get deleteBullet2 => '未インストールのプランは返金なしでキャンセルされます。';

  @override
  String get deleteBullet3 => 'インストール済みのeSIMはプラン終了まで使えます。';

  @override
  String get deleteBullet4 => '個人データは30日以内に匿名化されます。支払い記録は法律で求められる期間保管されます。';

  @override
  String get deleteRefundNote => '未使用のチャージの返金をご希望ですか？削除する前にサポートへご連絡ください。';

  @override
  String get deleteSupportLink => 'サポートに連絡';

  @override
  String deleteCodeBody(String email) {
    return '確認のため、$emailに送った6桁のコードを入力してください。';
  }

  @override
  String get deleteConfirm => 'アカウントを削除する';

  @override
  String get deleteDone => 'アカウントを削除しました';

  @override
  String get topUpTitle => '残高をチャージ';

  @override
  String get topUpCurrentBalance => '現在の残高';

  @override
  String get topUpChooseAmount => '金額を選択';

  @override
  String topUpAmountInvalid(String min, String max) {
    return '$minから$maxの金額を入力してください';
  }

  @override
  String get topUpMethod => '支払い方法';

  @override
  String get topUpNote =>
      '残高はeSIMプランにのみ使え、出金はできません。未使用のチャージは返金ポリシーに従って返金できます。決済サービスが手数料を請求する場合があります。';

  @override
  String topUpButton(String amount) {
    return '$amountをチャージ';
  }

  @override
  String get contactsTitle => 'お問い合わせ';

  @override
  String get topUpDoneTitle => 'チャージが完了しました';

  @override
  String topUpDoneBody(String amount) {
    return '$amountが残高に追加されました。';
  }

  @override
  String get actionDone => '完了';

  @override
  String get topUpExpiredTitle => '支払いの期限切れ';

  @override
  String get topUpExpiredBody => 'この支払いは完了しませんでした。もう一度最初からお支払いください。';

  @override
  String get actionTryAgain => 'もう一度試す';

  @override
  String get ordersTitle => '注文';

  @override
  String get ordersTabPurchases => '購入';

  @override
  String get ordersTabTopUps => 'チャージ';

  @override
  String get ordersTabActivity => '履歴';

  @override
  String get ordersEmptyPurchases => '購入はまだありません';

  @override
  String get ordersEmptyTopUps => 'チャージはまだありません';

  @override
  String get ordersEmptyActivity => '残高の履歴はまだありません';

  @override
  String get paymentDetailTitle => '支払いの詳細';

  @override
  String get paymentDetailTransaction => '取引の詳細';

  @override
  String get orderDetailTitle => '注文の詳細';

  @override
  String get activityDetailTitle => '履歴の詳細';

  @override
  String get detailOrderNumber => '注文番号';

  @override
  String get detailStatus => 'ステータス';

  @override
  String get detailPackage => 'プラン';

  @override
  String get detailFailureReason => '失敗の理由';

  @override
  String get detailCompletedAt => '完了日時';

  @override
  String get detailEsimId => 'eSIM ID';

  @override
  String get detailOrderId => '注文ID';

  @override
  String get detailViewEsim => 'eSIMを見る';

  @override
  String get detailType => '種類';

  @override
  String get detailNote => 'メモ';

  @override
  String get detailBalanceAfter => '取引後の残高';

  @override
  String get detailReference => '関連する記録';

  @override
  String get detailEntryId => '履歴ID';

  @override
  String get detailViewReference => '関連する詳細を見る';

  @override
  String get paymentDetailTopUpAmount => 'チャージ金額';

  @override
  String get paymentDetailNumber => '支払い番号';

  @override
  String get paymentDetailDate => '作成日時';

  @override
  String get paymentDetailCredited => '残高に追加';

  @override
  String get paymentDetailCreditedAt => '入金日時';

  @override
  String get paymentDetailId => '支払いID';

  @override
  String get paymentDetailReview => '残高を更新する前に、この支払いを手動で確認する必要があります。';

  @override
  String orderNumberDate(String number, String date) {
    return '注文 $number・$date';
  }

  @override
  String get orderCompleted => '完了';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place・$plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'プラン追加・$place +$plan';
  }

  @override
  String get referralTitle => '友達を招待';

  @override
  String referralHeroTitle(String reward) {
    return '友達1人につき$reward';
  }

  @override
  String referralHeroBody(String reward) {
    return '友達があなたのコードで登録すると、$rewardが残高に追加されます。';
  }

  @override
  String get referralYourCode => 'あなたのコード';

  @override
  String get referralShare => '招待を共有';

  @override
  String referralShareText(String code) {
    return 'もうすぐ旅行ですか？WaysimでeSIMプランを探しましょう。登録時に私の招待コードを使ってください：\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'もうすぐ旅行ですか？WaysimでeSIMプランを探しましょう。私の招待リンクから登録してください：\n$link\n\n招待コード：$code';
  }

  @override
  String get referralStatInvited => '招待済み';

  @override
  String get referralStatCredited => '付与済み';

  @override
  String get referralStatPending => '確認中';

  @override
  String get referralStatRejected => '却下';

  @override
  String get referralRulesTitle => 'ルール';

  @override
  String get referralRule1 => 'ボーナスはeSIMプランにのみ使え、出金はできません。';

  @override
  String get referralRule2 => '対象はWaysimの新規ユーザーのみです。ボーナスは1デバイスにつき1回です。';

  @override
  String get referralRule3 => 'ボーナスは月10回までです。';

  @override
  String get referralRule4 => '招待は自動で確認されます。自分自身の招待や偽アカウントは却下されます。';

  @override
  String get referralRule5 => 'ボーナス額は友達が登録した時点で確定します。';

  @override
  String get referralFullTerms => '規約の全文';

  @override
  String get referralYourInvites => 'あなたの招待';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward 付与済み';
  }

  @override
  String referralInviteSignedUp(String date) {
    return '登録日：$date';
  }

  @override
  String get referralEmpty => '招待はまだありません';

  @override
  String get supportSheetTitle => 'どうされましたか？';

  @override
  String get supportAiTitle => 'AIオンラインチャット';

  @override
  String get supportAiBody => '24時間すぐに回答';

  @override
  String get supportMailTitle => 'メールで問い合わせる';

  @override
  String get supportMailBody => '担当者がメールで返信します';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — お問い合わせ、ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'ご質問をこちらにお書きください。\n\n— 技術情報 —\nID: $id\nアプリ: $app\nシステム: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'メールアプリが見つかりません。宛先は$emailです。';
  }

  @override
  String get actionCopyAddress => 'アドレスをコピー';

  @override
  String get chatTitle => 'Waysimアシスタント';

  @override
  String get chatBadge => 'AI搭載';

  @override
  String get chatDisclaimer =>
      'AIは間違えることがあります。お支払い内容の確認や残高の変更はできません。パスワードやカード情報は送らないでください。';

  @override
  String get chatGreeting =>
      'こんにちは！WaysimのAIアシスタントです。プラン選び、eSIMのインストール、海外での接続についてお尋ねください。';

  @override
  String get chatChipInstall => 'eSIMのインストール方法は？';

  @override
  String get chatChipChoose => 'どのプランを選べばいい？';

  @override
  String get chatChipNetwork => 'eSIMが接続できない';

  @override
  String get chatNotHelped => '解決しませんでしたか？';

  @override
  String get chatContactHuman => 'サポートに連絡';

  @override
  String get chatInputHint => 'メッセージを入力';

  @override
  String get chatHistoryNote => 'チャット履歴は30日間保存されます';

  @override
  String get updateRequiredTitle => 'アプリをアップデートしてください';

  @override
  String get updateRequiredBody =>
      'このバージョンはサポートが終了しました。eSIMの購入と利用を続けるには、Waysimをアップデートしてください。';

  @override
  String get updateRequiredAction => 'アップデート';

  @override
  String get integrityWarningTitle => 'このデバイスでは招待ボーナスを獲得できません';

  @override
  String get integrityWarningBody =>
      'スマホが改造されているようです（root化、脱獄、エミュレーター）。その他の機能は通常どおり使えます。';

  @override
  String get noConnectionTitle => 'オフラインです';

  @override
  String get noConnectionBody =>
      'プランとeSIMの読み込みにはインターネットが必要です。Wi-Fiかモバイルデータを確認して、もう一度お試しください。';

  @override
  String get noConnectionWaiting => '接続を待っています…';

  @override
  String get noConnectionContinue => 'オフラインで続ける';

  @override
  String get statusSuspended => '一時停止中';

  @override
  String get statusCancelled => 'キャンセル済み';

  @override
  String get statusRevoked => '取り消し済み';

  @override
  String get statusFailed => '失敗';

  @override
  String get paymentReview => '支払いを確認中';

  @override
  String get paymentPending => '保留中';

  @override
  String get supportTeam => 'サポートチーム';

  @override
  String get supportLiveDisclaimer => 'メッセージはWaysimのサポートチームに届きます。';

  @override
  String get supportLiveGreeting => 'WaysimやeSIMについてのご質問をお送りください。';

  @override
  String get inviteCodeInvalid => '招待コードが無効です。確認してもう一度お試しください。';

  @override
  String get paymentFailed => '支払いが完了していません';

  @override
  String get paymentFailedBody => 'この支払いは完了しませんでした。請求が発生している場合はサポートへご連絡ください。';

  @override
  String get activationOnInstall => 'eSIMのインストール時に始まります。';

  @override
  String get notifPromptTitle => '通知を許可してWaysimをもっと便利に';

  @override
  String get notifPromptBody =>
      'データ残量が少ないときなどにお知らせします。お得な情報を送ることもありますが、通知設定はプロフィールからいつでも変更できます。';

  @override
  String get notifPromptLater => '後で';

  @override
  String get notifPromptEnable => 'オンにする';

  @override
  String get compatNoRow => 'お使いのデバイスはeSIMに対応していません';

  @override
  String get compatNoSheetTitle => 'デバイスを確認';

  @override
  String get compatNoBody => 'このデバイスではWaysimを使えない可能性があります。';

  @override
  String get compatNoOtherLead => '別のデバイス用に購入する場合は、';

  @override
  String get compatNoOtherBold => 'eSIMに対応し、SIMロックやネットワークロックがないことを確認してください。';

  @override
  String get compatYesRow => 'お使いのデバイスはeSIMに対応しています';

  @override
  String get compatYesLead => '通信事業者から購入したデバイスの場合は、';

  @override
  String get compatYesBold => 'SIMロックやネットワークロックがないことを確認してください。';

  @override
  String get compatLockTitle => 'SIMロックやネットワークロックの確認方法';

  @override
  String get compatLockIos =>
      '設定 → 一般 → 情報を開きます。SIMロックの欄に「SIMロックなし」と表示されていれば問題ありません。ロックがあると旅行用eSIMが使えないことがあります。';

  @override
  String get compatLockAndroid =>
      'デバイスの設定で、SIM、通信事業者、ネットワークのロックを探してください（例：設定 → 接続 → SIMマネージャー）。ロックや制限がなければ問題ありません。';

  @override
  String get compatLockTip => 'ロックや制限が表示された場合は、通信事業者への問い合わせが必要なことがあります。';

  @override
  String get compatNoCheckDevices => '対応デバイスを確認';

  @override
  String get installTroubleTitle => 'インストールできませんか？';

  @override
  String get installTroubleStep1 => '安定したWi-Fiを使い、VPNをオフにしてください。';

  @override
  String get installTroubleStep2 =>
      'まず設定 → モバイル通信を確認してください。eSIMがすでにある場合は削除しないでください。なく、無効なコードのエラーも出ていない場合は、スマホを再起動してもう一度だけお試しください。';

  @override
  String get installTroubleStepResetIos =>
      'Wi-Fiやモバイルデータ自体が使えない場合のみ：設定 → 一般 → 転送またはiPhoneをリセット → リセット → ネットワーク設定をリセット。保存済みのWi-Fiパスワードは削除されます。無効なeSIMコードは直りません。';

  @override
  String get installTroubleStepResetAndroid =>
      'Wi-Fiやモバイルデータ自体が使えない場合のみ：設定 → システム → リセットオプション → Wi-Fi、モバイル、Bluetoothをリセット。保存済みのWi-Fiパスワードは削除されます。無効なeSIMコードは直りません。';

  @override
  String get installTroubleStep4 =>
      'コードが無効とスマホに表示された場合は、同じQRコードや手動コードを再試行しないでください。サポートに再発行を依頼してください。スマホにあるeSIMは削除しないでください。';

  @override
  String get installTroubleStep5 => 'まだ解決しませんか？アプリからサポートにご連絡ください。';

  @override
  String installStuckTitle(int minutes) {
    return 'インストール開始から$minutes分経過';
  }

  @override
  String get installStuckBody =>
      'インストール画面を閉じて、設定 → モバイル通信を確認してください。コードが無効と表示された場合は、サポートに再発行を依頼してください。ネットワーク設定をリセットしてもコードは更新されません。';

  @override
  String get installStuckRestart => 'タイマーをリセット';

  @override
  String get installCancelledByProvider =>
      'このeSIMはキャンセル済みです。ネットワーク設定をリセットしてもコードは復元できません。サポートにご連絡ください。';

  @override
  String get installNetworkResetGuide => 'ネットワークのリセット手順';

  @override
  String get installNetworkResetWarning =>
      'ネットワーク設定のリセットで、保存済みのeSIMは削除されません。Wi-Fiパスワードが削除され、モバイル通信、VPN、APNの設定がリセットされるため、接続が一時的に切れることがあります。「すべてのeSIMを削除」は選ばないでください。';

  @override
  String get installNetworkResetSettingsHint =>
      'iPhoneではWaysimの設定が開きます。左上の設定をタップし、一般 → 転送またはiPhoneをリセット → リセット → ネットワーク設定をリセットに進みます。';

  @override
  String get installResetStep1 => 'iPhoneの設定アプリを開く';

  @override
  String get installResetStep2 => '一般';

  @override
  String get installResetStep3 => '転送またはiPhoneをリセット';

  @override
  String get installResetStep4 => 'リセット';

  @override
  String get installResetStep5 => 'ネットワーク設定をリセット';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'eSIMはインストールできましたか？止まっている場合は、アプリで対処方法をご確認ください。';

  @override
  String get installOpenSettings => '設定を開く';

  @override
  String get installOpenSettingsHint => 'スマホの設定を開きます。';

  @override
  String get cardWaitingTitle => '支払いを確認しています';

  @override
  String get cardWaitingBody => '通常は数秒で完了します。画面は自動で更新されます。';

  @override
  String get cardProcessingTitle => '支払いを処理中です';

  @override
  String get cardProcessingBody =>
      '通常より時間がかかっています。この画面を閉じても大丈夫です。支払いが完了したら通知でお知らせします。';

  @override
  String get cardFailedBody => '支払いができませんでした。もう一度試すか、別のカードをお使いください。';

  @override
  String get cardOnBalanceBody =>
      '注文を完了できなかったため、お支払い分を残高に追加しました。もう一度プランを選び、残高でお支払いください。';

  @override
  String get paymentRefunded => '返金済み';

  @override
  String get paymentCardRefund => 'カードへの返金';

  @override
  String get paymentOrderTitle => 'eSIMの購入';

  @override
  String get orderTopUpTitle => '残高チャージ';

  @override
  String get onboardingLandedTitle => '到着したのに、\nネットがない。';

  @override
  String get onboardingLandedBody => '地図は読み込めず、タクシーも呼べず、空港のWi-Fiはまた登録を求めてくる。';

  @override
  String get onboardingLandedAction => 'よくある。どうする？';

  @override
  String get onboardingWhereTitle => 'どこへ行く？';

  @override
  String get onboardingWhereBody => '200以上の国と地域に対応。数回のタップで行き先とプランを選べます。';

  @override
  String get onboardingEsimTitle => 'カード不要。\nピンも不要。';

  @override
  String get onboardingEsimBody => 'eSIMはアプリから数分で設定できます。自宅のWi-Fiでの設定がおすすめです。';

  @override
  String get onboardingOnlineTitle => '着いたら、\nもうオンライン';

  @override
  String get onboardingOnlineBody => 'Waysim eSIMをオンにすれば、地図もチャットもタクシーもすぐに使えます。';

  @override
  String get onboardingNext => '次へ';

  @override
  String get onboardingStart => 'はじめる';

  @override
  String topUpStorePrice(String price) {
    return 'お支払い額 $price';
  }

  @override
  String get topUpUnavailable => '現在チャージをご利用いただけません。後でもう一度お試しください。';

  @override
  String get achievements => '実績';

  @override
  String get friends => '友だち';

  @override
  String get myTickets => 'マイチケット';

  @override
  String levelLabel(int level) {
    return 'レベル$level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countコイン',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return '今年度は$dateに終了します。残り$daysです。その後レベルは最初からになります。';
  }

  @override
  String levelToNext(int level, int count) {
    return 'レベル$levelまで必要なeSIM：$count';
  }

  @override
  String get levelTop => 'すべてのルートを制覇しました';

  @override
  String levelNeed(int count) {
    return 'インストールするeSIM：$count';
  }

  @override
  String get levelsTitle => 'レベル';

  @override
  String get ticketsEmpty => 'eSIMをインストールするとチケットが追加されます。チケットはリセットされません。';

  @override
  String get allTickets => 'すべてのチケット';

  @override
  String get statTrips => '旅行';

  @override
  String get statData => 'データ';

  @override
  String get statDays => '接続日数';

  @override
  String get rulesTitle => 'カウント対象';

  @override
  String ruleLevel(String price) {
    return '現金で購入してインストールした$price以上のeSIMがレベルに加算されます。';
  }

  @override
  String ruleGift(String price, String coins) {
    return '友だちが$price以上のギフトをインストールすると$coins。';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return '招待した友だちが$price以上の最初のeSIMを利用すると、あなたに$inviter、友だちに$invitee。特典対象の招待は年$count件まで。';
  }

  @override
  String ruleCountry(String price, String coins) {
    return '最終レベル以降、新しい国向けの$price以上のeSIMで$coins。各国年1回。';
  }

  @override
  String ruleCoins(String price) {
    return '1コイン = $price。コインはeSIM専用で、換金や譲渡はできません。';
  }

  @override
  String get ruleOrder => 'コインを使った注文はレベルに加算されず、新しいコインも付きません。';

  @override
  String get ruleRefund => '返金時は使ったコインが戻り、そのeSIMで得た特典は取り消されます。';

  @override
  String get ruleReset => 'レベルは年に1回リセットされます。コインとチケットは残ります。';

  @override
  String get coinHistory => '履歴';

  @override
  String get coinHistoryEmpty => 'コインはまだありません';

  @override
  String get coinSpend => 'eSIMに使う';

  @override
  String get coinKindLevel => '新しいレベル';

  @override
  String get coinKindGift => 'ギフトのインストール';

  @override
  String get coinKindReferral => '招待';

  @override
  String get coinKindCountry => '新しい国';

  @override
  String get coinKindSpend => 'コインで支払い';

  @override
  String get coinKindReturn => 'コインの返還';

  @override
  String get coinKindClawback => '特典の取り消し';

  @override
  String get coinKindAdjustment => '調整';

  @override
  String get yourFriendId => '友だち用のあなたのID';

  @override
  String get addFriend => '友だちを追加';

  @override
  String get friendIdHint => '友だちのIDを入力してください。プロフィールの上部にあります。';

  @override
  String get friendIdField => '友だちのID';

  @override
  String get actionFind => '検索';

  @override
  String get friendNotFound => 'そのIDは見つかりません。確認してもう一度お試しください。';

  @override
  String get sendRequest => '申請を送る';

  @override
  String get requestSent => '申請しました';

  @override
  String get friendRequestIncoming => 'あなたを友だちに追加したいそうです';

  @override
  String get alreadyFriends => 'すでに友だちです';

  @override
  String get thisIsYou => 'これはあなたのIDです';

  @override
  String get actionAccept => '承認';

  @override
  String get actionDecline => '拒否';

  @override
  String get actionCancelRequest => '申請を取り消す';

  @override
  String get friendsEmptyTitle => '一緒に旅しよう';

  @override
  String get friendsEmptyBody => 'IDで友だちを追加して、レベルを見たりeSIMを贈ったりできます。';

  @override
  String get friendRemove => '友だちから削除';

  @override
  String get friendBlock => 'ブロック';

  @override
  String get friendUnblock => 'ブロック解除';

  @override
  String friendRemoveBody(String name) {
    return '$nameさんは友だちから削除されます。';
  }

  @override
  String friendBlockBody(String name) {
    return '$nameさんは申請やギフトを送れなくなります。';
  }

  @override
  String get blockedTitle => 'ブロックリスト';

  @override
  String get blockedEmpty => 'ブロックしている人はいません';

  @override
  String get giveEsim => 'eSIMを贈る';

  @override
  String get myGifts => 'マイギフト';

  @override
  String get giftsSent => '送ったギフト';

  @override
  String get giftsReceived => '受け取ったギフト';

  @override
  String get giftsEmpty => 'ギフトはまだありません';

  @override
  String giftTo(String name) {
    return '$nameさんへ';
  }

  @override
  String giftFrom(String name) {
    return '$nameさんからのギフト';
  }

  @override
  String get giftStatusPending => '待機中';

  @override
  String giftSentYou(String name) {
    return '$nameさんからギフトが届きました';
  }

  @override
  String get giftOpen => 'ギフトを開ける';

  @override
  String get giftDaysStart => '日数は現地で接続した時からカウントされます。';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$nameさんがインストールすると$coins';
  }

  @override
  String get giftOnTheWay => 'ギフトを送りました';

  @override
  String giftNotified(String name) {
    return '$nameさんに通知しました。';
  }

  @override
  String giftSentTo(String name) {
    return '$nameさんへのギフトを送りました';
  }

  @override
  String get someFriend => '友だち';

  @override
  String get checkoutForFriend => 'このeSIMは友だち用';

  @override
  String get checkoutOneMore => '友だちにもう1つ';

  @override
  String get checkoutChooseFriend => '友だちを選択';

  @override
  String get checkoutNoFriends => 'ギフトを送るには、まず友だちを追加してください。';

  @override
  String giftPaper(int number) {
    return '包装紙$number';
  }

  @override
  String get giftMessage => 'メッセージを添える';

  @override
  String checkoutUseCoins(int count) {
    return 'コインを使う：$count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return '$priceのうち$value分をカバー';
  }

  @override
  String get checkoutYourEsim => 'あなたのeSIM';

  @override
  String checkoutGiftLine(String name) {
    return '$nameさんへのギフト';
  }

  @override
  String get checkoutToPay => 'お支払い額';

  @override
  String checkoutPayCoins(int count) {
    return 'コインで支払う：$count';
  }

  @override
  String checkoutNoEsim(String name) {
    return '$nameさんの端末はeSIMに対応していない可能性があります。';
  }

  @override
  String get checkoutLevelStep => 'インストール後、レベルに+1';

  @override
  String get checkoutTooCheap => 'このeSIMは低価格のため、レベルとコインの対象外です';

  @override
  String get errorNotFriends => 'ギフトは友だちにのみ送れます。';

  @override
  String get errorFriendBlocked => 'このユーザーはブロックされています。';

  @override
  String get errorFriendLimit => '友だちの上限に達しました。';

  @override
  String get errorGiftUnavailable => 'このギフトは利用できません。';

  @override
  String get errorInsufficientCoins => 'Way Coinが足りません。';

  @override
  String eventLevelUpBody(String name) {
    return 'あなたは「$name」になりました。';
  }

  @override
  String eventTicket(String name) {
    return '新しいチケット：$name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$nameさんがギフトをインストールしました';
  }

  @override
  String eventCoinBalance(String coins) {
    return '現在の残高は$coinsです。';
  }

  @override
  String get eventSeasonTitle => '新しい年、新しいルート';

  @override
  String eventSeasonBody(int level) {
    return '前回はレベル$levelで終了しました。レベルと特典は最初からになります。';
  }

  @override
  String get eventSeasonKeep => 'コインとチケットは残ります。';

  @override
  String referralCoinsHero(String coins) {
    return '友だち招待で$coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return '友だちは$coinsを獲得します。友だちの$price以上の最初のeSIMがインストールされると、お二人に付与されます。';
  }

  @override
  String referralCoinsLimit(int count) {
    return '特典対象の招待：年$count件';
  }

  @override
  String get scanQr => 'QRコードをスキャン';

  @override
  String get scanQrNoCamera => 'カメラを使用できません。スマートフォンの設定で許可するか、IDを入力してください。';

  @override
  String get friendQrHint => '友だちがこのコードをスキャンすると、あなたを追加できます';

  @override
  String get photoTitle => 'プロフィール写真';

  @override
  String get photoVisible => '友だちに表示されます。';

  @override
  String get photoChoose => '写真を選ぶ';

  @override
  String get photoRemove => '写真を削除';

  @override
  String get photoFailed => '写真を開けませんでした。別の写真をお試しください。';
}
