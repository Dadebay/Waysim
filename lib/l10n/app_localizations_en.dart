// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Home';

  @override
  String get tabMyEsim => 'My eSIM';

  @override
  String get tabProfile => 'Profile';

  @override
  String greetingNamed(String name) {
    return 'Hi, $name!';
  }

  @override
  String get greeting => 'Hi!';

  @override
  String get signIn => 'Sign in';

  @override
  String get searchHint => 'Where do you need an eSIM?';

  @override
  String get supportFabLabel => 'Support';

  @override
  String get homeLocal => 'Local';

  @override
  String get homeRegional => 'Regional';

  @override
  String priceFrom(String price) {
    return 'from $price';
  }

  @override
  String get myEsimTitle => 'My eSIM';

  @override
  String get myEsimCurrent => 'Current';

  @override
  String get myEsimArchive => 'Archive';

  @override
  String get myEsimEmptyTitle => 'No eSIMs yet';

  @override
  String get myEsimEmptyBody =>
      'Buy a plan for your trip — it only takes a couple of minutes.';

  @override
  String get buyEsim => 'Get an eSIM';

  @override
  String get howEsimWorks => 'How eSIM works';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileGuestTitle => 'Sign in to buy eSIMs';

  @override
  String get profileGuestBody =>
      'Purchases, balance and eSIMs are saved to your account.';

  @override
  String get signUp => 'Sign up';

  @override
  String get settings => 'Settings';

  @override
  String get more => 'More';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get actionRetry => 'Retry';

  @override
  String get offlineBanner => 'No connection';

  @override
  String get errorNetwork =>
      'No internet connection. Check your network and try again.';

  @override
  String get errorTimeout => 'The request timed out. Please try again.';

  @override
  String get errorServer =>
      'Something went wrong on our side. Please try again later.';

  @override
  String get errorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get signedOutOnDevice =>
      'You were signed out on this device. Please sign in again.';

  @override
  String get errorNotFound => 'We couldn\'t find what you were looking for.';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get actionCopy => 'Copy';

  @override
  String get toastCopied => 'Copied';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionClose => 'Close';

  @override
  String get actionGotIt => 'Got it';

  @override
  String get actionLater => 'Later';

  @override
  String get actionPasteCode => 'Paste code';

  @override
  String get settingsGallery => 'Design gallery (debug)';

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
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Unlimited';

  @override
  String dailyAllowance(String size) {
    return '$size a day';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Unlimited · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries',
      one: '$count country',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'What is eSIM?';

  @override
  String get bannerEsimBody =>
      'A digital SIM card: set up in minutes, no plastic';

  @override
  String get bannerEsimAction => 'How it works →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Invite a friend — get $reward';
  }

  @override
  String get bannerInviteAction => 'Invite →';

  @override
  String get bannerTravelTitle => 'Online on every trip';

  @override
  String get bannerTravelBody => 'Local plans for popular destinations';

  @override
  String get bannerTravelAction => 'See countries →';

  @override
  String get catalogEmpty => 'No destinations yet';

  @override
  String get searchRecent => 'Recent searches';

  @override
  String get searchClear => 'Clear';

  @override
  String get searchCountries => 'Countries';

  @override
  String get searchRegions => 'Regions';

  @override
  String searchNoResults(String query) {
    return 'Nothing found for “$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Try a country name or code, like “Turkey” or “US”.';

  @override
  String get searchBack => 'Back';

  @override
  String get compatSheetTitle => 'Does my phone support eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim cannot verify eSIM hardware on this iPhone automatically. Some regional versions use two physical SIM cards, so an eSIM plan may not work on this phone.';

  @override
  String get compatSheetAndroid =>
      'Waysim couldn\'t verify eSIM availability on this device. Check the manufacturer\'s specifications before buying a plan.';

  @override
  String get compatUnverifiedRow => 'eSIM support not verified';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro supports eSIM in most regions';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro models A2341, A2406 and A2407 support eSIM. The A2408 version sold in China mainland, Hong Kong and Macao uses two physical SIM cards. iOS does not share this regional model number with Waysim.';

  @override
  String get compatWarningTitle => 'Your phone may not support eSIM';

  @override
  String get compatWarningBody =>
      'You can still buy this plan, but the eSIM won’t work on a phone without eSIM support. Continue anyway?';

  @override
  String get actionContinueAnyway => 'Continue anyway';

  @override
  String get packagesUnlimited => 'Unlimited';

  @override
  String get packagesLimited => 'Limited';

  @override
  String get packagesChoose => 'Choose a plan';

  @override
  String get esimActivatingNote =>
      'In some countries the eSIM activates only after you arrive and your phone finds a local network. Until then, Settings may show “Activating…”. That’s normal: don’t delete the eSIM.';

  @override
  String get packagesEmpty => 'No plans in this category';

  @override
  String get packageDetailsLink => 'Package details';

  @override
  String buyFor(String price) {
    return 'Buy for $price';
  }

  @override
  String get purchaseDisclaimer =>
      'By placing the order you confirm that your device is eSIM-compatible and not locked to a carrier.';

  @override
  String get oneTimePurchase =>
      'One-time purchase — no subscription or auto-renewal.';

  @override
  String get detailCoverage => 'Coverage';

  @override
  String get detailData => 'Data';

  @override
  String detailDataFull(String size) {
    return '$size at full speed';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Unlimited, $size a day at full speed';
  }

  @override
  String get detailValidity => 'Validity';

  @override
  String get detailValidityNote =>
      'Starts from the first connection of the eSIM to a network at your destination';

  @override
  String get detailNetwork => 'Network';

  @override
  String get detailHotspot => 'Hotspot';

  @override
  String get detailTopUp => 'Top-up';

  @override
  String get detailCalls => 'Calls & SMS';

  @override
  String get detailInstall => 'Installation';

  @override
  String get detailAvailable => 'Available';

  @override
  String get detailUnavailable => 'Not available';

  @override
  String get detailDataOnly => 'Data only';

  @override
  String get detailCallsIncluded => 'Included';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Within $count days',
      one: 'Within $count day',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Countries covered';

  @override
  String get confirmTitle => 'Confirm purchase';

  @override
  String get confirmPrice => 'Price';

  @override
  String get confirmBalanceNow => 'Balance now';

  @override
  String get confirmBalanceAfter => 'Balance after purchase';

  @override
  String get confirmConsent =>
      'I want the eSIM issued right away and understand I can’t cancel the purchase once it is installed. One-time purchase — no subscription or auto-renewal.';

  @override
  String confirmPay(String price) {
    return 'Pay $price';
  }

  @override
  String get insufficientTitle => 'Not enough balance';

  @override
  String insufficientBody(String missing) {
    return 'You need $missing more to buy this plan.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Top up $amount';
  }

  @override
  String get orderPreparing => 'Setting up your eSIM…';

  @override
  String get orderPreparingHint => 'This usually takes a few seconds.';

  @override
  String get orderSlow =>
      'This is taking longer than usual. We’ll send a notification when your eSIM is ready.';

  @override
  String get orderFailedTitle => 'Couldn’t complete the order';

  @override
  String get orderFailedBody =>
      'If you were charged, the money has been returned to your balance.';

  @override
  String orderPriceChanged(String price) {
    return 'The price changed to $price. Review it and try again.';
  }

  @override
  String get orderBackToPlans => 'Back to plans';

  @override
  String get actionGoToMyEsim => 'Go to My eSIM';

  @override
  String get esimReadyTitle => 'eSIM is ready!';

  @override
  String get esimReadyBody =>
      'Install it now while you have Wi-Fi. The plan’s days only start counting once you connect at your destination.';

  @override
  String get esimInstall => 'Install eSIM';

  @override
  String get maintenanceBanner =>
      'Purchases and top-ups are temporarily paused.';

  @override
  String get errorMaintenance =>
      'Purchases are temporarily paused. Please try again later.';

  @override
  String get errorPackageUnavailable => 'This plan is no longer available.';

  @override
  String get errorOrderFailed =>
      'The order couldn’t be completed. If you were charged, the money has been returned to your balance.';

  @override
  String get errorTooManyRequests => 'Too many requests. Please wait a moment.';

  @override
  String get errorOtpDailyLimit =>
      'You’ve reached the daily limit of sign-in codes for this e-mail. Please try again tomorrow.';

  @override
  String get errorAppCheckFailed =>
      'We couldn’t verify this copy of the app. Update Waysim or try again later.';

  @override
  String get errorBoundToOtherDevice =>
      'This eSIM is already linked to another device.';

  @override
  String get agoJustNow => 'just now';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
      one: '$count min ago',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h ago',
      one: '$count h ago',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '$count day ago',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Balance';

  @override
  String get statusProvisioning => 'Processing';

  @override
  String get statusNotInstalled => 'Not installed';

  @override
  String get statusInstalled => 'Installed';

  @override
  String get statusActive => 'Active';

  @override
  String get statusUsedUp => 'Used up';

  @override
  String get statusExpired => 'Expired';

  @override
  String get statusFailedRefunded => 'Failed, refunded';

  @override
  String get myEsimArchiveEmpty => 'Nothing in the archive';

  @override
  String esimLeftOf(String left, String total) {
    return '$left of $total left';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '$count day left',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Install by $date';
  }

  @override
  String get esimValidityFromFirst => 'Validity starts on first connection';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Updated $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Updated $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries',
      one: '$count country',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Install';

  @override
  String get howTitle => 'How eSIM works';

  @override
  String get howStep1Title => 'Choose a plan';

  @override
  String get howStep1Body =>
      'Find your destination and pick the data and number of days you need.';

  @override
  String get howStep2Title => 'Pay for the plan';

  @override
  String get howStep2Body =>
      'Pay by card or from your balance — it takes one tap.';

  @override
  String get howStep3Title => 'Install before you travel';

  @override
  String get howStep3Body =>
      'Scan the QR code or install in one tap while you have Wi-Fi. Then don’t delete the eSIM.';

  @override
  String get howStep4Title => 'Turn it on when you land';

  @override
  String get howStep4Body =>
      'Select the Waysim eSIM for mobile data and turn on data roaming for it.';

  @override
  String get esimDetailTitle => 'eSIM details';

  @override
  String get installOneTap => 'Install in one tap';

  @override
  String installOneTapNote(String date) {
    return 'For iPhone with iOS 17.4 or later · Install by $date';
  }

  @override
  String get installByQr => 'Install by QR code';

  @override
  String get installQrNote =>
      'Scan the QR code with the camera of the phone you’ll travel with: open this screen on another device or print the code.';

  @override
  String get installQrRetryNote =>
      'If installation fails without an invalid-code message, wait 5 minutes and try once more. If the code is no longer valid, contact support for a replacement.';

  @override
  String get installArrivalNote =>
      'The eSIM connects when you arrive in the destination and your phone finds a local network.';

  @override
  String get installStuckNote =>
      'Installer stuck on “Connecting”? Close it and check Settings → Cellular. If the eSIM is there, don’t delete it. If iPhone says the code is no longer valid, stop retrying that code and contact support for a replacement.';

  @override
  String get installAlreadyIssued =>
      'This eSIM is already marked installed or active. Check Settings → Cellular. If it is missing, its code may have been used; contact support for a replacement. Do not delete an eSIM already on your phone.';

  @override
  String get installLinkFailed =>
      'Couldn’t open the installer. Use the QR code or manual installation below.';

  @override
  String get installManual => 'Manual installation';

  @override
  String get esimSmdp => 'SM-DP+ address';

  @override
  String get esimActivationCode => 'Activation code';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Full activation code';

  @override
  String get esimFullActivationCodeHint =>
      'On Samsung/Android, choose Add eSIM → Scan QR code → Enter activation code manually, then paste the full code above, starting with LPA:1\$. Menu names may vary by phone.';

  @override
  String get installManualIosHint =>
      'On iPhone, open Settings → Cellular → Add eSIM → Use QR Code → Enter Details Manually. Paste the SM-DP+ address and activation code above, and leave Confirmation Code empty.';

  @override
  String get esimKeepWarning =>
      'Don’t delete the eSIM from your phone while the plan is active. You can only reinstall it on this same phone.';

  @override
  String get esimRoamingWarning =>
      'To avoid roaming charges from your home carrier, turn off data roaming for your main SIM.';

  @override
  String get instructionsTitle => 'Instructions';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Connect to Wi-Fi.';

  @override
  String get iosStep2 => 'Open Settings → Cellular → Add eSIM.';

  @override
  String get iosStep3 => 'Choose “Use QR Code” or “Enter Details Manually”.';

  @override
  String get iosStep4 =>
      'Name the line “Waysim”. Keep your main number for calls and iMessage.';

  @override
  String get iosStep5 =>
      'When you land, turn on the Waysim line and Data Roaming, and select it for cellular data.';

  @override
  String get androidStep1 => 'Connect to Wi-Fi.';

  @override
  String get androidStep2 =>
      'In Settings, find SIM manager or SIMs, then choose Add eSIM (menu names vary by phone).';

  @override
  String get androidStep3 =>
      'Choose “Scan QR code”. If you can’t scan it, tap the manual entry option below the scanner and paste the full activation code shown above.';

  @override
  String get androidStep4 =>
      'Name the line “Waysim” and keep your main SIM for calls.';

  @override
  String get androidStep5 =>
      'When you land, turn on the Waysim line and Data roaming, and use it for mobile data.';

  @override
  String get usageTitle => 'Data usage';

  @override
  String get usageUnlimitedNote =>
      'Unlimited plan — usage is shown by the carrier';

  @override
  String get topUpPackage => 'Top up package';

  @override
  String get topUpPlansTitle => 'Add data';

  @override
  String get topUpPlansSubtitle => 'Choose a plan to add to this eSIM';

  @override
  String get topUpPlansEmpty => 'No add-on plans are available for this eSIM.';

  @override
  String get topUpAddedTitle => 'Plan added';

  @override
  String get topUpAddedBody => 'The new data and days are now on your eSIM.';

  @override
  String get loginTitle => 'Sign in or sign up';

  @override
  String get loginBody =>
      'We’ll send a 6-digit code to your e-mail. No password needed.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get demoAccounts => 'Test accounts';

  @override
  String get demoNewAccount => 'New account';

  @override
  String get demoExistingAccount => 'Account with history';

  @override
  String demoCodeHint(String code) {
    return 'Test code: $code (no e-mail is sent)';
  }

  @override
  String get inviteLabel => 'Invite code (optional)';

  @override
  String get termsConsent =>
      'I am 18 or older and accept the Terms of Use. How we process data is in the Privacy Policy.';

  @override
  String get termsConsentStart => 'I am 18 or older and accept the ';

  @override
  String get termsOfUseLink => 'Terms of Use';

  @override
  String get termsConsentMiddle => '. How we process data is in the ';

  @override
  String get privacyPolicyLink => 'Privacy Policy';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Enter a valid e-mail address';

  @override
  String get loginErrorTerms => 'Please accept the terms to continue';

  @override
  String get codeTitle => 'Enter the code';

  @override
  String get codeInstructions => 'Enter the 6-digit code to continue.';

  @override
  String get codeLabel => 'Code from the e-mail';

  @override
  String resendIn(String time) {
    return 'Send again in $time';
  }

  @override
  String get resendNow => 'Send again';

  @override
  String get changeEmail => 'Change e-mail';

  @override
  String get checkSpam => 'No e-mail? Check your Spam folder.';

  @override
  String get codeErrorWrong => 'Wrong code. Try again.';

  @override
  String get codeErrorExpired => 'This code has expired. Request a new one.';

  @override
  String get codeErrorTooMany => 'Too many attempts. Please try again later.';

  @override
  String get nameTitle => 'What should we call you?';

  @override
  String get nameBody => 'Optional — we’ll use it to greet you.';

  @override
  String get nameHint => 'Your name';

  @override
  String get actionSkip => 'Skip';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Top up';

  @override
  String get orders => 'Orders';

  @override
  String get inviteFriends => 'Invite friends';

  @override
  String get myDevices => 'My devices';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirmTitle => 'Sign out?';

  @override
  String get signOutConfirmBody =>
      'Are you sure you want to sign out of your account?';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get notifEsimTitle => 'Notifications';

  @override
  String get notifEsimBody => 'eSIM status, balance and data usage';

  @override
  String get notifNewsTitle => 'News & offers';

  @override
  String get notifNewsBody => 'Discounts and new countries';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobile internet for travel';

  @override
  String get aboutApp => 'About the app';

  @override
  String get devicesTitle => 'My devices';

  @override
  String get devicesNote => 'Manage the devices signed in to your account.';

  @override
  String get deviceRemove => 'Remove device';

  @override
  String get deviceRemoveTitle => 'Remove this device?';

  @override
  String deviceRemoveBody(String device) {
    return 'Sign out of Waysim on $device? You can sign in again on that device.';
  }

  @override
  String get deviceRemoved => 'Device removed.';

  @override
  String get deviceThis => 'This device';

  @override
  String deviceLastSeen(String ago) {
    return 'Last active $ago';
  }

  @override
  String get deleteTitle => 'Delete account';

  @override
  String get deleteWarnTitle => 'This can’t be undone';

  @override
  String deleteBullet1(String balance) {
    return 'Your balance ($balance) and bonuses will be lost.';
  }

  @override
  String get deleteBullet2 =>
      'Plans that aren’t installed yet will be cancelled without a refund.';

  @override
  String get deleteBullet3 =>
      'eSIMs that are already installed keep working until the plan ends.';

  @override
  String get deleteBullet4 =>
      'Personal data is anonymized within 30 days. Payment records are kept for as long as the law requires.';

  @override
  String get deleteRefundNote =>
      'Want a refund of an unused top-up? Contact support before deleting.';

  @override
  String get deleteSupportLink => 'Contact support';

  @override
  String deleteCodeBody(String email) {
    return 'Enter the 6-digit code we sent to $email to confirm.';
  }

  @override
  String get deleteConfirm => 'Delete my account';

  @override
  String get deleteDone => 'Account deleted';

  @override
  String get topUpTitle => 'Top up balance';

  @override
  String get topUpCurrentBalance => 'Current balance';

  @override
  String get topUpChooseAmount => 'Choose amount';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Enter an amount from $min to $max';
  }

  @override
  String get topUpMethod => 'Payment method';

  @override
  String get topUpNote =>
      'Your balance is spent only on eSIM plans and can’t be withdrawn. An unused top-up can be refunded under the Refund Policy. The payment service may charge a fee.';

  @override
  String topUpButton(String amount) {
    return 'Top up $amount';
  }

  @override
  String get contactsTitle => 'Contact us';

  @override
  String get topUpDoneTitle => 'Balance topped up';

  @override
  String topUpDoneBody(String amount) {
    return '$amount was added to your balance.';
  }

  @override
  String get actionDone => 'Done';

  @override
  String get topUpExpiredTitle => 'Payment expired';

  @override
  String get topUpExpiredBody =>
      'This payment wasn’t completed. Start again to pay.';

  @override
  String get actionTryAgain => 'Try again';

  @override
  String get ordersTitle => 'Orders';

  @override
  String get ordersTabPurchases => 'Purchases';

  @override
  String get ordersTabTopUps => 'Top-ups';

  @override
  String get ordersTabActivity => 'Activity';

  @override
  String get ordersEmptyPurchases => 'No purchases yet';

  @override
  String get ordersEmptyTopUps => 'No top-ups yet';

  @override
  String get ordersEmptyActivity => 'No balance activity yet';

  @override
  String get paymentDetailTitle => 'Payment details';

  @override
  String get paymentDetailTransaction => 'Transaction details';

  @override
  String get orderDetailTitle => 'Order details';

  @override
  String get activityDetailTitle => 'Activity details';

  @override
  String get detailOrderNumber => 'Order number';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Package';

  @override
  String get detailFailureReason => 'Failure reason';

  @override
  String get detailCompletedAt => 'Completed at';

  @override
  String get detailEsimId => 'eSIM ID';

  @override
  String get detailOrderId => 'Order ID';

  @override
  String get detailViewEsim => 'View eSIM';

  @override
  String get detailType => 'Type';

  @override
  String get detailNote => 'Note';

  @override
  String get detailBalanceAfter => 'Balance after';

  @override
  String get detailReference => 'Related record';

  @override
  String get detailEntryId => 'Activity ID';

  @override
  String get detailViewReference => 'View related details';

  @override
  String get paymentDetailTopUpAmount => 'Top-up amount';

  @override
  String get paymentDetailNumber => 'Payment number';

  @override
  String get paymentDetailDate => 'Created';

  @override
  String get paymentDetailCredited => 'Added to balance';

  @override
  String get paymentDetailCreditedAt => 'Credited';

  @override
  String get paymentDetailId => 'Payment ID';

  @override
  String get paymentDetailReview =>
      'This payment needs a manual review before the balance can be updated.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Order $number · $date';
  }

  @override
  String get orderCompleted => 'Completed';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Package top-up · $place +$plan';
  }

  @override
  String get referralTitle => 'Invite friends';

  @override
  String referralHeroTitle(String reward) {
    return 'Get $reward for every friend';
  }

  @override
  String referralHeroBody(String reward) {
    return 'A friend signs up with your code — you get $reward added to your balance.';
  }

  @override
  String get referralYourCode => 'Your code';

  @override
  String get referralShare => 'Share invite';

  @override
  String referralShareText(String code) {
    return 'Traveling soon? Explore eSIM plans with Waysim. Use my invite code when you sign up:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Traveling soon? Explore eSIM plans with Waysim. Sign up using my invite link:\n$link\n\nInvite code: $code';
  }

  @override
  String get referralStatInvited => 'Invited';

  @override
  String get referralStatCredited => 'Credited';

  @override
  String get referralStatPending => 'Under review';

  @override
  String get referralStatRejected => 'Rejected';

  @override
  String get referralRulesTitle => 'Rules';

  @override
  String get referralRule1 =>
      'The bonus can only be spent on eSIM plans and can’t be withdrawn.';

  @override
  String get referralRule2 =>
      'Only new Waysim users count — one bonus per device.';

  @override
  String get referralRule3 => 'No more than 10 bonuses a month.';

  @override
  String get referralRule4 =>
      'Invitations are checked automatically. Inviting yourself and fake accounts are rejected.';

  @override
  String get referralRule5 =>
      'The bonus amount is fixed when your friend signs up.';

  @override
  String get referralFullTerms => 'Full terms';

  @override
  String get referralYourInvites => 'Your invites';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward credited';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Signed up: $date';
  }

  @override
  String get referralEmpty => 'No invitations yet';

  @override
  String get supportSheetTitle => 'How can we help?';

  @override
  String get supportAiTitle => 'Online AI chat';

  @override
  String get supportAiBody => 'Instant answers 24/7';

  @override
  String get supportMailTitle => 'Write to us';

  @override
  String get supportMailBody => 'A person will reply by e-mail';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — request, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Describe your question here.\n\n— Technical details —\nID: $id\nApp: $app\nSystem: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'No mail app found. Our address is $email.';
  }

  @override
  String get actionCopyAddress => 'Copy address';

  @override
  String get chatTitle => 'Waysim assistant';

  @override
  String get chatBadge => 'AI-powered';

  @override
  String get chatDisclaimer =>
      'AI can make mistakes. It can’t see your payments or change your balance. Don’t send passwords or card details.';

  @override
  String get chatGreeting =>
      'Hi! I’m the Waysim AI assistant. Ask me about choosing a plan, installing an eSIM or connecting abroad.';

  @override
  String get chatChipInstall => 'How do I install an eSIM?';

  @override
  String get chatChipChoose => 'Which plan should I choose?';

  @override
  String get chatChipNetwork => 'My eSIM won’t connect';

  @override
  String get chatNotHelped => 'Didn’t help?';

  @override
  String get chatContactHuman => 'Contact support';

  @override
  String get chatInputHint => 'Type a message';

  @override
  String get chatHistoryNote => 'Chat history is kept for 30 days';

  @override
  String get updateRequiredTitle => 'Please update the app';

  @override
  String get updateRequiredBody =>
      'This version is no longer supported. Update Waysim to keep buying and using your eSIMs.';

  @override
  String get updateRequiredAction => 'Update';

  @override
  String get integrityWarningTitle => 'This device can’t earn referral bonuses';

  @override
  String get integrityWarningBody =>
      'Your phone looks modified (root, jailbreak or emulator). Everything else works as usual.';

  @override
  String get noConnectionTitle => 'You\'re offline';

  @override
  String get noConnectionBody =>
      'Waysim needs the internet to load plans and your eSIMs. Check Wi‑Fi or mobile data and try again.';

  @override
  String get noConnectionWaiting => 'Waiting for a connection…';

  @override
  String get noConnectionContinue => 'Continue offline';

  @override
  String get statusSuspended => 'Suspended';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusRevoked => 'Revoked';

  @override
  String get statusFailed => 'Failed';

  @override
  String get paymentReview => 'Payment under review';

  @override
  String get paymentPending => 'Pending';

  @override
  String get supportTeam => 'Support team';

  @override
  String get supportLiveDisclaimer =>
      'Your messages go to the Waysim support team.';

  @override
  String get supportLiveGreeting =>
      'Send us your question about Waysim or your eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Invalid invitation code. Check it and try again.';

  @override
  String get paymentFailed => 'Payment not completed';

  @override
  String get paymentFailedBody =>
      'This payment did not complete. Contact support if you were charged.';

  @override
  String get activationOnInstall => 'Starts when the eSIM is installed.';

  @override
  String get notifPromptTitle =>
      'Allow notifications for the best Waysim experience';

  @override
  String get notifPromptBody =>
      'Get alerts like low data warnings. We\'ll also send occasional deals and offers — you can change your notification preferences anytime from your profile.';

  @override
  String get notifPromptLater => 'Maybe later';

  @override
  String get notifPromptEnable => 'Turn on';

  @override
  String get compatNoRow => 'Your device doesn\'t support eSIMs';

  @override
  String get compatNoSheetTitle => 'Check your device';

  @override
  String get compatNoBody =>
      'You might not be able to use Waysim on this device.';

  @override
  String get compatNoOtherLead => 'If you\'re buying for another device, just ';

  @override
  String get compatNoOtherBold =>
      'make sure it supports eSIMs and is not locked to a carrier or network.';

  @override
  String get compatYesRow => 'Your device supports eSIMs';

  @override
  String get compatYesLead =>
      'Great! If you got your device through a mobile provider, ';

  @override
  String get compatYesBold =>
      'make sure it’s not locked to a carrier or network.';

  @override
  String get compatLockTitle =>
      'How to check if your device is locked to a carrier or network';

  @override
  String get compatLockIos =>
      'Open Settings → General → About. Carrier Lock should say “No SIM restrictions”. A carrier lock can prevent a travel eSIM from working.';

  @override
  String get compatLockAndroid =>
      'Open your device settings and look for SIM, carrier, or network lock (for example Settings → Connections → SIM manager). If it shows no lock or restrictions, you’re good to go!';

  @override
  String get compatLockTip =>
      'If it shows a lock or restrictions, you may need to contact your mobile provider.';

  @override
  String get compatNoCheckDevices => 'Check supported devices';

  @override
  String get installTroubleTitle => 'Install not working?';

  @override
  String get installTroubleStep1 => 'Use a stable Wi-Fi and turn off VPN.';

  @override
  String get installTroubleStep2 =>
      'Check Settings → Cellular first. If the eSIM is already there, don’t delete it. If it isn’t there and no invalid-code error appeared, restart the phone and try once more.';

  @override
  String get installTroubleStepResetIos =>
      'Only if Wi-Fi or mobile data itself is failing: Settings → General → Transfer or Reset iPhone → Reset → Reset Network Settings. This removes saved Wi-Fi passwords. It cannot fix an invalid eSIM code.';

  @override
  String get installTroubleStepResetAndroid =>
      'Only if Wi-Fi or mobile data itself is failing: Settings → System → Reset options → Reset Wi-Fi, mobile & Bluetooth. This removes saved Wi-Fi passwords. It cannot fix an invalid eSIM code.';

  @override
  String get installTroubleStep4 =>
      'If your phone says the code is no longer valid, stop retrying the same QR or manual code. Contact support for a replacement; do not delete an eSIM already on your phone.';

  @override
  String get installTroubleStep5 =>
      'Still no luck? Contact support from the app.';

  @override
  String installStuckTitle(int minutes) {
    return 'Installing for $minutes min already';
  }

  @override
  String get installStuckBody =>
      'Close the installer and check Settings → Cellular. If your phone says the code is no longer valid, contact support for a replacement. Resetting network settings will not renew the code.';

  @override
  String get installStuckRestart => 'Restart timer';

  @override
  String get installCancelledByProvider =>
      'This eSIM is marked as cancelled. Resetting network settings cannot restore its code. Contact support for help.';

  @override
  String get installNetworkResetGuide => 'Network reset steps';

  @override
  String get installNetworkResetWarning =>
      'Reset Network Settings does not delete stored eSIMs. It removes saved Wi-Fi passwords and resets cellular, VPN and APN settings, so your current connection may stop temporarily. Do not choose Delete All eSIMs.';

  @override
  String get installNetworkResetSettingsHint =>
      'On iPhone, this opens Waysim settings. Tap Settings at the top left, then General → Transfer or Reset iPhone → Reset → Reset Network Settings.';

  @override
  String get installResetStep1 => 'Open the iPhone Settings app';

  @override
  String get installResetStep2 => 'General';

  @override
  String get installResetStep3 => 'Transfer or Reset iPhone';

  @override
  String get installResetStep4 => 'Reset';

  @override
  String get installResetStep5 => 'Reset Network Settings';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Is the eSIM installed? If it is stuck, open the app for the fix steps.';

  @override
  String get installOpenSettings => 'Open Settings';

  @override
  String get installOpenSettingsHint => 'Opens your phone’s Settings.';

  @override
  String get cardWaitingTitle => 'Confirming your payment';

  @override
  String get cardWaitingBody =>
      'This usually takes a few seconds. The screen updates by itself.';

  @override
  String get cardProcessingTitle => 'Payment is processing';

  @override
  String get cardProcessingBody =>
      'It is taking longer than usual. You can close this screen — we’ll send a notification when the payment goes through.';

  @override
  String get cardFailedBody =>
      'The payment didn’t go through. Try again or use another card.';

  @override
  String get cardOnBalanceBody =>
      'We couldn’t place the order, so your payment was added to your balance. Choose a plan again and pay from the balance.';

  @override
  String get paymentRefunded => 'Refunded';

  @override
  String get paymentCardRefund => 'Refund to card';

  @override
  String get paymentOrderTitle => 'eSIM purchase';

  @override
  String get orderTopUpTitle => 'Balance top-up';

  @override
  String get onboardingLandedTitle => 'You’ve landed.\nThe internet hasn’t.';

  @override
  String get onboardingLandedBody =>
      'The map won’t load, you can’t call a taxi, and the airport Wi-Fi wants you to sign up again.';

  @override
  String get onboardingLandedAction => 'Sounds familiar. What now?';

  @override
  String get onboardingWhereTitle => 'Where to?';

  @override
  String get onboardingWhereBody =>
      'More than 200 countries and regions. Pick a destination and a plan in a couple of taps.';

  @override
  String get onboardingEsimTitle => 'No plastic.\nNo paper clip.';

  @override
  String get onboardingEsimBody =>
      'The eSIM installs right from the app in a couple of minutes. Easiest at home, on Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'Landed —\nand already online';

  @override
  String get onboardingOnlineBody =>
      'Turn on your Waysim eSIM, and maps, chats and taxis work right away.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Let’s go';

  @override
  String topUpStorePrice(String price) {
    return 'You pay $price';
  }

  @override
  String get topUpUnavailable =>
      'Top-ups are temporarily unavailable. Try again later.';

  @override
  String get achievements => 'Achievements';

  @override
  String get friends => 'Friends';

  @override
  String get myTickets => 'My tickets';

  @override
  String levelLabel(int level) {
    return 'Level $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coins',
      one: '$count coin',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Your year ends on $date. Time left: $days. Then levels start over.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'eSIMs left to level $level: $count';
  }

  @override
  String get levelTop => 'You completed the whole route';

  @override
  String levelNeed(int count) {
    return 'eSIMs to install: $count';
  }

  @override
  String get levelsTitle => 'Levels';

  @override
  String get ticketsEmpty =>
      'A ticket appears when you install an eSIM. Tickets never reset.';

  @override
  String get allTickets => 'All tickets';

  @override
  String get statTrips => 'Trips';

  @override
  String get statData => 'Data';

  @override
  String get statDays => 'Days online';

  @override
  String get rulesTitle => 'What counts';

  @override
  String ruleLevel(String price) {
    return 'eSIMs from $price that you bought with money and installed count towards your level.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'When a friend installs your gift from $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Friend you invited, after their first eSIM from $price: $inviter for you, $invitee for them. Paid invitations per year: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'After the last level, an eSIM from $price for a new country brings $coins. Each country once a year.';
  }

  @override
  String ruleCoins(String price) {
    return '1 coin = $price. Coins are for eSIMs only: they cannot be cashed out or sent to anyone.';
  }

  @override
  String get ruleOrder =>
      'An order paid with coins does not add to your level or bring new coins.';

  @override
  String get ruleRefund =>
      'On a refund, spent coins come back and rewards earned with that eSIM are taken back.';

  @override
  String get ruleReset =>
      'Levels start over once a year. Coins and tickets stay.';

  @override
  String get coinHistory => 'History';

  @override
  String get coinHistoryEmpty => 'No coins yet';

  @override
  String get coinSpend => 'Spend on an eSIM';

  @override
  String get coinKindLevel => 'New level';

  @override
  String get coinKindGift => 'Gift installed';

  @override
  String get coinKindReferral => 'Invitation';

  @override
  String get coinKindCountry => 'New country';

  @override
  String get coinKindSpend => 'Paid with coins';

  @override
  String get coinKindReturn => 'Coins returned';

  @override
  String get coinKindClawback => 'Reward taken back';

  @override
  String get coinKindAdjustment => 'Adjustment';

  @override
  String get yourFriendId => 'Your ID for friends';

  @override
  String get addFriend => 'Add a friend';

  @override
  String get friendIdHint =>
      'Enter your friend\'s ID. It is at the top of their profile.';

  @override
  String get friendIdField => 'Friend\'s ID';

  @override
  String get actionFind => 'Find';

  @override
  String get friendNotFound => 'There is no such ID. Check it and try again.';

  @override
  String get sendRequest => 'Send request';

  @override
  String get requestSent => 'Request sent';

  @override
  String get friendRequestIncoming => 'wants to add you as a friend';

  @override
  String get alreadyFriends => 'You are already friends';

  @override
  String get thisIsYou => 'This is your own ID';

  @override
  String get actionAccept => 'Accept';

  @override
  String get actionDecline => 'Decline';

  @override
  String get actionCancelRequest => 'Cancel request';

  @override
  String get friendsEmptyTitle => 'Travel together';

  @override
  String get friendsEmptyBody =>
      'Add friends by ID, see their levels and send them eSIMs as gifts.';

  @override
  String get friendRemove => 'Remove from friends';

  @override
  String get friendBlock => 'Block';

  @override
  String get friendUnblock => 'Unblock';

  @override
  String friendRemoveBody(String name) {
    return '$name will disappear from your friends.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name will not be able to send you requests or gifts.';
  }

  @override
  String get blockedTitle => 'Blocked';

  @override
  String get blockedEmpty => 'You have not blocked anyone';

  @override
  String get giveEsim => 'Give an eSIM';

  @override
  String get myGifts => 'My gifts';

  @override
  String get giftsSent => 'Sent';

  @override
  String get giftsReceived => 'Received';

  @override
  String get giftsEmpty => 'No gifts yet';

  @override
  String giftTo(String name) {
    return 'for $name';
  }

  @override
  String giftFrom(String name) {
    return 'Gift from $name';
  }

  @override
  String get giftStatusPending => 'Waiting';

  @override
  String giftSentYou(String name) {
    return '$name sent you a gift';
  }

  @override
  String get giftOpen => 'Open the gift';

  @override
  String get giftDaysStart => 'The days start when you connect there.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins when $name installs it';
  }

  @override
  String get giftOnTheWay => 'The gift is on its way';

  @override
  String giftNotified(String name) {
    return '$name has just been notified.';
  }

  @override
  String giftSentTo(String name) {
    return 'Gift for $name is sent';
  }

  @override
  String get someFriend => 'a friend';

  @override
  String get checkoutForFriend => 'This eSIM is for a friend';

  @override
  String get checkoutOneMore => 'One more for a friend';

  @override
  String get checkoutChooseFriend => 'Choose a friend';

  @override
  String get checkoutNoFriends => 'Add a friend first to send a gift.';

  @override
  String giftPaper(int number) {
    return 'Gift paper $number';
  }

  @override
  String get giftMessage => 'Add a note';

  @override
  String checkoutUseCoins(int count) {
    return 'Use Way Coin: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Covers $value of $price';
  }

  @override
  String get checkoutYourEsim => 'Your eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Gift for $name';
  }

  @override
  String get checkoutToPay => 'To pay';

  @override
  String checkoutPayCoins(int count) {
    return 'Pay with Way Coin: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return '$name\'s phone may not support eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 to your level after installing';

  @override
  String get checkoutTooCheap =>
      'This eSIM is too cheap to count for levels and coins';

  @override
  String get errorNotFriends => 'You can send gifts only to friends.';

  @override
  String get errorFriendBlocked => 'This person is blocked.';

  @override
  String get errorFriendLimit => 'You have reached the friend limit.';

  @override
  String get errorGiftUnavailable => 'This gift is not available.';

  @override
  String get errorInsufficientCoins => 'Not enough Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'You are now: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'A new ticket: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name installed your gift';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'You have $coins now.';
  }

  @override
  String get eventSeasonTitle => 'A new year, a new route';

  @override
  String eventSeasonBody(int level) {
    return 'You finished at level $level. Levels start again, and so do the rewards.';
  }

  @override
  String get eventSeasonKeep => 'Your coins and tickets stay.';

  @override
  String referralCoinsHero(String coins) {
    return 'Get $coins for a friend';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Your friend gets $coins. You both get coins after their first eSIM from $price is installed.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Rewarded invitations per year: $count';
  }

  @override
  String get scanQr => 'Scan a QR code';

  @override
  String get scanQrNoCamera =>
      'No access to the camera. Allow it in the phone\'s settings, or enter the ID.';

  @override
  String get friendQrHint => 'Your friend can scan this code to add you';

  @override
  String get photoTitle => 'Profile photo';

  @override
  String get photoVisible => 'Your friends see it.';

  @override
  String get photoChoose => 'Choose a photo';

  @override
  String get photoRemove => 'Remove the photo';

  @override
  String get photoFailed => 'The photo could not be opened. Try another one.';
}
