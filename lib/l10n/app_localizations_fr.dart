// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Accueil';

  @override
  String get tabMyEsim => 'Mes eSIM';

  @override
  String get tabProfile => 'Profil';

  @override
  String greetingNamed(String name) {
    return 'Bonjour, $name !';
  }

  @override
  String get greeting => 'Bonjour !';

  @override
  String get signIn => 'Se connecter';

  @override
  String get searchHint => 'Où avez-vous besoin d’une eSIM ?';

  @override
  String get supportFabLabel => 'Aide';

  @override
  String get homeLocal => 'Locales';

  @override
  String get homeRegional => 'Régionales';

  @override
  String priceFrom(String price) {
    return 'dès $price';
  }

  @override
  String get myEsimTitle => 'Mes eSIM';

  @override
  String get myEsimCurrent => 'Actuelles';

  @override
  String get myEsimArchive => 'Archives';

  @override
  String get myEsimEmptyTitle => 'Aucune eSIM pour l’instant';

  @override
  String get myEsimEmptyBody =>
      'Achetez un forfait pour votre voyage : cela ne prend que quelques minutes.';

  @override
  String get buyEsim => 'Obtenir une eSIM';

  @override
  String get howEsimWorks => 'Comment fonctionne l’eSIM';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileGuestTitle => 'Connectez-vous pour acheter des eSIM';

  @override
  String get profileGuestBody =>
      'Vos achats, votre solde et vos eSIM sont enregistrés dans votre compte.';

  @override
  String get signUp => 'S’inscrire';

  @override
  String get settings => 'Réglages';

  @override
  String get more => 'Plus';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get offlineBanner => 'Pas de connexion';

  @override
  String get errorNetwork =>
      'Pas de connexion internet. Vérifiez votre réseau et réessayez.';

  @override
  String get errorTimeout => 'Délai dépassé. Veuillez réessayer.';

  @override
  String get errorServer =>
      'Un problème est survenu de notre côté. Réessayez plus tard.';

  @override
  String get errorUnauthorized => 'Votre session a expiré. Reconnectez-vous.';

  @override
  String get signedOutOnDevice =>
      'Votre session a été fermée sur cet appareil. Reconnectez-vous.';

  @override
  String get errorNotFound => 'Nous n’avons pas trouvé ce que vous cherchiez.';

  @override
  String get errorUnknown => 'Une erreur s’est produite. Veuillez réessayer.';

  @override
  String get actionCopy => 'Copier';

  @override
  String get toastCopied => 'Copié';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionClose => 'Fermer';

  @override
  String get actionGotIt => 'Compris';

  @override
  String get actionLater => 'Plus tard';

  @override
  String get actionPasteCode => 'Coller le code';

  @override
  String get settingsGallery => 'Galerie de design (debug)';

  @override
  String unitGb(String value) {
    return '$value Go';
  }

  @override
  String unitMb(String value) {
    return '$value Mo';
  }

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Illimité';

  @override
  String dailyAllowance(String size) {
    return '$size par jour';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Illimité · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pays',
      one: '$count pays',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Qu’est-ce que l’eSIM ?';

  @override
  String get bannerEsimBody =>
      'Une SIM numérique : activée en quelques minutes, sans plastique';

  @override
  String get bannerEsimAction => 'Comment ça marche →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Invitez un ami et recevez $reward';
  }

  @override
  String get bannerInviteAction => 'Inviter →';

  @override
  String get bannerTravelTitle => 'Internet à chaque voyage';

  @override
  String get bannerTravelBody =>
      'Forfaits locaux pour les destinations populaires';

  @override
  String get bannerTravelAction => 'Voir les pays →';

  @override
  String get catalogEmpty => 'Aucune destination pour l’instant';

  @override
  String get searchRecent => 'Recherches récentes';

  @override
  String get searchClear => 'Effacer';

  @override
  String get searchCountries => 'Pays';

  @override
  String get searchRegions => 'Régions';

  @override
  String searchNoResults(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get searchNoResultsHint =>
      'Essayez un nom ou un code de pays : « Turquie », « US ».';

  @override
  String get searchBack => 'Retour';

  @override
  String get compatSheetTitle => 'Mon téléphone est-il compatible eSIM ?';

  @override
  String get compatSheetIos =>
      'Waysim ne peut pas vérifier automatiquement la présence d’une eSIM sur cet iPhone. Certaines variantes régionales utilisent deux cartes SIM physiques ; un forfait eSIM pourrait donc ne pas fonctionner sur ce téléphone.';

  @override
  String get compatSheetAndroid =>
      'Waysim n’a pas pu vérifier la disponibilité de l’eSIM sur cet appareil. Consultez les caractéristiques du fabricant avant d’acheter un forfait.';

  @override
  String get compatUnverifiedRow => 'Compatibilité eSIM non vérifiée';

  @override
  String get compatModelSupportedRow =>
      'L’iPhone 12 Pro prend en charge l’eSIM dans la plupart des régions';

  @override
  String get compat12ProSheet =>
      'Les iPhone 12 Pro A2341, A2406 et A2407 prennent en charge l’eSIM. La version A2408 vendue en Chine continentale, à Hong Kong et à Macao utilise deux cartes SIM physiques. iOS ne communique pas ce numéro de modèle régional à Waysim.';

  @override
  String get compatWarningTitle =>
      'Votre téléphone n’est peut-être pas compatible eSIM';

  @override
  String get compatWarningBody =>
      'Vous pouvez quand même acheter ce forfait, mais l’eSIM ne fonctionnera pas sur un téléphone non compatible. Continuer malgré tout ?';

  @override
  String get actionContinueAnyway => 'Continuer malgré tout';

  @override
  String get packagesUnlimited => 'Illimités';

  @override
  String get packagesLimited => 'Limités';

  @override
  String get packagesChoose => 'Choisissez un forfait';

  @override
  String get esimActivatingNote =>
      'Dans certains pays, l’eSIM ne s’active qu’à votre arrivée, quand votre téléphone trouve un réseau local. D’ici là, Réglages peut afficher « Activation… ». C’est normal : ne supprimez pas l’eSIM.';

  @override
  String get packagesEmpty => 'Aucun forfait dans cette catégorie';

  @override
  String get packageDetailsLink => 'Détails du forfait';

  @override
  String buyFor(String price) {
    return 'Acheter pour $price';
  }

  @override
  String get purchaseDisclaimer =>
      'En passant commande, vous confirmez que votre appareil est compatible eSIM et n’est pas verrouillé par un opérateur.';

  @override
  String get oneTimePurchase =>
      'Achat unique : sans abonnement ni renouvellement automatique.';

  @override
  String get detailCoverage => 'Couverture';

  @override
  String get detailData => 'Données';

  @override
  String detailDataFull(String size) {
    return '$size à pleine vitesse';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Illimité, $size par jour à pleine vitesse';
  }

  @override
  String get detailValidity => 'Validité';

  @override
  String get detailValidityNote =>
      'Démarre à la première connexion de l’eSIM à un réseau sur place';

  @override
  String get detailNetwork => 'Réseau';

  @override
  String get detailHotspot => 'Partage de connexion';

  @override
  String get detailTopUp => 'Recharge';

  @override
  String get detailCalls => 'Appels et SMS';

  @override
  String get detailInstall => 'Installation';

  @override
  String get detailAvailable => 'Disponible';

  @override
  String get detailUnavailable => 'Non disponible';

  @override
  String get detailDataOnly => 'Données uniquement';

  @override
  String get detailCallsIncluded => 'Inclus';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sous $count jours',
      one: 'Sous $count jour',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Pays couverts';

  @override
  String get confirmTitle => 'Confirmer l’achat';

  @override
  String get confirmPrice => 'Prix';

  @override
  String get confirmBalanceNow => 'Solde actuel';

  @override
  String get confirmBalanceAfter => 'Solde après l’achat';

  @override
  String get confirmConsent =>
      'Je souhaite que l’eSIM soit émise immédiatement et je comprends que je ne pourrai pas annuler l’achat une fois installée. Achat unique : sans abonnement ni renouvellement automatique.';

  @override
  String confirmPay(String price) {
    return 'Payer $price';
  }

  @override
  String get insufficientTitle => 'Solde insuffisant';

  @override
  String insufficientBody(String missing) {
    return 'Il vous manque $missing pour acheter ce forfait.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Recharger $amount';
  }

  @override
  String get orderPreparing => 'Préparation de votre eSIM…';

  @override
  String get orderPreparingHint => 'Cela prend généralement quelques secondes.';

  @override
  String get orderSlow =>
      'Cela prend plus de temps que d’habitude. Nous vous enverrons une notification dès que votre eSIM sera prête.';

  @override
  String get orderFailedTitle => 'La commande n’a pas pu aboutir';

  @override
  String get orderFailedBody =>
      'Si vous avez été débité, la somme a été remboursée sur votre solde.';

  @override
  String orderPriceChanged(String price) {
    return 'Le prix est passé à $price. Vérifiez et réessayez.';
  }

  @override
  String get orderBackToPlans => 'Retour aux forfaits';

  @override
  String get actionGoToMyEsim => 'Aller à Mes eSIM';

  @override
  String get esimReadyTitle => 'Votre eSIM est prête !';

  @override
  String get esimReadyBody =>
      'Installez-la maintenant, tant que vous avez le Wi-Fi. Les jours du forfait ne comptent qu’à la connexion sur place.';

  @override
  String get esimInstall => 'Installer l’eSIM';

  @override
  String get maintenanceBanner =>
      'Les achats et recharges sont temporairement suspendus.';

  @override
  String get errorMaintenance =>
      'Les achats sont temporairement suspendus. Réessayez plus tard.';

  @override
  String get errorPackageUnavailable => 'Ce forfait n’est plus disponible.';

  @override
  String get errorOrderFailed =>
      'La commande n’a pas pu aboutir. Si vous avez été débité, la somme a été remboursée sur votre solde.';

  @override
  String get errorTooManyRequests =>
      'Trop de requêtes. Veuillez patienter un instant.';

  @override
  String get errorOtpDailyLimit =>
      'Vous avez atteint la limite quotidienne de codes de connexion pour cet e-mail. Réessayez demain.';

  @override
  String get errorAppCheckFailed =>
      'Impossible de vérifier cette copie de l’application. Mettez Waysim à jour ou réessayez plus tard.';

  @override
  String get errorBoundToOtherDevice =>
      'Cette eSIM est déjà liée à un autre appareil.';

  @override
  String get agoJustNow => 'à l’instant';

  @override
  String agoMinutes(int count) {
    return 'il y a $count min';
  }

  @override
  String agoHours(int count) {
    return 'il y a $count h';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a $count jour',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Solde';

  @override
  String get statusProvisioning => 'En cours';

  @override
  String get statusNotInstalled => 'Non installée';

  @override
  String get statusInstalled => 'Installée';

  @override
  String get statusActive => 'Active';

  @override
  String get statusUsedUp => 'Épuisée';

  @override
  String get statusExpired => 'Expirée';

  @override
  String get statusFailedRefunded => 'Échec, remboursé';

  @override
  String get myEsimArchiveEmpty => 'Aucun élément archivé';

  @override
  String esimLeftOf(String left, String total) {
    return '$left restants sur $total';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours restants',
      one: '$count jour restant',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Installer avant le $date';
  }

  @override
  String get esimValidityFromFirst =>
      'La validité démarre à la première connexion';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Mis à jour $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Mis à jour $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pays',
      one: '$count pays',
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
  String get howTitle => 'Comment fonctionne l’eSIM';

  @override
  String get howStep1Title => 'Choisissez un forfait';

  @override
  String get howStep1Body =>
      'Trouvez votre destination et choisissez les données et le nombre de jours.';

  @override
  String get howStep2Title => 'Payez le forfait';

  @override
  String get howStep2Body =>
      'Payez par carte ou avec votre solde, en un seul geste.';

  @override
  String get howStep3Title => 'Installez avant de partir';

  @override
  String get howStep3Body =>
      'Scannez le code QR ou installez en un geste tant que vous avez le Wi-Fi. Ne supprimez pas l’eSIM ensuite.';

  @override
  String get howStep4Title => 'Activez-la à l’arrivée';

  @override
  String get howStep4Body =>
      'Choisissez l’eSIM Waysim pour les données mobiles et activez l’itinérance des données.';

  @override
  String get esimDetailTitle => 'Détails de l’eSIM';

  @override
  String get installOneTap => 'Installer en un geste';

  @override
  String installOneTapNote(String date) {
    return 'Pour iPhone sous iOS 17.4 ou plus · Installer avant le $date';
  }

  @override
  String get installByQr => 'Installation par code QR';

  @override
  String get installQrNote =>
      'Scannez le code QR avec l’appareil photo du téléphone que vous emporterez : ouvrez cet écran sur un autre appareil ou imprimez le code.';

  @override
  String get installQrRetryNote =>
      'Si l’installation échoue sans message de code invalide, attendez 5 minutes et réessayez une seule fois. Si le code n’est plus valide, contactez l’assistance pour en obtenir un nouveau.';

  @override
  String get installArrivalNote =>
      'L’eSIM se connecte lorsque vous arrivez à destination et que votre téléphone trouve un réseau local.';

  @override
  String get installStuckNote =>
      'L’installation reste bloquée sur « Connexion » ? Fermez-la et vérifiez Réglages → Données mobiles. Si l’eSIM y figure déjà, ne la supprimez pas. Si l’iPhone indique que le code n’est plus valide, cessez de l’utiliser et contactez l’assistance pour en obtenir un nouveau.';

  @override
  String get installAlreadyIssued =>
      'Cette eSIM est déjà indiquée comme installée ou active. Vérifiez Réglages → Données mobiles. Si elle n’y figure pas, son code a peut-être déjà été utilisé : contactez l’assistance pour en obtenir un nouveau. Ne supprimez pas une eSIM déjà présente sur le téléphone.';

  @override
  String get installLinkFailed =>
      'Impossible d’ouvrir l’installation. Utilisez le code QR ou l’installation manuelle ci-dessous.';

  @override
  String get installManual => 'Installation manuelle';

  @override
  String get esimSmdp => 'Adresse SM-DP+';

  @override
  String get esimActivationCode => 'Code d’activation';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Code d’activation complet';

  @override
  String get esimFullActivationCodeHint =>
      'Sur Samsung/Android, choisissez Ajouter une eSIM → Scanner un code QR → Saisir le code d’activation manuellement, puis collez le code complet ci-dessus, en commençant par LPA:1\$. Les intitulés peuvent varier selon le téléphone.';

  @override
  String get installManualIosHint =>
      'Sur iPhone, ouvrez Réglages → Données mobiles → Ajouter une eSIM → Utiliser un code QR → Saisir les informations manuellement. Collez l’adresse SM-DP+ et le code d’activation ci-dessus, et laissez le code de confirmation vide.';

  @override
  String get esimKeepWarning =>
      'Ne supprimez pas l’eSIM du téléphone tant que le forfait est actif. Vous ne pourrez la réinstaller que sur ce même téléphone.';

  @override
  String get esimRoamingWarning =>
      'Pour éviter des frais d’itinérance de votre opérateur, désactivez l’itinérance des données de votre SIM principale.';

  @override
  String get instructionsTitle => 'Instructions';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Connectez-vous au Wi-Fi.';

  @override
  String get iosStep2 =>
      'Ouvrez Réglages → Données mobiles → Ajouter une eSIM.';

  @override
  String get iosStep3 =>
      'Choisissez « Utiliser un code QR » ou « Saisir les informations manuellement ».';

  @override
  String get iosStep4 =>
      'Nommez la ligne « Waysim ». Gardez votre numéro principal pour les appels et iMessage.';

  @override
  String get iosStep5 =>
      'À l’arrivée, activez la ligne Waysim et l’itinérance des données, puis choisissez-la pour les données mobiles.';

  @override
  String get androidStep1 => 'Connectez-vous au Wi-Fi.';

  @override
  String get androidStep2 =>
      'Dans Paramètres, ouvrez le gestionnaire de SIM ou SIM, puis choisissez Ajouter une eSIM (les intitulés varient selon le téléphone).';

  @override
  String get androidStep3 =>
      'Choisissez « Scanner le code QR ». Si vous ne pouvez pas le scanner, touchez la saisie manuelle sous le scanner et collez le code d’activation complet ci-dessus.';

  @override
  String get androidStep4 =>
      'Nommez la ligne « Waysim » et gardez votre SIM principale pour les appels.';

  @override
  String get androidStep5 =>
      'À l’arrivée, activez la ligne Waysim et l’itinérance des données, et utilisez-la pour les données mobiles.';

  @override
  String get usageTitle => 'Consommation de données';

  @override
  String get usageUnlimitedNote =>
      'Forfait illimité : la consommation est indiquée par l’opérateur';

  @override
  String get topUpPackage => 'Recharger le forfait';

  @override
  String get topUpPlansTitle => 'Ajouter des données';

  @override
  String get topUpPlansSubtitle =>
      'Choisissez un forfait à ajouter à cette eSIM';

  @override
  String get topUpPlansEmpty =>
      'Aucun forfait complémentaire n’est disponible pour cette eSIM.';

  @override
  String get topUpAddedTitle => 'Forfait ajouté';

  @override
  String get topUpAddedBody =>
      'Les nouvelles données et jours sont maintenant sur votre eSIM.';

  @override
  String get loginTitle => 'Connexion ou inscription';

  @override
  String get loginBody =>
      'Nous enverrons un code à 6 chiffres par e-mail. Aucun mot de passe nécessaire.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'nom@exemple.com';

  @override
  String get demoAccounts => 'Comptes de test';

  @override
  String get demoNewAccount => 'Nouveau compte';

  @override
  String get demoExistingAccount => 'Compte avec historique';

  @override
  String demoCodeHint(String code) {
    return 'Code de test : $code (aucun e-mail n’est envoyé)';
  }

  @override
  String get inviteLabel => 'Code d’invitation (facultatif)';

  @override
  String get termsConsent =>
      'J’ai 18 ans ou plus et j’accepte les Conditions d’utilisation. Le traitement des données est décrit dans la Politique de confidentialité.';

  @override
  String get termsConsentStart => 'J’ai 18 ans ou plus et j’accepte les ';

  @override
  String get termsOfUseLink => 'Conditions d’utilisation';

  @override
  String get termsConsentMiddle =>
      '. Le traitement des données est décrit dans la ';

  @override
  String get privacyPolicyLink => 'Politique de confidentialité';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Saisissez une adresse e-mail valide';

  @override
  String get loginErrorTerms => 'Acceptez les conditions pour continuer';

  @override
  String get codeTitle => 'Saisissez le code';

  @override
  String get codeInstructions =>
      'Saisissez le code à 6 chiffres pour continuer.';

  @override
  String get codeLabel => 'Code reçu par e-mail';

  @override
  String resendIn(String time) {
    return 'Renvoyer dans $time';
  }

  @override
  String get resendNow => 'Renvoyer';

  @override
  String get changeEmail => 'Modifier l’e-mail';

  @override
  String get checkSpam => 'Pas d’e-mail ? Vérifiez vos courriers indésirables.';

  @override
  String get codeErrorWrong => 'Code incorrect. Réessayez.';

  @override
  String get codeErrorExpired => 'Ce code a expiré. Demandez-en un nouveau.';

  @override
  String get codeErrorTooMany => 'Trop de tentatives. Réessayez plus tard.';

  @override
  String get nameTitle => 'Comment doit-on vous appeler ?';

  @override
  String get nameBody => 'Facultatif : nous l’utiliserons pour vous saluer.';

  @override
  String get nameHint => 'Votre prénom';

  @override
  String get actionSkip => 'Passer';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Recharger';

  @override
  String get orders => 'Commandes';

  @override
  String get inviteFriends => 'Inviter des amis';

  @override
  String get myDevices => 'Mes appareils';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutConfirmTitle => 'Se déconnecter ?';

  @override
  String get signOutConfirmBody =>
      'Voulez-vous vraiment vous déconnecter de votre compte ?';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get notifEsimTitle => 'Notifications';

  @override
  String get notifEsimBody =>
      'Statut de l’eSIM, solde et consommation de données';

  @override
  String get notifNewsTitle => 'Actualités et offres';

  @override
  String get notifNewsBody => 'Réductions et nouveaux pays';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get aboutTagline => 'Internet mobile en voyage';

  @override
  String get aboutApp => 'À propos de l’app';

  @override
  String get devicesTitle => 'Mes appareils';

  @override
  String get devicesNote => 'Gérez les appareils connectés à votre compte.';

  @override
  String get deviceRemove => 'Retirer l’appareil';

  @override
  String get deviceRemoveTitle => 'Retirer cet appareil ?';

  @override
  String deviceRemoveBody(String device) {
    return 'Se déconnecter de Waysim sur $device ? Vous pourrez vous reconnecter sur cet appareil.';
  }

  @override
  String get deviceRemoved => 'Appareil retiré.';

  @override
  String get deviceThis => 'Cet appareil';

  @override
  String deviceLastSeen(String ago) {
    return 'Dernière activité $ago';
  }

  @override
  String get deleteTitle => 'Suppression du compte';

  @override
  String get deleteWarnTitle => 'Cette action est irréversible';

  @override
  String deleteBullet1(String balance) {
    return 'Votre solde ($balance) et vos bonus seront perdus.';
  }

  @override
  String get deleteBullet2 =>
      'Les forfaits non installés seront annulés sans remboursement.';

  @override
  String get deleteBullet3 =>
      'Les eSIM déjà installées fonctionnent jusqu’à la fin du forfait.';

  @override
  String get deleteBullet4 =>
      'Les données personnelles sont anonymisées sous 30 jours. Les justificatifs de paiement sont conservés aussi longtemps que la loi l’exige.';

  @override
  String get deleteRefundNote =>
      'Vous souhaitez le remboursement d’une recharge non utilisée ? Contactez le support avant la suppression.';

  @override
  String get deleteSupportLink => 'Contactez le support';

  @override
  String deleteCodeBody(String email) {
    return 'Saisissez le code à 6 chiffres envoyé à $email pour confirmer.';
  }

  @override
  String get deleteConfirm => 'Supprimer mon compte';

  @override
  String get deleteDone => 'Compte supprimé';

  @override
  String get topUpTitle => 'Recharger le solde';

  @override
  String get topUpCurrentBalance => 'Solde actuel';

  @override
  String get topUpChooseAmount => 'Choisissez le montant';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Saisissez un montant de $min à $max';
  }

  @override
  String get topUpMethod => 'Moyen de paiement';

  @override
  String get topUpNote =>
      'Le solde ne sert qu’à acheter des forfaits eSIM et ne peut pas être retiré. Une recharge non utilisée peut être remboursée selon la Politique de remboursement. Le service de paiement peut prélever des frais.';

  @override
  String topUpButton(String amount) {
    return 'Recharger $amount';
  }

  @override
  String get contactsTitle => 'Nous contacter';

  @override
  String get topUpDoneTitle => 'Solde rechargé';

  @override
  String topUpDoneBody(String amount) {
    return '$amount ont été ajoutés à votre solde.';
  }

  @override
  String get actionDone => 'Terminé';

  @override
  String get topUpExpiredTitle => 'Le paiement a expiré';

  @override
  String get topUpExpiredBody =>
      'Ce paiement n’a pas été finalisé. Recommencez pour payer.';

  @override
  String get actionTryAgain => 'Réessayer';

  @override
  String get ordersTitle => 'Commandes';

  @override
  String get ordersTabPurchases => 'Achats';

  @override
  String get ordersTabTopUps => 'Recharges';

  @override
  String get ordersTabActivity => 'Activité';

  @override
  String get ordersEmptyPurchases => 'Aucun achat pour l’instant';

  @override
  String get ordersEmptyTopUps => 'Aucune recharge pour l’instant';

  @override
  String get ordersEmptyActivity => 'Aucun mouvement de solde pour l’instant';

  @override
  String get paymentDetailTitle => 'Détails du paiement';

  @override
  String get paymentDetailTransaction => 'Détails de la transaction';

  @override
  String get orderDetailTitle => 'Détails de la commande';

  @override
  String get activityDetailTitle => 'Détails de l’activité';

  @override
  String get detailOrderNumber => 'Numéro de commande';

  @override
  String get detailStatus => 'Statut';

  @override
  String get detailPackage => 'Forfait';

  @override
  String get detailFailureReason => 'Motif de l’échec';

  @override
  String get detailCompletedAt => 'Terminé le';

  @override
  String get detailEsimId => 'ID eSIM';

  @override
  String get detailOrderId => 'ID de commande';

  @override
  String get detailViewEsim => 'Voir l’eSIM';

  @override
  String get detailType => 'Type';

  @override
  String get detailNote => 'Note';

  @override
  String get detailBalanceAfter => 'Solde après';

  @override
  String get detailReference => 'Élément associé';

  @override
  String get detailEntryId => 'ID du mouvement';

  @override
  String get detailViewReference => 'Voir les détails associés';

  @override
  String get paymentDetailTopUpAmount => 'Montant de la recharge';

  @override
  String get paymentDetailNumber => 'Numéro de paiement';

  @override
  String get paymentDetailDate => 'Créé le';

  @override
  String get paymentDetailCredited => 'Ajouté au solde';

  @override
  String get paymentDetailCreditedAt => 'Date de crédit';

  @override
  String get paymentDetailId => 'ID du paiement';

  @override
  String get paymentDetailReview =>
      'Ce paiement doit être vérifié manuellement avant la mise à jour du solde.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Commande $number · $date';
  }

  @override
  String get orderCompleted => 'Terminée';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Recharge de forfait · $place +$plan';
  }

  @override
  String get referralTitle => 'Inviter des amis';

  @override
  String referralHeroTitle(String reward) {
    return 'Recevez $reward pour chaque ami';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Un ami s’inscrit avec votre code et vous recevez $reward sur votre solde.';
  }

  @override
  String get referralYourCode => 'Votre code';

  @override
  String get referralShare => 'Partager l’invitation';

  @override
  String referralShareText(String code) {
    return 'Vous partez bientôt ? Découvrez les forfaits eSIM de Waysim. Utilisez mon code d’invitation lors de votre inscription :\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Vous partez bientôt ? Découvrez les forfaits eSIM de Waysim. Inscrivez-vous avec mon lien d’invitation :\n$link\n\nCode d’invitation : $code';
  }

  @override
  String get referralStatInvited => 'Invités';

  @override
  String get referralStatCredited => 'Crédité';

  @override
  String get referralStatPending => 'En vérification';

  @override
  String get referralStatRejected => 'Refusés';

  @override
  String get referralRulesTitle => 'Règles';

  @override
  String get referralRule1 =>
      'Le bonus ne peut servir qu’à acheter des forfaits eSIM et ne peut pas être retiré.';

  @override
  String get referralRule2 =>
      'Seuls les nouveaux utilisateurs Waysim comptent : un bonus par appareil.';

  @override
  String get referralRule3 => 'Pas plus de 10 bonus par mois.';

  @override
  String get referralRule4 =>
      'Les invitations sont vérifiées automatiquement. Les auto-invitations et faux comptes sont refusés.';

  @override
  String get referralRule5 =>
      'Le montant du bonus est fixé à l’inscription de votre ami.';

  @override
  String get referralFullTerms => 'Conditions complètes';

  @override
  String get referralYourInvites => 'Vos invitations';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward crédité';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Inscription : $date';
  }

  @override
  String get referralEmpty => 'Aucune invitation pour l’instant';

  @override
  String get supportSheetTitle => 'Comment pouvons-nous aider ?';

  @override
  String get supportAiTitle => 'Chat IA en ligne';

  @override
  String get supportAiBody => 'Réponses instantanées 24h/24';

  @override
  String get supportMailTitle => 'Écrivez-nous';

  @override
  String get supportMailBody => 'Un conseiller vous répondra par e-mail';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — demande, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Décrivez votre question ici.\n\n— Informations techniques —\nID : $id\nApp : $app\nSystème : $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Aucune application de messagerie trouvée. Notre adresse : $email.';
  }

  @override
  String get actionCopyAddress => 'Copier l’adresse';

  @override
  String get chatTitle => 'Assistant Waysim';

  @override
  String get chatBadge => 'Réponse par IA';

  @override
  String get chatDisclaimer =>
      'L’IA peut se tromper. Elle ne voit pas vos paiements et ne modifie pas votre solde. N’envoyez ni mots de passe ni données de carte.';

  @override
  String get chatGreeting =>
      'Bonjour ! Je suis l’assistant IA de Waysim. Posez-moi vos questions sur le choix d’un forfait, l’installation d’une eSIM ou la connexion à l’étranger.';

  @override
  String get chatChipInstall => 'Comment installer une eSIM ?';

  @override
  String get chatChipChoose => 'Quel forfait choisir ?';

  @override
  String get chatChipNetwork => 'Mon eSIM ne se connecte pas';

  @override
  String get chatNotHelped => 'Ça ne vous a pas aidé ?';

  @override
  String get chatContactHuman => 'Écrire à un conseiller';

  @override
  String get chatInputHint => 'Écrivez un message';

  @override
  String get chatHistoryNote => 'L’historique du chat est conservé 30 jours';

  @override
  String get updateRequiredTitle => 'Veuillez mettre à jour l’application';

  @override
  String get updateRequiredBody =>
      'Cette version n’est plus prise en charge. Mettez Waysim à jour pour continuer à acheter et utiliser vos eSIM.';

  @override
  String get updateRequiredAction => 'Mettre à jour';

  @override
  String get integrityWarningTitle =>
      'Cet appareil ne peut pas obtenir de bonus de parrainage';

  @override
  String get integrityWarningBody =>
      'Votre téléphone semble modifié (root, jailbreak ou émulateur). Tout le reste fonctionne normalement.';

  @override
  String get noConnectionTitle => 'Pas de connexion';

  @override
  String get noConnectionBody =>
      'Waysim a besoin d’internet pour charger les forfaits et vos eSIM. Vérifiez le Wi‑Fi ou les données mobiles puis réessayez.';

  @override
  String get noConnectionWaiting => 'En attente de connexion…';

  @override
  String get noConnectionContinue => 'Continuer hors ligne';

  @override
  String get statusSuspended => 'Suspendue';

  @override
  String get statusCancelled => 'Annulée';

  @override
  String get statusRevoked => 'Révoquée';

  @override
  String get statusFailed => 'Échec';

  @override
  String get paymentReview => 'Paiement en cours de vérification';

  @override
  String get paymentPending => 'En attente';

  @override
  String get supportTeam => 'Équipe d’assistance';

  @override
  String get supportLiveDisclaimer =>
      'Vos messages sont transmis à l’équipe d’assistance Waysim.';

  @override
  String get supportLiveGreeting =>
      'Posez votre question sur Waysim ou votre eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Code d’invitation invalide. Vérifiez-le et réessayez.';

  @override
  String get paymentFailed => 'Paiement non effectué';

  @override
  String get paymentFailedBody =>
      'Ce paiement n’a pas abouti. Contactez le support si vous avez été débité.';

  @override
  String get activationOnInstall => 'Commence à l’installation de l’eSIM.';

  @override
  String get notifPromptTitle =>
      'Activez les notifications pour profiter au mieux de Waysim';

  @override
  String get notifPromptBody =>
      'Recevez des alertes comme celle de données bientôt épuisées. Nous enverrons aussi des offres de temps en temps ; vous pouvez modifier vos préférences à tout moment depuis votre profil.';

  @override
  String get notifPromptLater => 'Plus tard';

  @override
  String get notifPromptEnable => 'Activer';

  @override
  String get compatNoRow => 'Votre appareil ne prend pas en charge l\'eSIM';

  @override
  String get compatNoSheetTitle => 'Vérifiez votre appareil';

  @override
  String get compatNoBody =>
      'Vous ne pourrez peut-être pas utiliser Waysim sur cet appareil.';

  @override
  String get compatNoOtherLead => 'Si vous achetez pour un autre appareil, ';

  @override
  String get compatNoOtherBold =>
      'assurez-vous qu\'il prend en charge l\'eSIM et n\'est pas verrouillé sur un opérateur ou un réseau.';

  @override
  String get compatYesRow => 'Votre appareil est compatible eSIM';

  @override
  String get compatYesLead =>
      'Parfait ! Si vous avez obtenu votre appareil via un opérateur mobile, ';

  @override
  String get compatYesBold =>
      'assurez-vous qu’il n’est pas verrouillé sur un opérateur ou un réseau.';

  @override
  String get compatLockTitle =>
      'Comment vérifier si votre appareil est verrouillé sur un opérateur ou un réseau';

  @override
  String get compatLockIos =>
      'Ouvrez Réglages → Général → Informations. « Verrouillage de l’opérateur » doit indiquer « Aucune restriction de SIM ». Un verrouillage peut empêcher une eSIM de voyage de fonctionner.';

  @override
  String get compatLockAndroid =>
      'Ouvrez les paramètres de l’appareil et cherchez SIM, opérateur ou verrouillage réseau (par exemple Paramètres → Connexions → Gestionnaire de SIM). S’il n’y a ni verrouillage ni restriction, tout est prêt !';

  @override
  String get compatLockTip =>
      'En cas de verrouillage ou de restrictions, vous devrez peut-être contacter votre opérateur mobile.';

  @override
  String get compatNoCheckDevices => 'Voir les appareils compatibles';

  @override
  String get installTroubleTitle => 'L’installation ne marche pas ?';

  @override
  String get installTroubleStep1 =>
      'Utilisez un Wi-Fi stable et désactivez le VPN.';

  @override
  String get installTroubleStep2 =>
      'Vérifiez d’abord Réglages → Données mobiles. Si l’eSIM y figure déjà, ne la supprimez pas. Si elle n’y figure pas et qu’aucune erreur de code invalide n’est apparue, redémarrez le téléphone et réessayez une fois.';

  @override
  String get installTroubleStepResetIos =>
      'Seulement si le Wi-Fi ou les données mobiles ne fonctionnent pas : Réglages → Général → Transférer ou réinitialiser l’iPhone → Réinitialiser → Réinitialiser les réglages réseau. Les mots de passe Wi-Fi enregistrés seront supprimés. Cela ne répare pas un code eSIM invalide.';

  @override
  String get installTroubleStepResetAndroid =>
      'Seulement si le Wi-Fi ou les données mobiles ne fonctionnent pas : Paramètres → Système → Options de réinitialisation → Réinitialiser le Wi-Fi, le mobile et le Bluetooth. Les mots de passe Wi-Fi enregistrés seront supprimés. Cela ne répare pas un code eSIM invalide.';

  @override
  String get installTroubleStep4 =>
      'Si le téléphone indique que le code n’est plus valide, ne réutilisez pas le même QR code ni le code manuel. Contactez l’assistance pour en obtenir un nouveau et ne supprimez pas une eSIM déjà installée.';

  @override
  String get installTroubleStep5 =>
      'Toujours bloqué ? Contactez le support depuis l’application.';

  @override
  String installStuckTitle(int minutes) {
    return 'Installation en cours depuis $minutes min';
  }

  @override
  String get installStuckBody =>
      'Fermez l’installateur et vérifiez Réglages → Données mobiles. Si le téléphone indique que le code n’est plus valide, contactez l’assistance pour en obtenir un nouveau. Réinitialiser le réseau ne renouvelle pas le code.';

  @override
  String get installStuckRestart => 'Relancer le minuteur';

  @override
  String get installCancelledByProvider =>
      'Cette eSIM est indiquée comme annulée. La réinitialisation du réseau ne restaurera pas son code. Contactez l’assistance.';

  @override
  String get installNetworkResetGuide => 'Étapes pour réinitialiser le réseau';

  @override
  String get installNetworkResetWarning =>
      'Réinitialiser les réglages réseau ne supprime pas les eSIM installées. Cette action efface les mots de passe Wi-Fi enregistrés et réinitialise les réglages cellulaires, VPN et APN. La connexion actuelle peut être interrompue temporairement. Ne choisissez pas « Supprimer toutes les eSIM ».';

  @override
  String get installNetworkResetSettingsHint =>
      'Sur iPhone, les réglages de Waysim s’ouvrent d’abord. Touchez Réglages en haut à gauche, puis Général → Transférer ou réinitialiser l’iPhone → Réinitialiser → Réinitialiser les réglages réseau.';

  @override
  String get installResetStep1 => 'Ouvrez l’app Réglages de l’iPhone';

  @override
  String get installResetStep2 => 'Général';

  @override
  String get installResetStep3 => 'Transférer ou réinitialiser l’iPhone';

  @override
  String get installResetStep4 => 'Réinitialiser';

  @override
  String get installResetStep5 => 'Réinitialiser les réglages réseau';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'L’eSIM est-elle installée ? Si elle est bloquée, ouvrez l’app pour voir les étapes.';

  @override
  String get installOpenSettings => 'Ouvrir les réglages';

  @override
  String get installOpenSettingsHint => 'Ouvre les réglages du téléphone.';

  @override
  String get cardWaitingTitle => 'Confirmation de votre paiement';

  @override
  String get cardWaitingBody =>
      'Cela prend généralement quelques secondes. L’écran se met à jour tout seul.';

  @override
  String get cardProcessingTitle => 'Paiement en cours de traitement';

  @override
  String get cardProcessingBody =>
      'Cela prend plus de temps que d’habitude. Vous pouvez fermer cet écran : nous vous enverrons une notification une fois le paiement effectué.';

  @override
  String get cardFailedBody =>
      'Le paiement n’a pas abouti. Réessayez ou utilisez une autre carte.';

  @override
  String get cardOnBalanceBody =>
      'Nous n’avons pas pu passer la commande : votre paiement a été ajouté à votre solde. Choisissez à nouveau un forfait et payez avec le solde.';

  @override
  String get paymentRefunded => 'Remboursé';

  @override
  String get paymentCardRefund => 'Remboursement sur la carte';

  @override
  String get paymentOrderTitle => 'Achat d’eSIM';

  @override
  String get orderTopUpTitle => 'Recharge du solde';

  @override
  String get onboardingLandedTitle => 'Vous êtes arrivé.\nPas Internet.';

  @override
  String get onboardingLandedBody =>
      'La carte ne charge pas, impossible d’appeler un taxi et le Wi-Fi de l’aéroport redemande une inscription.';

  @override
  String get onboardingLandedAction => 'Du déjà-vu. Que faire ?';

  @override
  String get onboardingWhereTitle => 'On va où ?';

  @override
  String get onboardingWhereBody =>
      'Plus de 200 pays et régions. Choisissez une destination et un forfait en quelques gestes.';

  @override
  String get onboardingEsimTitle => 'Sans plastique.\nSans trombone.';

  @override
  String get onboardingEsimBody =>
      'L’eSIM s’installe depuis l’app en quelques minutes. Le plus simple : chez vous, en Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'À peine atterri,\ndéjà connecté';

  @override
  String get onboardingOnlineBody =>
      'Activez votre eSIM Waysim : cartes, messages et taxis fonctionnent aussitôt.';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'C’est parti';

  @override
  String topUpStorePrice(String price) {
    return 'Vous payez $price';
  }

  @override
  String get topUpUnavailable =>
      'Les recharges sont momentanément indisponibles. Réessayez plus tard.';

  @override
  String get achievements => 'Réussites';

  @override
  String get friends => 'Amis';

  @override
  String get myTickets => 'Mes billets';

  @override
  String levelLabel(int level) {
    return 'Niveau $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pièces',
      one: '$count pièce',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Votre année se termine le $date. Temps restant : $days. Les niveaux repartiront ensuite.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'eSIM restantes avant le niveau $level : $count';
  }

  @override
  String get levelTop => 'Vous avez parcouru tout l’itinéraire';

  @override
  String levelNeed(int count) {
    return 'eSIM à installer : $count';
  }

  @override
  String get levelsTitle => 'Niveaux';

  @override
  String get ticketsEmpty =>
      'Un billet apparaît quand vous installez une eSIM. Les billets ne sont jamais remis à zéro.';

  @override
  String get allTickets => 'Tous les billets';

  @override
  String get statTrips => 'Voyages';

  @override
  String get statData => 'Données';

  @override
  String get statDays => 'Jours connectés';

  @override
  String get rulesTitle => 'Ce qui compte';

  @override
  String ruleLevel(String price) {
    return 'Les eSIM à partir de $price, achetées avec de l’argent et installées, comptent pour votre niveau.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Quand un ami installe votre cadeau à partir de $price : $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Ami invité, après sa première eSIM à partir de $price : $inviter pour vous, $invitee pour lui. Invitations récompensées par an : $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Après le dernier niveau, une eSIM à partir de $price pour un nouveau pays rapporte $coins. Chaque pays une fois par an.';
  }

  @override
  String ruleCoins(String price) {
    return '1 pièce = $price. Les pièces servent uniquement aux eSIM : ni retrait ni transfert.';
  }

  @override
  String get ruleOrder =>
      'Une commande payée avec des pièces ne compte pas pour votre niveau et ne rapporte pas de pièces.';

  @override
  String get ruleRefund =>
      'En cas de remboursement, les pièces dépensées reviennent et les récompenses de cette eSIM sont reprises.';

  @override
  String get ruleReset =>
      'Les niveaux repartent une fois par an. Pièces et billets restent.';

  @override
  String get coinHistory => 'Historique';

  @override
  String get coinHistoryEmpty => 'Pas encore de pièces';

  @override
  String get coinSpend => 'Dépenser pour une eSIM';

  @override
  String get coinKindLevel => 'Nouveau niveau';

  @override
  String get coinKindGift => 'Cadeau installé';

  @override
  String get coinKindReferral => 'Invitation';

  @override
  String get coinKindCountry => 'Nouveau pays';

  @override
  String get coinKindSpend => 'Payé en pièces';

  @override
  String get coinKindReturn => 'Pièces rendues';

  @override
  String get coinKindClawback => 'Récompense reprise';

  @override
  String get coinKindAdjustment => 'Ajustement';

  @override
  String get yourFriendId => 'Votre ID pour vos amis';

  @override
  String get addFriend => 'Ajouter un ami';

  @override
  String get friendIdHint =>
      'Saisissez l’ID de votre ami. Il figure en haut de son profil.';

  @override
  String get friendIdField => 'ID de l’ami';

  @override
  String get actionFind => 'Rechercher';

  @override
  String get friendNotFound => 'Cet ID n’existe pas. Vérifiez et réessayez.';

  @override
  String get sendRequest => 'Envoyer la demande';

  @override
  String get requestSent => 'Demande envoyée';

  @override
  String get friendRequestIncoming => 'souhaite vous ajouter à ses amis';

  @override
  String get alreadyFriends => 'Vous êtes déjà amis';

  @override
  String get thisIsYou => 'C’est votre propre ID';

  @override
  String get actionAccept => 'Accepter';

  @override
  String get actionDecline => 'Refuser';

  @override
  String get actionCancelRequest => 'Annuler la demande';

  @override
  String get friendsEmptyTitle => 'Voyagez ensemble';

  @override
  String get friendsEmptyBody =>
      'Ajoutez des amis par ID, voyez leurs niveaux et offrez-leur des eSIM.';

  @override
  String get friendRemove => 'Retirer des amis';

  @override
  String get friendBlock => 'Bloquer';

  @override
  String get friendUnblock => 'Débloquer';

  @override
  String friendRemoveBody(String name) {
    return '$name disparaîtra de vos amis.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name ne pourra plus vous envoyer de demandes ni de cadeaux.';
  }

  @override
  String get blockedTitle => 'Bloqués';

  @override
  String get blockedEmpty => 'Vous n’avez bloqué personne';

  @override
  String get giveEsim => 'Offrir une eSIM';

  @override
  String get myGifts => 'Mes cadeaux';

  @override
  String get giftsSent => 'Envoyés';

  @override
  String get giftsReceived => 'Reçus';

  @override
  String get giftsEmpty => 'Pas encore de cadeaux';

  @override
  String giftTo(String name) {
    return 'pour $name';
  }

  @override
  String giftFrom(String name) {
    return 'Cadeau de $name';
  }

  @override
  String get giftStatusPending => 'En attente';

  @override
  String giftSentYou(String name) {
    return '$name vous offre un cadeau';
  }

  @override
  String get giftOpen => 'Ouvrir le cadeau';

  @override
  String get giftDaysStart =>
      'Les jours commencent quand vous vous connectez sur place.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins quand $name l’installera';
  }

  @override
  String get giftOnTheWay => 'Le cadeau est en route';

  @override
  String giftNotified(String name) {
    return '$name vient d’être averti.';
  }

  @override
  String giftSentTo(String name) {
    return 'Cadeau pour $name envoyé';
  }

  @override
  String get someFriend => 'un ami';

  @override
  String get checkoutForFriend => 'Cette eSIM est pour un ami';

  @override
  String get checkoutOneMore => 'Une de plus pour un ami';

  @override
  String get checkoutChooseFriend => 'Choisissez un ami';

  @override
  String get checkoutNoFriends =>
      'Ajoutez d’abord un ami pour envoyer un cadeau.';

  @override
  String giftPaper(int number) {
    return 'Papier cadeau $number';
  }

  @override
  String get giftMessage => 'Ajouter un mot';

  @override
  String checkoutUseCoins(int count) {
    return 'Utiliser des pièces : $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Couvre $value sur $price';
  }

  @override
  String get checkoutYourEsim => 'Votre eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Cadeau pour $name';
  }

  @override
  String get checkoutToPay => 'À payer';

  @override
  String checkoutPayCoins(int count) {
    return 'Payer en pièces : $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Le téléphone de $name ne prend peut-être pas en charge l’eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 pour votre niveau après installation';

  @override
  String get checkoutTooCheap =>
      'Cette eSIM est trop peu chère pour compter pour les niveaux et les pièces';

  @override
  String get errorNotFriends =>
      'Vous ne pouvez offrir des cadeaux qu’à vos amis.';

  @override
  String get errorFriendBlocked => 'Cette personne est bloquée.';

  @override
  String get errorFriendLimit => 'Vous avez atteint la limite d’amis.';

  @override
  String get errorGiftUnavailable => 'Ce cadeau n’est pas disponible.';

  @override
  String get errorInsufficientCoins => 'Pas assez de Way Coin.';

  @override
  String eventLevelUpBody(String name) {
    return 'Vous êtes désormais : $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Nouveau billet : $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name a installé votre cadeau';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Vous avez maintenant $coins.';
  }

  @override
  String get eventSeasonTitle => 'Nouvelle année, nouvel itinéraire';

  @override
  String eventSeasonBody(int level) {
    return 'Vous avez terminé au niveau $level. Les niveaux et les récompenses repartent.';
  }

  @override
  String get eventSeasonKeep => 'Vos pièces et billets restent.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins pour un ami';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Votre ami reçoit $coins. Vous les recevez tous deux après l’installation de sa première eSIM à partir de $price.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Invitations récompensées par an : $count';
  }

  @override
  String get scanQr => 'Scanner un code QR';

  @override
  String get scanQrNoCamera =>
      'Pas d’accès à l’appareil photo. Autorisez-le dans les réglages du téléphone ou saisissez l’ID.';

  @override
  String get friendQrHint => 'Votre ami peut scanner ce code pour vous ajouter';

  @override
  String get photoTitle => 'Photo de profil';

  @override
  String get photoVisible => 'Vos amis la voient.';

  @override
  String get photoChoose => 'Choisir une photo';

  @override
  String get photoRemove => 'Supprimer la photo';

  @override
  String get photoFailed =>
      'Impossible d’ouvrir la photo. Essayez-en une autre.';
}
