// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Home';

  @override
  String get tabMyEsim => 'Le mie eSIM';

  @override
  String get tabProfile => 'Profilo';

  @override
  String greetingNamed(String name) {
    return 'Ciao, $name!';
  }

  @override
  String get greeting => 'Ciao!';

  @override
  String get signIn => 'Accedi';

  @override
  String get searchHint => 'Dove ti serve una eSIM?';

  @override
  String get supportFabLabel => 'Assistenza';

  @override
  String get homeLocal => 'Locali';

  @override
  String get homeRegional => 'Regionali';

  @override
  String priceFrom(String price) {
    return 'da $price';
  }

  @override
  String get myEsimTitle => 'Le mie eSIM';

  @override
  String get myEsimCurrent => 'Attuali';

  @override
  String get myEsimArchive => 'Archivio';

  @override
  String get myEsimEmptyTitle => 'Ancora nessuna eSIM';

  @override
  String get myEsimEmptyBody =>
      'Acquista un piano per il tuo viaggio: bastano un paio di minuti.';

  @override
  String get buyEsim => 'Ottieni una eSIM';

  @override
  String get howEsimWorks => 'Come funziona la eSIM';

  @override
  String get profileTitle => 'Profilo';

  @override
  String get profileGuestTitle => 'Accedi per acquistare eSIM';

  @override
  String get profileGuestBody =>
      'Acquisti, saldo ed eSIM vengono salvati nel tuo account.';

  @override
  String get signUp => 'Registrati';

  @override
  String get settings => 'Impostazioni';

  @override
  String get more => 'Altro';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get offlineBanner => 'Nessuna connessione';

  @override
  String get errorNetwork =>
      'Nessuna connessione a Internet. Controlla la rete e riprova.';

  @override
  String get errorTimeout => 'La richiesta è scaduta. Riprova.';

  @override
  String get errorServer =>
      'Qualcosa è andato storto da parte nostra. Riprova più tardi.';

  @override
  String get errorUnauthorized => 'La sessione è scaduta. Accedi di nuovo.';

  @override
  String get signedOutOnDevice =>
      'La sessione su questo dispositivo è stata chiusa. Accedi di nuovo.';

  @override
  String get errorNotFound => 'Non abbiamo trovato ciò che cercavi.';

  @override
  String get errorUnknown => 'Qualcosa è andato storto. Riprova.';

  @override
  String get actionCopy => 'Copia';

  @override
  String get toastCopied => 'Copiato';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionClose => 'Chiudi';

  @override
  String get actionGotIt => 'Ho capito';

  @override
  String get actionLater => 'Più tardi';

  @override
  String get actionPasteCode => 'Incolla codice';

  @override
  String get settingsGallery => 'Galleria design (debug)';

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
      other: '$count giorni',
      one: '$count giorno',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Illimitato';

  @override
  String dailyAllowance(String size) {
    return '$size al giorno';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Illimitato · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Paesi',
      one: '$count Paese',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Che cos’è una eSIM?';

  @override
  String get bannerEsimBody =>
      'Una SIM digitale: pronta in pochi minuti, senza plastica';

  @override
  String get bannerEsimAction => 'Come funziona →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Invita un amico e ricevi $reward';
  }

  @override
  String get bannerInviteAction => 'Invita →';

  @override
  String get bannerTravelTitle => 'Online in ogni viaggio';

  @override
  String get bannerTravelBody => 'Piani locali per le destinazioni più amate';

  @override
  String get bannerTravelAction => 'Vedi i Paesi →';

  @override
  String get catalogEmpty => 'Ancora nessuna destinazione';

  @override
  String get searchRecent => 'Ricerche recenti';

  @override
  String get searchClear => 'Cancella';

  @override
  String get searchCountries => 'Paesi';

  @override
  String get searchRegions => 'Regioni';

  @override
  String searchNoResults(String query) {
    return 'Nessun risultato per “$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Prova con il nome o il codice di un Paese, come “Turchia” o “US”.';

  @override
  String get searchBack => 'Indietro';

  @override
  String get compatSheetTitle => 'Il mio telefono supporta la eSIM?';

  @override
  String get compatSheetIos =>
      'Waysim non può verificare automaticamente l’hardware eSIM di questo iPhone. Alcune versioni regionali usano due SIM fisiche, quindi un piano eSIM potrebbe non funzionare su questo telefono.';

  @override
  String get compatSheetAndroid =>
      'Waysim non è riuscita a verificare la eSIM su questo dispositivo. Controlla le specifiche del produttore prima di acquistare un piano.';

  @override
  String get compatUnverifiedRow => 'Supporto eSIM non verificato';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro supporta la eSIM nella maggior parte delle regioni';

  @override
  String get compat12ProSheet =>
      'I modelli di iPhone 12 Pro A2341, A2406 e A2407 supportano la eSIM. La versione A2408 venduta in Cina continentale, Hong Kong e Macao usa due SIM fisiche. iOS non comunica questo numero di modello a Waysim.';

  @override
  String get compatWarningTitle =>
      'Il tuo telefono potrebbe non supportare la eSIM';

  @override
  String get compatWarningBody =>
      'Puoi comunque acquistare il piano, ma la eSIM non funzionerà su un telefono che non la supporta. Vuoi continuare?';

  @override
  String get actionContinueAnyway => 'Continua comunque';

  @override
  String get packagesUnlimited => 'Illimitati';

  @override
  String get packagesLimited => 'Limitati';

  @override
  String get packagesChoose => 'Scegli un piano';

  @override
  String get esimActivatingNote =>
      'In alcuni Paesi la eSIM si attiva solo dopo il tuo arrivo, quando il telefono trova una rete locale. Fino ad allora in Impostazioni può comparire “Attivazione…”. È normale: non eliminare la eSIM.';

  @override
  String get packagesEmpty => 'Nessun piano in questa categoria';

  @override
  String get packageDetailsLink => 'Dettagli del piano';

  @override
  String buyFor(String price) {
    return 'Acquista a $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Effettuando l’ordine confermi che il tuo dispositivo è compatibile con la eSIM e non è bloccato da un operatore.';

  @override
  String get oneTimePurchase =>
      'Acquisto una tantum: nessun abbonamento né rinnovo automatico.';

  @override
  String get detailCoverage => 'Copertura';

  @override
  String get detailData => 'Dati';

  @override
  String detailDataFull(String size) {
    return '$size alla massima velocità';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Illimitato, $size al giorno alla massima velocità';
  }

  @override
  String get detailValidity => 'Validità';

  @override
  String get detailValidityNote =>
      'Inizia dalla prima connessione della eSIM a una rete nella destinazione';

  @override
  String get detailNetwork => 'Rete';

  @override
  String get detailHotspot => 'Hotspot';

  @override
  String get detailTopUp => 'Ricarica';

  @override
  String get detailCalls => 'Chiamate e SMS';

  @override
  String get detailInstall => 'Installazione';

  @override
  String get detailAvailable => 'Disponibile';

  @override
  String get detailUnavailable => 'Non disponibile';

  @override
  String get detailDataOnly => 'Solo dati';

  @override
  String get detailCallsIncluded => 'Inclusi';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Entro $count giorni',
      one: 'Entro $count giorno',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Paesi coperti';

  @override
  String get confirmTitle => 'Conferma acquisto';

  @override
  String get confirmPrice => 'Prezzo';

  @override
  String get confirmBalanceNow => 'Saldo attuale';

  @override
  String get confirmBalanceAfter => 'Saldo dopo l’acquisto';

  @override
  String get confirmConsent =>
      'Voglio che la eSIM sia emessa subito e capisco che non potrò annullare l’acquisto dopo l’installazione. Acquisto una tantum: nessun abbonamento né rinnovo automatico.';

  @override
  String confirmPay(String price) {
    return 'Paga $price';
  }

  @override
  String get insufficientTitle => 'Saldo insufficiente';

  @override
  String insufficientBody(String missing) {
    return 'Ti mancano $missing per acquistare questo piano.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Ricarica $amount';
  }

  @override
  String get orderPreparing => 'Prepariamo la tua eSIM…';

  @override
  String get orderPreparingHint => 'Di solito bastano pochi secondi.';

  @override
  String get orderSlow =>
      'Ci vuole più del solito. Ti invieremo una notifica quando la eSIM sarà pronta.';

  @override
  String get orderFailedTitle => 'Impossibile completare l’ordine';

  @override
  String get orderFailedBody =>
      'Se c’è stato un addebito, l’importo è tornato sul tuo saldo.';

  @override
  String orderPriceChanged(String price) {
    return 'Il prezzo è cambiato: ora è $price. Controllalo e riprova.';
  }

  @override
  String get orderBackToPlans => 'Torna ai piani';

  @override
  String get actionGoToMyEsim => 'Vai a Le mie eSIM';

  @override
  String get esimReadyTitle => 'La eSIM è pronta!';

  @override
  String get esimReadyBody =>
      'Installala ora che hai il Wi-Fi. I giorni del piano si contano solo da quando ti connetti a destinazione.';

  @override
  String get esimInstall => 'Installa eSIM';

  @override
  String get maintenanceBanner =>
      'Acquisti e ricariche sono temporaneamente sospesi.';

  @override
  String get errorMaintenance =>
      'Gli acquisti sono temporaneamente sospesi. Riprova più tardi.';

  @override
  String get errorPackageUnavailable => 'Questo piano non è più disponibile.';

  @override
  String get errorOrderFailed =>
      'Non è stato possibile completare l’ordine. Se c’è stato un addebito, l’importo è tornato sul tuo saldo.';

  @override
  String get errorTooManyRequests => 'Troppe richieste. Attendi un momento.';

  @override
  String get errorOtpDailyLimit =>
      'Hai raggiunto il limite giornaliero di codici di accesso per questa e-mail. Riprova domani.';

  @override
  String get errorAppCheckFailed =>
      'Non siamo riusciti a verificare questa copia dell’app. Aggiorna Waysim o riprova più tardi.';

  @override
  String get errorBoundToOtherDevice =>
      'Questa eSIM è già collegata a un altro dispositivo.';

  @override
  String get agoJustNow => 'proprio ora';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min fa',
      one: '$count min fa',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h fa',
      one: '$count h fa',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni fa',
      one: '$count giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'In elaborazione';

  @override
  String get statusNotInstalled => 'Non installata';

  @override
  String get statusInstalled => 'Installata';

  @override
  String get statusActive => 'Attiva';

  @override
  String get statusUsedUp => 'Esaurita';

  @override
  String get statusExpired => 'Scaduta';

  @override
  String get statusFailedRefunded => 'Non riuscito, rimborsato';

  @override
  String get myEsimArchiveEmpty => 'L’archivio è vuoto';

  @override
  String esimLeftOf(String left, String total) {
    return '$left rimasti su $total';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni rimasti',
      one: '$count giorno rimasto',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Installa entro il $date';
  }

  @override
  String get esimValidityFromFirst =>
      'La validità inizia alla prima connessione';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Aggiornato $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Aggiornato $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Paesi',
      one: '$count Paese',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Installa';

  @override
  String get howTitle => 'Come funziona la eSIM';

  @override
  String get howStep1Title => 'Scegli un piano';

  @override
  String get howStep1Body =>
      'Trova la destinazione e scegli i dati e i giorni che ti servono.';

  @override
  String get howStep2Title => 'Paga il piano';

  @override
  String get howStep2Body => 'Paga con carta o con il saldo: basta un tocco.';

  @override
  String get howStep3Title => 'Installala prima di partire';

  @override
  String get howStep3Body =>
      'Scansiona il codice QR o installa con un tocco finché hai il Wi-Fi. Poi non eliminare la eSIM.';

  @override
  String get howStep4Title => 'Attivala all’arrivo';

  @override
  String get howStep4Body =>
      'Seleziona la eSIM Waysim per i dati mobili e attiva il roaming dati.';

  @override
  String get esimDetailTitle => 'Dettagli eSIM';

  @override
  String get installOneTap => 'Installa con un tocco';

  @override
  String installOneTapNote(String date) {
    return 'Per iPhone con iOS 17.4 o successivo · Installa entro il $date';
  }

  @override
  String get installByQr => 'Installa con codice QR';

  @override
  String get installQrNote =>
      'Scansiona il codice QR con la fotocamera del telefono che userai in viaggio: apri questa schermata su un altro dispositivo o stampa il codice.';

  @override
  String get installQrRetryNote =>
      'Se l’installazione non riesce senza un messaggio di codice non valido, attendi 5 minuti e riprova una volta. Se il codice non è più valido, chiedi un sostituto all’assistenza.';

  @override
  String get installArrivalNote =>
      'La eSIM si connette quando arrivi a destinazione e il telefono trova una rete locale.';

  @override
  String get installStuckNote =>
      'L’installazione è bloccata su “Connessione”? Chiudila e controlla Impostazioni → Cellulare. Se la eSIM è lì, non eliminarla. Se iPhone dice che il codice non è più valido, non riprovarlo e chiedi un sostituto all’assistenza.';

  @override
  String get installAlreadyIssued =>
      'Questa eSIM risulta già installata o attiva. Controlla Impostazioni → Cellulare. Se manca, il codice potrebbe essere già stato usato: chiedi un sostituto all’assistenza. Non eliminare una eSIM già presente sul telefono.';

  @override
  String get installLinkFailed =>
      'Impossibile aprire l’installazione. Usa il codice QR o l’installazione manuale qui sotto.';

  @override
  String get installManual => 'Installazione manuale';

  @override
  String get esimSmdp => 'Indirizzo SM-DP+';

  @override
  String get esimActivationCode => 'Codice di attivazione';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Codice di attivazione completo';

  @override
  String get esimFullActivationCodeHint =>
      'Su Samsung/Android scegli Aggiungi eSIM → Scansiona codice QR → Inserisci manualmente il codice di attivazione, poi incolla il codice completo qui sopra, che inizia con LPA:1\$. I nomi dei menu possono variare.';

  @override
  String get installManualIosHint =>
      'Su iPhone apri Impostazioni → Cellulare → Aggiungi eSIM → Utilizza codice QR → Inserisci i dettagli manualmente. Incolla l’indirizzo SM-DP+ e il codice di attivazione qui sopra e lascia vuoto il codice di conferma.';

  @override
  String get esimKeepWarning =>
      'Non eliminare la eSIM dal telefono finché il piano è attivo. Puoi reinstallarla solo su questo stesso telefono.';

  @override
  String get esimRoamingWarning =>
      'Per evitare costi di roaming del tuo operatore, disattiva il roaming dati per la SIM principale.';

  @override
  String get instructionsTitle => 'Istruzioni';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Connettiti al Wi-Fi.';

  @override
  String get iosStep2 => 'Apri Impostazioni → Cellulare → Aggiungi eSIM.';

  @override
  String get iosStep3 =>
      'Scegli “Utilizza codice QR” o “Inserisci i dettagli manualmente”.';

  @override
  String get iosStep4 =>
      'Chiama la linea “Waysim”. Mantieni il tuo numero principale per chiamate e iMessage.';

  @override
  String get iosStep5 =>
      'All’arrivo attiva la linea Waysim e il Roaming dati e selezionala per i dati cellulare.';

  @override
  String get androidStep1 => 'Connettiti al Wi-Fi.';

  @override
  String get androidStep2 =>
      'In Impostazioni trova Gestione SIM o SIM, poi scegli Aggiungi eSIM (i nomi variano da telefono a telefono).';

  @override
  String get androidStep3 =>
      'Scegli “Scansiona codice QR”. Se non riesci, tocca l’inserimento manuale sotto lo scanner e incolla il codice di attivazione completo mostrato sopra.';

  @override
  String get androidStep4 =>
      'Chiama la linea “Waysim” e mantieni la SIM principale per le chiamate.';

  @override
  String get androidStep5 =>
      'All’arrivo attiva la linea Waysim e il Roaming dati e usala per i dati mobili.';

  @override
  String get usageTitle => 'Consumo dati';

  @override
  String get usageUnlimitedNote =>
      'Piano illimitato: il consumo è mostrato dall’operatore';

  @override
  String get topUpPackage => 'Ricarica piano';

  @override
  String get topUpPlansTitle => 'Aggiungi dati';

  @override
  String get topUpPlansSubtitle =>
      'Scegli un piano da aggiungere a questa eSIM';

  @override
  String get topUpPlansEmpty => 'Non ci sono piani aggiuntivi per questa eSIM.';

  @override
  String get topUpAddedTitle => 'Piano aggiunto';

  @override
  String get topUpAddedBody => 'I nuovi dati e giorni sono ora sulla tua eSIM.';

  @override
  String get loginTitle => 'Accedi o registrati';

  @override
  String get loginBody =>
      'Invieremo un codice di 6 cifre alla tua e-mail. Nessuna password necessaria.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'nome@example.com';

  @override
  String get demoAccounts => 'Account di prova';

  @override
  String get demoNewAccount => 'Nuovo account';

  @override
  String get demoExistingAccount => 'Account con cronologia';

  @override
  String demoCodeHint(String code) {
    return 'Codice di prova: $code (non viene inviata alcuna e-mail)';
  }

  @override
  String get inviteLabel => 'Codice invito (facoltativo)';

  @override
  String get termsConsent =>
      'Ho almeno 18 anni e accetto i Termini d’uso. Per il trattamento dei dati leggi: Informativa sulla privacy.';

  @override
  String get termsConsentStart => 'Ho almeno 18 anni e accetto i ';

  @override
  String get termsOfUseLink => 'Termini d’uso';

  @override
  String get termsConsentMiddle => '. Per il trattamento dei dati leggi: ';

  @override
  String get privacyPolicyLink => 'Informativa sulla privacy';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Inserisci un indirizzo e-mail valido';

  @override
  String get loginErrorTerms => 'Accetta i termini per continuare';

  @override
  String get codeTitle => 'Inserisci il codice';

  @override
  String get codeInstructions =>
      'Inserisci il codice di 6 cifre per continuare.';

  @override
  String get codeLabel => 'Codice ricevuto via e-mail';

  @override
  String resendIn(String time) {
    return 'Invia di nuovo tra $time';
  }

  @override
  String get resendNow => 'Invia di nuovo';

  @override
  String get changeEmail => 'Cambia e-mail';

  @override
  String get checkSpam => 'Nessuna e-mail? Controlla la cartella Spam.';

  @override
  String get codeErrorWrong => 'Codice errato. Riprova.';

  @override
  String get codeErrorExpired =>
      'Questo codice è scaduto. Richiedine uno nuovo.';

  @override
  String get codeErrorTooMany => 'Troppi tentativi. Riprova più tardi.';

  @override
  String get nameTitle => 'Come ti chiami?';

  @override
  String get nameBody => 'Facoltativo: lo useremo per salutarti.';

  @override
  String get nameHint => 'Il tuo nome';

  @override
  String get actionSkip => 'Salta';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Ricarica';

  @override
  String get orders => 'Ordini';

  @override
  String get inviteFriends => 'Invita amici';

  @override
  String get myDevices => 'I miei dispositivi';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get signOut => 'Esci';

  @override
  String get signOutConfirmTitle => 'Uscire?';

  @override
  String get signOutConfirmBody => 'Vuoi davvero uscire dal tuo account?';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get notifEsimTitle => 'Notifiche';

  @override
  String get notifEsimBody => 'Stato eSIM, saldo e consumo dati';

  @override
  String get notifNewsTitle => 'Novità e offerte';

  @override
  String get notifNewsBody => 'Sconti e nuovi Paesi';

  @override
  String aboutVersion(String version, String build) {
    return 'Versione $version ($build)';
  }

  @override
  String get aboutTagline => 'Internet mobile per viaggiare';

  @override
  String get aboutApp => 'Informazioni sull’app';

  @override
  String get devicesTitle => 'I miei dispositivi';

  @override
  String get devicesNote => 'Gestisci i dispositivi collegati al tuo account.';

  @override
  String get deviceRemove => 'Rimuovi dispositivo';

  @override
  String get deviceRemoveTitle => 'Rimuovere questo dispositivo?';

  @override
  String deviceRemoveBody(String device) {
    return 'Uscire da Waysim su $device? Potrai accedere di nuovo da quel dispositivo.';
  }

  @override
  String get deviceRemoved => 'Dispositivo rimosso.';

  @override
  String get deviceThis => 'Questo dispositivo';

  @override
  String deviceLastSeen(String ago) {
    return 'Ultima attività $ago';
  }

  @override
  String get deleteTitle => 'Elimina account';

  @override
  String get deleteWarnTitle => 'Questa azione è irreversibile';

  @override
  String deleteBullet1(String balance) {
    return 'Perderai il saldo ($balance) e i bonus.';
  }

  @override
  String get deleteBullet2 =>
      'I piani non ancora installati saranno annullati senza rimborso.';

  @override
  String get deleteBullet3 =>
      'Le eSIM già installate funzioneranno fino alla fine del piano.';

  @override
  String get deleteBullet4 =>
      'I dati personali vengono resi anonimi entro 30 giorni. I dati dei pagamenti sono conservati per il tempo richiesto dalla legge.';

  @override
  String get deleteRefundNote =>
      'Vuoi il rimborso di una ricarica non usata? Contatta l’assistenza prima di eliminare.';

  @override
  String get deleteSupportLink => 'Contatta l’assistenza';

  @override
  String deleteCodeBody(String email) {
    return 'Per confermare, inserisci il codice di 6 cifre inviato a $email.';
  }

  @override
  String get deleteConfirm => 'Elimina il mio account';

  @override
  String get deleteDone => 'Account eliminato';

  @override
  String get topUpTitle => 'Ricarica saldo';

  @override
  String get topUpCurrentBalance => 'Saldo attuale';

  @override
  String get topUpChooseAmount => 'Scegli l’importo';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Inserisci un importo da $min a $max';
  }

  @override
  String get topUpMethod => 'Metodo di pagamento';

  @override
  String get topUpNote =>
      'Il saldo si può usare solo per i piani eSIM e non si può prelevare. Una ricarica non usata può essere rimborsata secondo la Politica di rimborso. Il servizio di pagamento può applicare una commissione.';

  @override
  String topUpButton(String amount) {
    return 'Ricarica $amount';
  }

  @override
  String get contactsTitle => 'Contattaci';

  @override
  String get topUpDoneTitle => 'Saldo ricaricato';

  @override
  String topUpDoneBody(String amount) {
    return '$amount aggiunti al tuo saldo.';
  }

  @override
  String get actionDone => 'Fine';

  @override
  String get topUpExpiredTitle => 'Pagamento scaduto';

  @override
  String get topUpExpiredBody =>
      'Questo pagamento non è stato completato. Ricomincia per pagare.';

  @override
  String get actionTryAgain => 'Riprova';

  @override
  String get ordersTitle => 'Ordini';

  @override
  String get ordersTabPurchases => 'Acquisti';

  @override
  String get ordersTabTopUps => 'Ricariche';

  @override
  String get ordersTabActivity => 'Attività';

  @override
  String get ordersEmptyPurchases => 'Ancora nessun acquisto';

  @override
  String get ordersEmptyTopUps => 'Ancora nessuna ricarica';

  @override
  String get ordersEmptyActivity => 'Ancora nessun movimento sul saldo';

  @override
  String get paymentDetailTitle => 'Dettagli del pagamento';

  @override
  String get paymentDetailTransaction => 'Dettagli della transazione';

  @override
  String get orderDetailTitle => 'Dettagli dell’ordine';

  @override
  String get activityDetailTitle => 'Dettagli dell’attività';

  @override
  String get detailOrderNumber => 'Numero ordine';

  @override
  String get detailStatus => 'Stato';

  @override
  String get detailPackage => 'Piano';

  @override
  String get detailFailureReason => 'Motivo dell’errore';

  @override
  String get detailCompletedAt => 'Completato il';

  @override
  String get detailEsimId => 'ID eSIM';

  @override
  String get detailOrderId => 'ID ordine';

  @override
  String get detailViewEsim => 'Vedi eSIM';

  @override
  String get detailType => 'Tipo';

  @override
  String get detailNote => 'Nota';

  @override
  String get detailBalanceAfter => 'Saldo successivo';

  @override
  String get detailReference => 'Voce collegata';

  @override
  String get detailEntryId => 'ID attività';

  @override
  String get detailViewReference => 'Vedi dettagli collegati';

  @override
  String get paymentDetailTopUpAmount => 'Importo della ricarica';

  @override
  String get paymentDetailNumber => 'Numero del pagamento';

  @override
  String get paymentDetailDate => 'Creato';

  @override
  String get paymentDetailCredited => 'Aggiunto al saldo';

  @override
  String get paymentDetailCreditedAt => 'Accreditato';

  @override
  String get paymentDetailId => 'ID pagamento';

  @override
  String get paymentDetailReview =>
      'Questo pagamento richiede una verifica manuale prima di aggiornare il saldo.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Ordine $number · $date';
  }

  @override
  String get orderCompleted => 'Completato';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Ricarica piano · $place +$plan';
  }

  @override
  String get referralTitle => 'Invita amici';

  @override
  String referralHeroTitle(String reward) {
    return 'Ricevi $reward per ogni amico';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Un amico si registra con il tuo codice e tu ricevi $reward sul saldo.';
  }

  @override
  String get referralYourCode => 'Il tuo codice';

  @override
  String get referralShare => 'Condividi invito';

  @override
  String referralShareText(String code) {
    return 'In partenza? Scopri i piani eSIM di Waysim. Usa il mio codice invito quando ti registri:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'In partenza? Scopri i piani eSIM di Waysim. Registrati con il mio link di invito:\n$link\n\nCodice invito: $code';
  }

  @override
  String get referralStatInvited => 'Invitati';

  @override
  String get referralStatCredited => 'Accreditati';

  @override
  String get referralStatPending => 'In verifica';

  @override
  String get referralStatRejected => 'Rifiutati';

  @override
  String get referralRulesTitle => 'Regole';

  @override
  String get referralRule1 =>
      'Il bonus si può usare solo per i piani eSIM e non si può prelevare.';

  @override
  String get referralRule2 =>
      'Valgono solo i nuovi utenti Waysim: un bonus per dispositivo.';

  @override
  String get referralRule3 => 'Massimo 10 bonus al mese.';

  @override
  String get referralRule4 =>
      'Gli inviti sono verificati automaticamente. Auto-inviti e account falsi vengono rifiutati.';

  @override
  String get referralRule5 =>
      'L’importo del bonus è fissato quando il tuo amico si registra.';

  @override
  String get referralFullTerms => 'Termini completi';

  @override
  String get referralYourInvites => 'I tuoi inviti';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward accreditati';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Registrazione: $date';
  }

  @override
  String get referralEmpty => 'Ancora nessun invito';

  @override
  String get supportSheetTitle => 'Come possiamo aiutarti?';

  @override
  String get supportAiTitle => 'Chat AI online';

  @override
  String get supportAiBody => 'Risposte immediate 24/7';

  @override
  String get supportMailTitle => 'Scrivici';

  @override
  String get supportMailBody => 'Ti risponderà una persona via e-mail';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — richiesta, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Descrivi qui la tua domanda.\n\n— Dati tecnici —\nID: $id\nApp: $app\nSistema: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Nessuna app di posta trovata. Il nostro indirizzo è $email.';
  }

  @override
  String get actionCopyAddress => 'Copia indirizzo';

  @override
  String get chatTitle => 'Assistente Waysim';

  @override
  String get chatBadge => 'Basato su AI';

  @override
  String get chatDisclaimer =>
      'L’AI può sbagliare. Non vede i tuoi pagamenti e non può modificare il saldo. Non inviare password o dati della carta.';

  @override
  String get chatGreeting =>
      'Ciao! Sono l’assistente AI di Waysim. Chiedimi come scegliere un piano, installare una eSIM o connetterti all’estero.';

  @override
  String get chatChipInstall => 'Come installo una eSIM?';

  @override
  String get chatChipChoose => 'Quale piano scelgo?';

  @override
  String get chatChipNetwork => 'La mia eSIM non si connette';

  @override
  String get chatNotHelped => 'Non ha aiutato?';

  @override
  String get chatContactHuman => 'Contatta l’assistenza';

  @override
  String get chatInputHint => 'Scrivi un messaggio';

  @override
  String get chatHistoryNote =>
      'La cronologia della chat è conservata per 30 giorni';

  @override
  String get updateRequiredTitle => 'Aggiorna l’app';

  @override
  String get updateRequiredBody =>
      'Questa versione non è più supportata. Aggiorna Waysim per continuare ad acquistare e usare le tue eSIM.';

  @override
  String get updateRequiredAction => 'Aggiorna';

  @override
  String get integrityWarningTitle =>
      'Questo dispositivo non può ottenere bonus invito';

  @override
  String get integrityWarningBody =>
      'Il telefono sembra modificato (root, jailbreak o emulatore). Tutto il resto funziona normalmente.';

  @override
  String get noConnectionTitle => 'Sei offline';

  @override
  String get noConnectionBody =>
      'Waysim ha bisogno di Internet per caricare i piani e le tue eSIM. Controlla il Wi-Fi o i dati mobili e riprova.';

  @override
  String get noConnectionWaiting => 'In attesa di connessione…';

  @override
  String get noConnectionContinue => 'Continua offline';

  @override
  String get statusSuspended => 'Sospesa';

  @override
  String get statusCancelled => 'Annullata';

  @override
  String get statusRevoked => 'Revocata';

  @override
  String get statusFailed => 'Non riuscito';

  @override
  String get paymentReview => 'Pagamento in verifica';

  @override
  String get paymentPending => 'In attesa';

  @override
  String get supportTeam => 'Team di assistenza';

  @override
  String get supportLiveDisclaimer =>
      'I tuoi messaggi arrivano al team di assistenza Waysim.';

  @override
  String get supportLiveGreeting =>
      'Inviaci la tua domanda su Waysim o sulla tua eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Codice invito non valido. Controllalo e riprova.';

  @override
  String get paymentFailed => 'Pagamento non completato';

  @override
  String get paymentFailedBody =>
      'Questo pagamento non è stato completato. Contatta l’assistenza se c’è stato un addebito.';

  @override
  String get activationOnInstall => 'Inizia quando la eSIM viene installata.';

  @override
  String get notifPromptTitle =>
      'Consenti le notifiche per usare Waysim al meglio';

  @override
  String get notifPromptBody =>
      'Ricevi avvisi, ad esempio quando i dati stanno per finire. Ogni tanto invieremo anche offerte: puoi cambiare le preferenze quando vuoi dal profilo.';

  @override
  String get notifPromptLater => 'Forse più tardi';

  @override
  String get notifPromptEnable => 'Attiva';

  @override
  String get compatNoRow => 'Il tuo dispositivo non supporta le eSIM';

  @override
  String get compatNoSheetTitle => 'Controlla il dispositivo';

  @override
  String get compatNoBody =>
      'Potresti non riuscire a usare Waysim su questo dispositivo.';

  @override
  String get compatNoOtherLead => 'Se acquisti per un altro dispositivo, ';

  @override
  String get compatNoOtherBold =>
      'assicurati che supporti le eSIM e non sia bloccato da un operatore o una rete.';

  @override
  String get compatYesRow => 'Il tuo dispositivo supporta le eSIM';

  @override
  String get compatYesLead =>
      'Ottimo! Se hai preso il dispositivo da un operatore, ';

  @override
  String get compatYesBold =>
      'assicurati che non sia bloccato da un operatore o una rete.';

  @override
  String get compatLockTitle =>
      'Come verificare se il dispositivo è bloccato da un operatore o una rete';

  @override
  String get compatLockIos =>
      'Apri Impostazioni → Generali → Info. In “Blocco operatore” dovrebbe comparire “Nessuna restrizione SIM”. Un blocco può impedire il funzionamento di una eSIM da viaggio.';

  @override
  String get compatLockAndroid =>
      'Apri le impostazioni del dispositivo e cerca il blocco SIM, operatore o rete (ad esempio Impostazioni → Connessioni → Gestione SIM). Se non ci sono blocchi o restrizioni, è tutto a posto!';

  @override
  String get compatLockTip =>
      'Se compare un blocco o una restrizione, potresti dover contattare il tuo operatore.';

  @override
  String get compatNoCheckDevices => 'Vedi i dispositivi supportati';

  @override
  String get installTroubleTitle => 'L’installazione non funziona?';

  @override
  String get installTroubleStep1 => 'Usa un Wi-Fi stabile e disattiva la VPN.';

  @override
  String get installTroubleStep2 =>
      'Controlla prima Impostazioni → Cellulare. Se la eSIM c’è già, non eliminarla. Se non c’è e non è comparso un errore di codice non valido, riavvia il telefono e riprova una volta.';

  @override
  String get installTroubleStepResetIos =>
      'Solo se il Wi-Fi o i dati mobili non funzionano: Impostazioni → Generali → Trasferisci o inizializza iPhone → Ripristina → Ripristina impostazioni rete. Verranno rimosse le password Wi-Fi salvate. Non corregge un codice eSIM non valido.';

  @override
  String get installTroubleStepResetAndroid =>
      'Solo se il Wi-Fi o i dati mobili non funzionano: Impostazioni → Sistema → Opzioni di reimpostazione → Reimposta Wi-Fi, dati mobili e Bluetooth. Verranno rimosse le password Wi-Fi salvate. Non corregge un codice eSIM non valido.';

  @override
  String get installTroubleStep4 =>
      'Se il telefono dice che il codice non è più valido, non riprovare lo stesso codice QR o manuale. Chiedi un sostituto all’assistenza; non eliminare una eSIM già presente sul telefono.';

  @override
  String get installTroubleStep5 =>
      'Ancora niente? Contatta l’assistenza dall’app.';

  @override
  String installStuckTitle(int minutes) {
    return 'Installazione in corso da $minutes min';
  }

  @override
  String get installStuckBody =>
      'Chiudi l’installazione e controlla Impostazioni → Cellulare. Se il telefono dice che il codice non è più valido, chiedi un sostituto all’assistenza. Ripristinare le impostazioni di rete non rinnova il codice.';

  @override
  String get installStuckRestart => 'Riavvia timer';

  @override
  String get installCancelledByProvider =>
      'Questa eSIM risulta annullata. Ripristinare le impostazioni di rete non recupera il codice. Contatta l’assistenza.';

  @override
  String get installNetworkResetGuide => 'Passaggi per ripristinare la rete';

  @override
  String get installNetworkResetWarning =>
      'Ripristina impostazioni rete non elimina le eSIM salvate. Rimuove le password Wi-Fi e ripristina le impostazioni cellulare, VPN e APN, quindi la connessione potrebbe interrompersi per un po’. Non scegliere Elimina tutte le eSIM.';

  @override
  String get installNetworkResetSettingsHint =>
      'Su iPhone si aprono le impostazioni di Waysim. Tocca Impostazioni in alto a sinistra, poi Generali → Trasferisci o inizializza iPhone → Ripristina → Ripristina impostazioni rete.';

  @override
  String get installResetStep1 => 'Apri l’app Impostazioni di iPhone';

  @override
  String get installResetStep2 => 'Generali';

  @override
  String get installResetStep3 => 'Trasferisci o inizializza iPhone';

  @override
  String get installResetStep4 => 'Ripristina';

  @override
  String get installResetStep5 => 'Ripristina impostazioni rete';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'La eSIM è installata? Se è bloccata, apri l’app per vedere come risolvere.';

  @override
  String get installOpenSettings => 'Apri Impostazioni';

  @override
  String get installOpenSettingsHint => 'Apre le Impostazioni del telefono.';

  @override
  String get cardWaitingTitle => 'Conferma del pagamento in corso';

  @override
  String get cardWaitingBody =>
      'Di solito bastano pochi secondi. La schermata si aggiorna da sola.';

  @override
  String get cardProcessingTitle => 'Pagamento in elaborazione';

  @override
  String get cardProcessingBody =>
      'Ci vuole più del solito. Puoi chiudere questa schermata: ti invieremo una notifica quando il pagamento andrà a buon fine.';

  @override
  String get cardFailedBody =>
      'Il pagamento non è andato a buon fine. Riprova o usa un’altra carta.';

  @override
  String get cardOnBalanceBody =>
      'Non siamo riusciti a completare l’ordine, quindi il pagamento è stato aggiunto al saldo. Scegli di nuovo un piano e paga con il saldo.';

  @override
  String get paymentRefunded => 'Rimborsato';

  @override
  String get paymentCardRefund => 'Rimborso sulla carta';

  @override
  String get paymentOrderTitle => 'Acquisto eSIM';

  @override
  String get orderTopUpTitle => 'Ricarica del saldo';

  @override
  String get onboardingLandedTitle => 'Sei atterrato.\nInternet no.';

  @override
  String get onboardingLandedBody =>
      'La mappa non si carica, non puoi chiamare un taxi e il Wi-Fi dell’aeroporto chiede di nuovo la registrazione.';

  @override
  String get onboardingLandedAction => 'Già visto. Che fare?';

  @override
  String get onboardingWhereTitle => 'Dove si va?';

  @override
  String get onboardingWhereBody =>
      'Più di 200 Paesi e regioni. Scegli destinazione e piano in pochi tocchi.';

  @override
  String get onboardingEsimTitle => 'Niente plastica.\nNiente graffetta.';

  @override
  String get onboardingEsimBody =>
      'L’eSIM si installa dall’app in un paio di minuti. Meglio a casa, con il Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'Atterri\ne sei già online';

  @override
  String get onboardingOnlineBody =>
      'Attiva la tua eSIM Waysim: mappe, chat e taxi funzionano subito.';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingStart => 'Si parte';

  @override
  String topUpStorePrice(String price) {
    return 'Paghi $price';
  }

  @override
  String get topUpUnavailable =>
      'Le ricariche non sono al momento disponibili. Riprova più tardi.';

  @override
  String get achievements => 'Traguardi';

  @override
  String get friends => 'Amici';

  @override
  String get myTickets => 'I miei biglietti';

  @override
  String levelLabel(int level) {
    return 'Livello $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monete',
      one: '$count moneta',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Il suo anno termina il $date. Tempo rimasto: $days. Poi i livelli ripartono.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'eSIM mancanti al livello $level: $count';
  }

  @override
  String get levelTop => 'Ha completato tutto il percorso';

  @override
  String levelNeed(int count) {
    return 'eSIM da installare: $count';
  }

  @override
  String get levelsTitle => 'Livelli';

  @override
  String get ticketsEmpty =>
      'Un biglietto compare quando installa una eSIM. I biglietti non si azzerano mai.';

  @override
  String get allTickets => 'Tutti i biglietti';

  @override
  String get statTrips => 'Viaggi';

  @override
  String get statData => 'Dati';

  @override
  String get statDays => 'Giorni online';

  @override
  String get rulesTitle => 'Cosa conta';

  @override
  String ruleLevel(String price) {
    return 'Contano per il livello le eSIM da $price acquistate con denaro e installate.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Quando un amico installa il suo regalo da $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Amico invitato, dopo la prima eSIM da $price: $inviter per lei, $invitee per lui. Inviti premiati all’anno: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Dopo l’ultimo livello, una eSIM da $price per un nuovo paese dà $coins. Ogni paese una volta all’anno.';
  }

  @override
  String ruleCoins(String price) {
    return '1 moneta = $price. Le monete valgono solo per le eSIM: non si possono prelevare né inviare.';
  }

  @override
  String get ruleOrder =>
      'Un ordine pagato con monete non conta per il livello e non dà nuove monete.';

  @override
  String get ruleRefund =>
      'In caso di rimborso le monete spese tornano e i premi di quella eSIM vengono ritirati.';

  @override
  String get ruleReset =>
      'I livelli ripartono una volta all’anno. Monete e biglietti restano.';

  @override
  String get coinHistory => 'Cronologia';

  @override
  String get coinHistoryEmpty => 'Ancora nessuna moneta';

  @override
  String get coinSpend => 'Spendi per una eSIM';

  @override
  String get coinKindLevel => 'Nuovo livello';

  @override
  String get coinKindGift => 'Regalo installato';

  @override
  String get coinKindReferral => 'Invito';

  @override
  String get coinKindCountry => 'Nuovo paese';

  @override
  String get coinKindSpend => 'Pagato con monete';

  @override
  String get coinKindReturn => 'Monete restituite';

  @override
  String get coinKindClawback => 'Premio ritirato';

  @override
  String get coinKindAdjustment => 'Rettifica';

  @override
  String get yourFriendId => 'Il suo ID per gli amici';

  @override
  String get addFriend => 'Aggiungi amico';

  @override
  String get friendIdHint =>
      'Inserisca l’ID del suo amico. È in alto nel suo profilo.';

  @override
  String get friendIdField => 'ID dell’amico';

  @override
  String get actionFind => 'Cerca';

  @override
  String get friendNotFound => 'Questo ID non esiste. Controlli e riprovi.';

  @override
  String get sendRequest => 'Invia richiesta';

  @override
  String get requestSent => 'Richiesta inviata';

  @override
  String get friendRequestIncoming => 'vuole aggiungerla agli amici';

  @override
  String get alreadyFriends => 'Siete già amici';

  @override
  String get thisIsYou => 'Questo è il suo ID';

  @override
  String get actionAccept => 'Accetta';

  @override
  String get actionDecline => 'Rifiuta';

  @override
  String get actionCancelRequest => 'Annulla richiesta';

  @override
  String get friendsEmptyTitle => 'Viaggiate insieme';

  @override
  String get friendsEmptyBody =>
      'Aggiunga amici tramite ID, veda i loro livelli e regali loro eSIM.';

  @override
  String get friendRemove => 'Rimuovi dagli amici';

  @override
  String get friendBlock => 'Blocca';

  @override
  String get friendUnblock => 'Sblocca';

  @override
  String friendRemoveBody(String name) {
    return '$name sparirà dai suoi amici.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name non potrà inviarle richieste né regali.';
  }

  @override
  String get blockedTitle => 'Bloccati';

  @override
  String get blockedEmpty => 'Non ha bloccato nessuno';

  @override
  String get giveEsim => 'Regala una eSIM';

  @override
  String get myGifts => 'I miei regali';

  @override
  String get giftsSent => 'Inviati';

  @override
  String get giftsReceived => 'Ricevuti';

  @override
  String get giftsEmpty => 'Ancora nessun regalo';

  @override
  String giftTo(String name) {
    return 'per $name';
  }

  @override
  String giftFrom(String name) {
    return 'Regalo da $name';
  }

  @override
  String get giftStatusPending => 'In attesa';

  @override
  String giftSentYou(String name) {
    return '$name le manda un regalo';
  }

  @override
  String get giftOpen => 'Apri il regalo';

  @override
  String get giftDaysStart => 'I giorni iniziano quando si connette sul posto.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins quando $name lo installa';
  }

  @override
  String get giftOnTheWay => 'Il regalo è in viaggio';

  @override
  String giftNotified(String name) {
    return '$name ha appena ricevuto la notifica.';
  }

  @override
  String giftSentTo(String name) {
    return 'Regalo per $name inviato';
  }

  @override
  String get someFriend => 'un amico';

  @override
  String get checkoutForFriend => 'Questa eSIM è per un amico';

  @override
  String get checkoutOneMore => 'Un’altra per un amico';

  @override
  String get checkoutChooseFriend => 'Scelga un amico';

  @override
  String get checkoutNoFriends =>
      'Aggiunga prima un amico per inviare un regalo.';

  @override
  String giftPaper(int number) {
    return 'Carta regalo $number';
  }

  @override
  String get giftMessage => 'Aggiunga un messaggio';

  @override
  String checkoutUseCoins(int count) {
    return 'Usa monete: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Coprono $value di $price';
  }

  @override
  String get checkoutYourEsim => 'La sua eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Regalo per $name';
  }

  @override
  String get checkoutToPay => 'Da pagare';

  @override
  String checkoutPayCoins(int count) {
    return 'Paga con monete: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Il telefono di $name potrebbe non supportare le eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 al livello dopo l’installazione';

  @override
  String get checkoutTooCheap =>
      'Questa eSIM costa troppo poco per contare per livelli e monete';

  @override
  String get errorNotFriends => 'Può inviare regali solo agli amici.';

  @override
  String get errorFriendBlocked => 'Questa persona è bloccata.';

  @override
  String get errorFriendLimit => 'Ha raggiunto il limite di amici.';

  @override
  String get errorGiftUnavailable => 'Questo regalo non è disponibile.';

  @override
  String get errorInsufficientCoins => 'Way Coin insufficienti.';

  @override
  String eventLevelUpBody(String name) {
    return 'Ora è: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Nuovo biglietto: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name ha installato il suo regalo';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Ora ha $coins.';
  }

  @override
  String get eventSeasonTitle => 'Nuovo anno, nuovo percorso';

  @override
  String eventSeasonBody(int level) {
    return 'Ha chiuso al livello $level. Livelli e premi ripartono.';
  }

  @override
  String get eventSeasonKeep => 'Monete e biglietti restano.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins per un amico';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Il suo amico riceve $coins. Le riceverete entrambi dopo l’installazione della sua prima eSIM da $price.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Inviti premiati all’anno: $count';
  }

  @override
  String get scanQr => 'Scansiona codice QR';

  @override
  String get scanQrNoCamera =>
      'Nessun accesso alla fotocamera. Consentilo nelle impostazioni del telefono o inserisci l’ID.';

  @override
  String get friendQrHint =>
      'Il tuo amico può scansionare questo codice per aggiungerti';

  @override
  String get photoTitle => 'Foto del profilo';

  @override
  String get photoVisible => 'I tuoi amici la vedono.';

  @override
  String get photoChoose => 'Scegli una foto';

  @override
  String get photoRemove => 'Rimuovi la foto';

  @override
  String get photoFailed => 'Impossibile aprire la foto. Provane un’altra.';
}
