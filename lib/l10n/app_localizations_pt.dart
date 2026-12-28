// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Início';

  @override
  String get tabMyEsim => 'Meu eSIM';

  @override
  String get tabProfile => 'Perfil';

  @override
  String greetingNamed(String name) {
    return 'Oi, $name!';
  }

  @override
  String get greeting => 'Oi!';

  @override
  String get signIn => 'Entrar';

  @override
  String get searchHint => 'Onde você precisa de um eSIM?';

  @override
  String get supportFabLabel => 'Suporte';

  @override
  String get homeLocal => 'Locais';

  @override
  String get homeRegional => 'Regionais';

  @override
  String priceFrom(String price) {
    return 'a partir de $price';
  }

  @override
  String get myEsimTitle => 'Meu eSIM';

  @override
  String get myEsimCurrent => 'Atuais';

  @override
  String get myEsimArchive => 'Arquivo';

  @override
  String get myEsimEmptyTitle => 'Nenhum eSIM ainda';

  @override
  String get myEsimEmptyBody =>
      'Compre um plano para sua viagem: leva só alguns minutos.';

  @override
  String get buyEsim => 'Comprar eSIM';

  @override
  String get howEsimWorks => 'Como funciona o eSIM';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileGuestTitle => 'Entre para comprar eSIMs';

  @override
  String get profileGuestBody =>
      'Compras, saldo e eSIMs ficam salvos na sua conta.';

  @override
  String get signUp => 'Criar conta';

  @override
  String get settings => 'Ajustes';

  @override
  String get more => 'Mais';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get actionRetry => 'Tentar de novo';

  @override
  String get offlineBanner => 'Sem conexão';

  @override
  String get errorNetwork =>
      'Sem conexão com a internet. Verifique sua rede e tente de novo.';

  @override
  String get errorTimeout => 'A solicitação demorou demais. Tente de novo.';

  @override
  String get errorServer =>
      'Algo deu errado do nosso lado. Tente de novo mais tarde.';

  @override
  String get errorUnauthorized => 'Sua sessão expirou. Entre novamente.';

  @override
  String get signedOutOnDevice =>
      'Sua sessão foi encerrada neste aparelho. Entre novamente.';

  @override
  String get errorNotFound => 'Não encontramos o que você procurava.';

  @override
  String get errorUnknown => 'Algo deu errado. Tente de novo.';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get toastCopied => 'Copiado';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionClose => 'Fechar';

  @override
  String get actionGotIt => 'Entendi';

  @override
  String get actionLater => 'Mais tarde';

  @override
  String get actionPasteCode => 'Colar código';

  @override
  String get settingsGallery => 'Galeria de design (debug)';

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
      other: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Ilimitado';

  @override
  String dailyAllowance(String size) {
    return '$size por dia';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Ilimitado · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países',
      one: '$count país',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'O que é eSIM?';

  @override
  String get bannerEsimBody =>
      'Um chip digital: pronto em minutos, sem plástico';

  @override
  String get bannerEsimAction => 'Como funciona →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Convide um amigo e ganhe $reward';
  }

  @override
  String get bannerInviteAction => 'Convidar →';

  @override
  String get bannerTravelTitle => 'Online em todas as viagens';

  @override
  String get bannerTravelBody => 'Planos locais para destinos populares';

  @override
  String get bannerTravelAction => 'Ver países →';

  @override
  String get catalogEmpty => 'Nenhum destino ainda';

  @override
  String get searchRecent => 'Buscas recentes';

  @override
  String get searchClear => 'Limpar';

  @override
  String get searchCountries => 'Países';

  @override
  String get searchRegions => 'Regiões';

  @override
  String searchNoResults(String query) {
    return 'Nada encontrado para “$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Tente o nome ou o código de um país, como “Turquia” ou “US”.';

  @override
  String get searchBack => 'Voltar';

  @override
  String get compatSheetTitle => 'Meu celular é compatível com eSIM?';

  @override
  String get compatSheetIos =>
      'O Waysim não consegue verificar automaticamente o eSIM neste iPhone. Algumas versões regionais usam dois chips físicos, então um plano eSIM pode não funcionar neste celular.';

  @override
  String get compatSheetAndroid =>
      'O Waysim não conseguiu confirmar se este aparelho aceita eSIM. Consulte as especificações do fabricante antes de comprar um plano.';

  @override
  String get compatUnverifiedRow => 'Compatibilidade com eSIM não confirmada';

  @override
  String get compatModelSupportedRow =>
      'O iPhone 12 Pro aceita eSIM na maioria das regiões';

  @override
  String get compat12ProSheet =>
      'Os modelos A2341, A2406 e A2407 do iPhone 12 Pro aceitam eSIM. A versão A2408, vendida na China continental, em Hong Kong e em Macau, usa dois chips físicos. O iOS não informa esse número de modelo ao Waysim.';

  @override
  String get compatWarningTitle =>
      'Seu celular pode não ser compatível com eSIM';

  @override
  String get compatWarningBody =>
      'Você ainda pode comprar este plano, mas o eSIM não funciona em celulares sem essa tecnologia. Continuar mesmo assim?';

  @override
  String get actionContinueAnyway => 'Continuar mesmo assim';

  @override
  String get packagesUnlimited => 'Ilimitados';

  @override
  String get packagesLimited => 'Limitados';

  @override
  String get packagesChoose => 'Escolha um plano';

  @override
  String get esimActivatingNote =>
      'Em alguns países, o eSIM só é ativado depois que você chega e o celular encontra uma rede local. Até lá, os Ajustes podem mostrar “Ativando…”. Isso é normal: não apague o eSIM.';

  @override
  String get packagesEmpty => 'Nenhum plano nesta categoria';

  @override
  String get packageDetailsLink => 'Detalhes do plano';

  @override
  String buyFor(String price) {
    return 'Comprar por $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Ao fazer o pedido, você confirma que seu aparelho é compatível com eSIM e não está bloqueado por uma operadora.';

  @override
  String get oneTimePurchase =>
      'Compra única: sem assinatura nem renovação automática.';

  @override
  String get detailCoverage => 'Cobertura';

  @override
  String get detailData => 'Dados';

  @override
  String detailDataFull(String size) {
    return '$size em velocidade máxima';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Ilimitado, $size por dia em velocidade máxima';
  }

  @override
  String get detailValidity => 'Validade';

  @override
  String get detailValidityNote =>
      'Começa na primeira conexão do eSIM a uma rede no destino';

  @override
  String get detailNetwork => 'Rede';

  @override
  String get detailHotspot => 'Compartilhamento de internet';

  @override
  String get detailTopUp => 'Recarga';

  @override
  String get detailCalls => 'Chamadas e SMS';

  @override
  String get detailInstall => 'Instalação';

  @override
  String get detailAvailable => 'Disponível';

  @override
  String get detailUnavailable => 'Indisponível';

  @override
  String get detailDataOnly => 'Só dados';

  @override
  String get detailCallsIncluded => 'Incluído';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Em até $count dias',
      one: 'Em até $count dia',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Países cobertos';

  @override
  String get confirmTitle => 'Confirmar compra';

  @override
  String get confirmPrice => 'Preço';

  @override
  String get confirmBalanceNow => 'Saldo atual';

  @override
  String get confirmBalanceAfter => 'Saldo após a compra';

  @override
  String get confirmConsent =>
      'Quero que o eSIM seja emitido agora e entendo que não posso cancelar a compra depois da instalação. Compra única: sem assinatura nem renovação automática.';

  @override
  String confirmPay(String price) {
    return 'Pagar $price';
  }

  @override
  String get insufficientTitle => 'Saldo insuficiente';

  @override
  String insufficientBody(String missing) {
    return 'Faltam $missing para comprar este plano.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Recarregar $amount';
  }

  @override
  String get orderPreparing => 'Preparando seu eSIM…';

  @override
  String get orderPreparingHint => 'Isso costuma levar alguns segundos.';

  @override
  String get orderSlow =>
      'Está demorando mais que o normal. Enviaremos uma notificação quando o eSIM estiver pronto.';

  @override
  String get orderFailedTitle => 'Não foi possível concluir o pedido';

  @override
  String get orderFailedBody =>
      'Se houve cobrança, o dinheiro voltou para o seu saldo.';

  @override
  String orderPriceChanged(String price) {
    return 'O preço mudou para $price. Confira e tente de novo.';
  }

  @override
  String get orderBackToPlans => 'Voltar aos planos';

  @override
  String get actionGoToMyEsim => 'Ir para Meu eSIM';

  @override
  String get esimReadyTitle => 'Seu eSIM está pronto!';

  @override
  String get esimReadyBody =>
      'Instale agora, enquanto você tem Wi-Fi. Os dias do plano só começam a contar quando você se conectar no destino.';

  @override
  String get esimInstall => 'Instalar eSIM';

  @override
  String get maintenanceBanner =>
      'Compras e recargas estão temporariamente pausadas.';

  @override
  String get errorMaintenance =>
      'As compras estão temporariamente pausadas. Tente de novo mais tarde.';

  @override
  String get errorPackageUnavailable => 'Este plano não está mais disponível.';

  @override
  String get errorOrderFailed =>
      'Não foi possível concluir o pedido. Se houve cobrança, o dinheiro voltou para o seu saldo.';

  @override
  String get errorTooManyRequests => 'Muitas solicitações. Aguarde um momento.';

  @override
  String get errorOtpDailyLimit =>
      'Você atingiu o limite diário de códigos de acesso para este e-mail. Tente de novo amanhã.';

  @override
  String get errorAppCheckFailed =>
      'Não conseguimos verificar esta cópia do app. Atualize o Waysim ou tente de novo mais tarde.';

  @override
  String get errorBoundToOtherDevice =>
      'Este eSIM já está vinculado a outro aparelho.';

  @override
  String get agoJustNow => 'agora mesmo';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count min',
      one: 'há $count min',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count h',
      one: 'há $count h',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há $count dia',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'Processando';

  @override
  String get statusNotInstalled => 'Não instalado';

  @override
  String get statusInstalled => 'Instalado';

  @override
  String get statusActive => 'Ativo';

  @override
  String get statusUsedUp => 'Esgotado';

  @override
  String get statusExpired => 'Expirado';

  @override
  String get statusFailedRefunded => 'Falhou, reembolsado';

  @override
  String get myEsimArchiveEmpty => 'O arquivo está vazio';

  @override
  String esimLeftOf(String left, String total) {
    return 'Restam $left de $total';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restam $count dias',
      one: 'Resta $count dia',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Instale até $date';
  }

  @override
  String get esimValidityFromFirst => 'A validade começa na primeira conexão';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Atualizado $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Atualizado $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count países',
      one: '$count país',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Instalar';

  @override
  String get howTitle => 'Como funciona o eSIM';

  @override
  String get howStep1Title => 'Escolha um plano';

  @override
  String get howStep1Body =>
      'Encontre seu destino e escolha os dados e os dias de que precisa.';

  @override
  String get howStep2Title => 'Pague o plano';

  @override
  String get howStep2Body => 'Pague com cartão ou com seu saldo, em um toque.';

  @override
  String get howStep3Title => 'Instale antes de viajar';

  @override
  String get howStep3Body =>
      'Escaneie o código QR ou instale em um toque enquanto tiver Wi-Fi. Depois, não apague o eSIM.';

  @override
  String get howStep4Title => 'Ative ao chegar';

  @override
  String get howStep4Body =>
      'Selecione o eSIM Waysim para dados móveis e ative o roaming de dados.';

  @override
  String get esimDetailTitle => 'Detalhes do eSIM';

  @override
  String get installOneTap => 'Instalar em um toque';

  @override
  String installOneTapNote(String date) {
    return 'Para iPhone com iOS 17.4 ou posterior · Instale até $date';
  }

  @override
  String get installByQr => 'Instalar com código QR';

  @override
  String get installQrNote =>
      'Escaneie o código QR com a câmera do celular que você vai levar: abra esta tela em outro aparelho ou imprima o código.';

  @override
  String get installQrRetryNote =>
      'Se a instalação falhar sem mensagem de código inválido, espere 5 minutos e tente mais uma vez. Se o código não for mais válido, peça outro ao suporte.';

  @override
  String get installArrivalNote =>
      'O eSIM se conecta quando você chega ao destino e o celular encontra uma rede local.';

  @override
  String get installStuckNote =>
      'A instalação parou em “Conectando”? Feche e confira Ajustes → Celular. Se o eSIM estiver lá, não o apague. Se o iPhone disser que o código não é mais válido, não tente de novo e peça outro ao suporte.';

  @override
  String get installAlreadyIssued =>
      'Este eSIM já consta como instalado ou ativo. Confira Ajustes → Celular. Se ele não estiver lá, o código pode já ter sido usado; peça outro ao suporte. Não apague um eSIM que já está no celular.';

  @override
  String get installLinkFailed =>
      'Não foi possível abrir a instalação. Use o código QR ou a instalação manual abaixo.';

  @override
  String get installManual => 'Instalação manual';

  @override
  String get esimSmdp => 'Endereço SM-DP+';

  @override
  String get esimActivationCode => 'Código de ativação';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Código de ativação completo';

  @override
  String get esimFullActivationCodeHint =>
      'No Samsung/Android, escolha Adicionar eSIM → Escanear código QR → Inserir código de ativação manualmente e cole o código completo acima, que começa com LPA:1\$. Os nomes dos menus podem variar.';

  @override
  String get installManualIosHint =>
      'No iPhone, abra Ajustes → Celular → Adicionar eSIM → Usar Código QR → Inserir Dados Manualmente. Cole o endereço SM-DP+ e o código de ativação acima e deixe o código de confirmação vazio.';

  @override
  String get esimKeepWarning =>
      'Não apague o eSIM do celular enquanto o plano estiver ativo. Só é possível reinstalá-lo neste mesmo celular.';

  @override
  String get esimRoamingWarning =>
      'Para evitar cobranças de roaming da sua operadora, desative o roaming de dados do chip principal.';

  @override
  String get instructionsTitle => 'Instruções';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Conecte-se ao Wi-Fi.';

  @override
  String get iosStep2 => 'Abra Ajustes → Celular → Adicionar eSIM.';

  @override
  String get iosStep3 =>
      'Escolha “Usar Código QR” ou “Inserir Dados Manualmente”.';

  @override
  String get iosStep4 =>
      'Dê à linha o nome “Waysim”. Mantenha seu número principal para chamadas e iMessage.';

  @override
  String get iosStep5 =>
      'Ao chegar, ative a linha Waysim e o Roaming de Dados e selecione-a para dados celulares.';

  @override
  String get androidStep1 => 'Conecte-se ao Wi-Fi.';

  @override
  String get androidStep2 =>
      'Nas Configurações, encontre Gerenciador de chip ou SIMs e escolha Adicionar eSIM (os nomes variam conforme o celular).';

  @override
  String get androidStep3 =>
      'Escolha “Escanear código QR”. Se não conseguir, toque na opção de inserir manualmente abaixo do leitor e cole o código de ativação completo mostrado acima.';

  @override
  String get androidStep4 =>
      'Dê à linha o nome “Waysim” e mantenha o chip principal para chamadas.';

  @override
  String get androidStep5 =>
      'Ao chegar, ative a linha Waysim e o Roaming de dados e use-a para dados móveis.';

  @override
  String get usageTitle => 'Uso de dados';

  @override
  String get usageUnlimitedNote =>
      'Plano ilimitado: o uso é mostrado pela operadora';

  @override
  String get topUpPackage => 'Recarregar plano';

  @override
  String get topUpPlansTitle => 'Adicionar dados';

  @override
  String get topUpPlansSubtitle =>
      'Escolha um plano para adicionar a este eSIM';

  @override
  String get topUpPlansEmpty => 'Não há planos adicionais para este eSIM.';

  @override
  String get topUpAddedTitle => 'Plano adicionado';

  @override
  String get topUpAddedBody => 'Os novos dados e dias já estão no seu eSIM.';

  @override
  String get loginTitle => 'Entre ou crie uma conta';

  @override
  String get loginBody =>
      'Enviaremos um código de 6 dígitos para seu e-mail. Não precisa de senha.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'nome@example.com';

  @override
  String get demoAccounts => 'Contas de teste';

  @override
  String get demoNewAccount => 'Conta nova';

  @override
  String get demoExistingAccount => 'Conta com histórico';

  @override
  String demoCodeHint(String code) {
    return 'Código de teste: $code (nenhum e-mail é enviado)';
  }

  @override
  String get inviteLabel => 'Código de convite (opcional)';

  @override
  String get termsConsent =>
      'Tenho 18 anos ou mais e aceito os Termos de Uso. Para saber como tratamos os dados, consulte a Política de Privacidade.';

  @override
  String get termsConsentStart => 'Tenho 18 anos ou mais e aceito os ';

  @override
  String get termsOfUseLink => 'Termos de Uso';

  @override
  String get termsConsentMiddle =>
      '. Para saber como tratamos os dados, consulte a ';

  @override
  String get privacyPolicyLink => 'Política de Privacidade';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Digite um e-mail válido';

  @override
  String get loginErrorTerms => 'Aceite os termos para continuar';

  @override
  String get codeTitle => 'Digite o código';

  @override
  String get codeInstructions => 'Digite o código de 6 dígitos para continuar.';

  @override
  String get codeLabel => 'Código do e-mail';

  @override
  String resendIn(String time) {
    return 'Reenviar em $time';
  }

  @override
  String get resendNow => 'Reenviar';

  @override
  String get changeEmail => 'Alterar e-mail';

  @override
  String get checkSpam => 'Não recebeu? Confira a pasta de spam.';

  @override
  String get codeErrorWrong => 'Código errado. Tente de novo.';

  @override
  String get codeErrorExpired => 'Este código expirou. Solicite um novo.';

  @override
  String get codeErrorTooMany => 'Muitas tentativas. Tente de novo mais tarde.';

  @override
  String get nameTitle => 'Como podemos chamar você?';

  @override
  String get nameBody => 'Opcional: usaremos para cumprimentar você.';

  @override
  String get nameHint => 'Seu nome';

  @override
  String get actionSkip => 'Pular';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Recarregar';

  @override
  String get orders => 'Pedidos';

  @override
  String get inviteFriends => 'Convidar amigos';

  @override
  String get myDevices => 'Meus aparelhos';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get signOut => 'Sair';

  @override
  String get signOutConfirmTitle => 'Sair?';

  @override
  String get signOutConfirmBody =>
      'Tem certeza de que deseja sair da sua conta?';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get notifEsimTitle => 'Notificações';

  @override
  String get notifEsimBody => 'Status do eSIM, saldo e uso de dados';

  @override
  String get notifNewsTitle => 'Novidades e ofertas';

  @override
  String get notifNewsBody => 'Descontos e novos países';

  @override
  String aboutVersion(String version, String build) {
    return 'Versão $version ($build)';
  }

  @override
  String get aboutTagline => 'Internet móvel para viagens';

  @override
  String get aboutApp => 'Sobre o app';

  @override
  String get devicesTitle => 'Meus aparelhos';

  @override
  String get devicesNote => 'Gerencie os aparelhos conectados à sua conta.';

  @override
  String get deviceRemove => 'Remover aparelho';

  @override
  String get deviceRemoveTitle => 'Remover este aparelho?';

  @override
  String deviceRemoveBody(String device) {
    return 'Sair do Waysim em $device? Você pode entrar novamente nesse aparelho.';
  }

  @override
  String get deviceRemoved => 'Aparelho removido.';

  @override
  String get deviceThis => 'Este aparelho';

  @override
  String deviceLastSeen(String ago) {
    return 'Última atividade $ago';
  }

  @override
  String get deleteTitle => 'Excluir conta';

  @override
  String get deleteWarnTitle => 'Isso não pode ser desfeito';

  @override
  String deleteBullet1(String balance) {
    return 'Você perderá seu saldo ($balance) e seus bônus.';
  }

  @override
  String get deleteBullet2 =>
      'Planos ainda não instalados serão cancelados sem reembolso.';

  @override
  String get deleteBullet3 =>
      'Os eSIMs já instalados continuam funcionando até o fim do plano.';

  @override
  String get deleteBullet4 =>
      'Os dados pessoais são anonimizados em até 30 dias. Os registros de pagamento são mantidos pelo tempo exigido por lei.';

  @override
  String get deleteRefundNote =>
      'Quer o reembolso de uma recarga não usada? Fale com o suporte antes de excluir.';

  @override
  String get deleteSupportLink => 'Falar com o suporte';

  @override
  String deleteCodeBody(String email) {
    return 'Para confirmar, digite o código de 6 dígitos enviado para $email.';
  }

  @override
  String get deleteConfirm => 'Excluir minha conta';

  @override
  String get deleteDone => 'Conta excluída';

  @override
  String get topUpTitle => 'Recarregar saldo';

  @override
  String get topUpCurrentBalance => 'Saldo atual';

  @override
  String get topUpChooseAmount => 'Escolha o valor';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Digite um valor de $min a $max';
  }

  @override
  String get topUpMethod => 'Forma de pagamento';

  @override
  String get topUpNote =>
      'O saldo só pode ser usado em planos eSIM e não pode ser sacado. Uma recarga não usada pode ser reembolsada conforme a Política de Reembolso. O serviço de pagamento pode cobrar uma taxa.';

  @override
  String topUpButton(String amount) {
    return 'Recarregar $amount';
  }

  @override
  String get contactsTitle => 'Fale conosco';

  @override
  String get topUpDoneTitle => 'Saldo recarregado';

  @override
  String topUpDoneBody(String amount) {
    return '$amount adicionados ao seu saldo.';
  }

  @override
  String get actionDone => 'Concluir';

  @override
  String get topUpExpiredTitle => 'Pagamento expirado';

  @override
  String get topUpExpiredBody =>
      'Este pagamento não foi concluído. Comece de novo para pagar.';

  @override
  String get actionTryAgain => 'Tentar de novo';

  @override
  String get ordersTitle => 'Pedidos';

  @override
  String get ordersTabPurchases => 'Compras';

  @override
  String get ordersTabTopUps => 'Recargas';

  @override
  String get ordersTabActivity => 'Atividade';

  @override
  String get ordersEmptyPurchases => 'Nenhuma compra ainda';

  @override
  String get ordersEmptyTopUps => 'Nenhuma recarga ainda';

  @override
  String get ordersEmptyActivity => 'Nenhuma movimentação no saldo ainda';

  @override
  String get paymentDetailTitle => 'Detalhes do pagamento';

  @override
  String get paymentDetailTransaction => 'Detalhes da transação';

  @override
  String get orderDetailTitle => 'Detalhes do pedido';

  @override
  String get activityDetailTitle => 'Detalhes da atividade';

  @override
  String get detailOrderNumber => 'Número do pedido';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailPackage => 'Plano';

  @override
  String get detailFailureReason => 'Motivo da falha';

  @override
  String get detailCompletedAt => 'Concluído em';

  @override
  String get detailEsimId => 'ID do eSIM';

  @override
  String get detailOrderId => 'ID do pedido';

  @override
  String get detailViewEsim => 'Ver eSIM';

  @override
  String get detailType => 'Tipo';

  @override
  String get detailNote => 'Observação';

  @override
  String get detailBalanceAfter => 'Saldo depois';

  @override
  String get detailReference => 'Registro relacionado';

  @override
  String get detailEntryId => 'ID da atividade';

  @override
  String get detailViewReference => 'Ver detalhes relacionados';

  @override
  String get paymentDetailTopUpAmount => 'Valor da recarga';

  @override
  String get paymentDetailNumber => 'Número do pagamento';

  @override
  String get paymentDetailDate => 'Criado em';

  @override
  String get paymentDetailCredited => 'Adicionado ao saldo';

  @override
  String get paymentDetailCreditedAt => 'Creditado em';

  @override
  String get paymentDetailId => 'ID do pagamento';

  @override
  String get paymentDetailReview =>
      'Este pagamento precisa de uma análise manual antes que o saldo seja atualizado.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Pedido $number · $date';
  }

  @override
  String get orderCompleted => 'Concluído';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Recarga de plano · $place +$plan';
  }

  @override
  String get referralTitle => 'Convidar amigos';

  @override
  String referralHeroTitle(String reward) {
    return 'Ganhe $reward por amigo';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Um amigo se cadastra com seu código e você recebe $reward no saldo.';
  }

  @override
  String get referralYourCode => 'Seu código';

  @override
  String get referralShare => 'Compartilhar convite';

  @override
  String referralShareText(String code) {
    return 'Vai viajar em breve? Conheça os planos eSIM do Waysim. Use meu código de convite ao se cadastrar:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Vai viajar em breve? Conheça os planos eSIM do Waysim. Cadastre-se pelo meu link de convite:\n$link\n\nCódigo de convite: $code';
  }

  @override
  String get referralStatInvited => 'Convidados';

  @override
  String get referralStatCredited => 'Creditados';

  @override
  String get referralStatPending => 'Em análise';

  @override
  String get referralStatRejected => 'Recusados';

  @override
  String get referralRulesTitle => 'Regras';

  @override
  String get referralRule1 =>
      'O bônus só pode ser usado em planos eSIM e não pode ser sacado.';

  @override
  String get referralRule2 =>
      'Só valem novos usuários do Waysim: um bônus por aparelho.';

  @override
  String get referralRule3 => 'No máximo 10 bônus por mês.';

  @override
  String get referralRule4 =>
      'Os convites são verificados automaticamente. Convites a si mesmo e contas falsas são recusados.';

  @override
  String get referralRule5 =>
      'O valor do bônus é definido quando seu amigo se cadastra.';

  @override
  String get referralFullTerms => 'Termos completos';

  @override
  String get referralYourInvites => 'Seus convites';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward creditados';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Cadastro: $date';
  }

  @override
  String get referralEmpty => 'Nenhum convite ainda';

  @override
  String get supportSheetTitle => 'Como podemos ajudar?';

  @override
  String get supportAiTitle => 'Chat online com IA';

  @override
  String get supportAiBody => 'Respostas na hora, 24 horas';

  @override
  String get supportMailTitle => 'Escreva para nós';

  @override
  String get supportMailBody => 'Uma pessoa responderá por e-mail';

  @override
  String supportMailSubject(String id) {
    return 'Waysim — solicitação, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Descreva sua dúvida aqui.\n\n— Dados técnicos —\nID: $id\nApp: $app\nSistema: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Nenhum app de e-mail encontrado. Nosso endereço é $email.';
  }

  @override
  String get actionCopyAddress => 'Copiar endereço';

  @override
  String get chatTitle => 'Assistente Waysim';

  @override
  String get chatBadge => 'Com IA';

  @override
  String get chatDisclaimer =>
      'A IA pode errar. Ela não vê seus pagamentos nem altera seu saldo. Não envie senhas nem dados do cartão.';

  @override
  String get chatGreeting =>
      'Oi! Sou o assistente de IA do Waysim. Pergunte sobre como escolher um plano, instalar um eSIM ou se conectar no exterior.';

  @override
  String get chatChipInstall => 'Como instalo um eSIM?';

  @override
  String get chatChipChoose => 'Qual plano devo escolher?';

  @override
  String get chatChipNetwork => 'Meu eSIM não conecta';

  @override
  String get chatNotHelped => 'Não ajudou?';

  @override
  String get chatContactHuman => 'Falar com o suporte';

  @override
  String get chatInputHint => 'Digite uma mensagem';

  @override
  String get chatHistoryNote => 'O histórico do chat fica salvo por 30 dias';

  @override
  String get updateRequiredTitle => 'Atualize o app';

  @override
  String get updateRequiredBody =>
      'Esta versão não é mais compatível. Atualize o Waysim para continuar comprando e usando seus eSIMs.';

  @override
  String get updateRequiredAction => 'Atualizar';

  @override
  String get integrityWarningTitle =>
      'Este aparelho não pode ganhar bônus por convite';

  @override
  String get integrityWarningBody =>
      'Seu celular parece modificado (root, jailbreak ou emulador). Todo o resto funciona normalmente.';

  @override
  String get noConnectionTitle => 'Você está offline';

  @override
  String get noConnectionBody =>
      'O Waysim precisa de internet para carregar os planos e seus eSIMs. Verifique o Wi‑Fi ou os dados móveis e tente de novo.';

  @override
  String get noConnectionWaiting => 'Aguardando conexão…';

  @override
  String get noConnectionContinue => 'Continuar offline';

  @override
  String get statusSuspended => 'Suspenso';

  @override
  String get statusCancelled => 'Cancelado';

  @override
  String get statusRevoked => 'Revogado';

  @override
  String get statusFailed => 'Falhou';

  @override
  String get paymentReview => 'Pagamento em análise';

  @override
  String get paymentPending => 'Pendente';

  @override
  String get supportTeam => 'Equipe de suporte';

  @override
  String get supportLiveDisclaimer =>
      'Suas mensagens vão para a equipe de suporte do Waysim.';

  @override
  String get supportLiveGreeting =>
      'Envie sua dúvida sobre o Waysim ou seu eSIM.';

  @override
  String get inviteCodeInvalid =>
      'Código de convite inválido. Confira e tente de novo.';

  @override
  String get paymentFailed => 'Pagamento não concluído';

  @override
  String get paymentFailedBody =>
      'Este pagamento não foi concluído. Fale com o suporte se houve cobrança.';

  @override
  String get activationOnInstall => 'Começa quando o eSIM é instalado.';

  @override
  String get notifPromptTitle =>
      'Permita as notificações para aproveitar melhor o Waysim';

  @override
  String get notifPromptBody =>
      'Receba alertas, como o de poucos dados restantes. Às vezes também enviaremos ofertas; você pode mudar suas preferências quando quiser no perfil.';

  @override
  String get notifPromptLater => 'Talvez depois';

  @override
  String get notifPromptEnable => 'Ativar';

  @override
  String get compatNoRow => 'Seu aparelho não é compatível com eSIM';

  @override
  String get compatNoSheetTitle => 'Verifique seu aparelho';

  @override
  String get compatNoBody =>
      'Talvez você não consiga usar o Waysim neste aparelho.';

  @override
  String get compatNoOtherLead => 'Se estiver comprando para outro aparelho, ';

  @override
  String get compatNoOtherBold =>
      'confirme que ele aceita eSIM e não está bloqueado por uma operadora ou rede.';

  @override
  String get compatYesRow => 'Seu aparelho é compatível com eSIM';

  @override
  String get compatYesLead =>
      'Ótimo! Se você comprou o aparelho de uma operadora, ';

  @override
  String get compatYesBold =>
      'confirme que ele não está bloqueado por uma operadora ou rede.';

  @override
  String get compatLockTitle =>
      'Como verificar se o aparelho está bloqueado por uma operadora ou rede';

  @override
  String get compatLockIos =>
      'Abra Ajustes → Geral → Sobre. Em Bloqueio de Operadora deve aparecer “Sem restrições de SIM”. Um bloqueio pode impedir que um eSIM de viagem funcione.';

  @override
  String get compatLockAndroid =>
      'Abra as configurações do aparelho e procure bloqueio de SIM, operadora ou rede (por exemplo, Configurações → Conexões → Gerenciador de chip). Se não houver bloqueio nem restrições, está tudo certo!';

  @override
  String get compatLockTip =>
      'Se aparecer um bloqueio ou restrição, talvez seja preciso falar com sua operadora.';

  @override
  String get compatNoCheckDevices => 'Ver aparelhos compatíveis';

  @override
  String get installTroubleTitle => 'A instalação não funciona?';

  @override
  String get installTroubleStep1 => 'Use um Wi-Fi estável e desative a VPN.';

  @override
  String get installTroubleStep2 =>
      'Confira primeiro Ajustes → Celular. Se o eSIM já estiver lá, não o apague. Se não estiver e não apareceu erro de código inválido, reinicie o celular e tente mais uma vez.';

  @override
  String get installTroubleStepResetIos =>
      'Só se o próprio Wi-Fi ou os dados móveis estiverem falhando: Ajustes → Geral → Transferir ou Redefinir o iPhone → Redefinir → Redefinir Ajustes de Rede. Isso remove as senhas de Wi-Fi salvas. Não corrige um código eSIM inválido.';

  @override
  String get installTroubleStepResetAndroid =>
      'Só se o próprio Wi-Fi ou os dados móveis estiverem falhando: Configurações → Sistema → Opções de redefinição → Redefinir Wi-Fi, rede móvel e Bluetooth. Isso remove as senhas de Wi-Fi salvas. Não corrige um código eSIM inválido.';

  @override
  String get installTroubleStep4 =>
      'Se o celular disser que o código não é mais válido, não tente de novo o mesmo código QR ou manual. Peça outro ao suporte; não apague um eSIM que já está no celular.';

  @override
  String get installTroubleStep5 =>
      'Ainda não deu certo? Fale com o suporte pelo app.';

  @override
  String installStuckTitle(int minutes) {
    return 'Instalando há $minutes min';
  }

  @override
  String get installStuckBody =>
      'Feche a instalação e confira Ajustes → Celular. Se o celular disser que o código não é mais válido, peça outro ao suporte. Redefinir os ajustes de rede não renova o código.';

  @override
  String get installStuckRestart => 'Reiniciar cronômetro';

  @override
  String get installCancelledByProvider =>
      'Este eSIM consta como cancelado. Redefinir os ajustes de rede não recupera o código. Fale com o suporte.';

  @override
  String get installNetworkResetGuide => 'Passos para redefinir a rede';

  @override
  String get installNetworkResetWarning =>
      'Redefinir Ajustes de Rede não apaga os eSIMs salvos. Remove as senhas de Wi-Fi e redefine os ajustes de celular, VPN e APN, então sua conexão pode cair por um tempo. Não escolha apagar todos os eSIMs.';

  @override
  String get installNetworkResetSettingsHint =>
      'No iPhone, isso abre os ajustes do Waysim. Toque em Ajustes no canto superior esquerdo e depois em Geral → Transferir ou Redefinir o iPhone → Redefinir → Redefinir Ajustes de Rede.';

  @override
  String get installResetStep1 => 'Abra o app Ajustes do iPhone';

  @override
  String get installResetStep2 => 'Geral';

  @override
  String get installResetStep3 => 'Transferir ou Redefinir o iPhone';

  @override
  String get installResetStep4 => 'Redefinir';

  @override
  String get installResetStep5 => 'Redefinir Ajustes de Rede';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'O eSIM foi instalado? Se travou, abra o app para ver como resolver.';

  @override
  String get installOpenSettings => 'Abrir Ajustes';

  @override
  String get installOpenSettingsHint => 'Abre os Ajustes do celular.';

  @override
  String get cardWaitingTitle => 'Confirmando seu pagamento';

  @override
  String get cardWaitingBody =>
      'Isso costuma levar alguns segundos. A tela se atualiza sozinha.';

  @override
  String get cardProcessingTitle => 'Pagamento em processamento';

  @override
  String get cardProcessingBody =>
      'Está demorando mais que o normal. Você pode fechar esta tela: enviaremos uma notificação quando o pagamento for aprovado.';

  @override
  String get cardFailedBody =>
      'O pagamento não foi aprovado. Tente de novo ou use outro cartão.';

  @override
  String get cardOnBalanceBody =>
      'Não conseguimos fazer o pedido, então seu pagamento foi adicionado ao saldo. Escolha um plano de novo e pague com o saldo.';

  @override
  String get paymentRefunded => 'Reembolsado';

  @override
  String get paymentCardRefund => 'Reembolso no cartão';

  @override
  String get paymentOrderTitle => 'Compra de eSIM';

  @override
  String get orderTopUpTitle => 'Recarga de saldo';

  @override
  String get onboardingLandedTitle => 'Você pousou.\nA internet, não.';

  @override
  String get onboardingLandedBody =>
      'O mapa não carrega, não dá para chamar um táxi e o Wi-Fi do aeroporto pede cadastro de novo.';

  @override
  String get onboardingLandedAction => 'Já vi isso. E agora?';

  @override
  String get onboardingWhereTitle => 'Para onde vamos?';

  @override
  String get onboardingWhereBody =>
      'Mais de 200 países e regiões. Escolha o destino e o plano em poucos toques.';

  @override
  String get onboardingEsimTitle => 'Sem plástico.\nSem clipe.';

  @override
  String get onboardingEsimBody =>
      'O eSIM é instalado pelo app em poucos minutos. É mais fácil em casa, no Wi-Fi.';

  @override
  String get onboardingOnlineTitle => 'Pousou\ne já está online';

  @override
  String get onboardingOnlineBody =>
      'Ative o eSIM da Waysim, e mapas, conversas e táxis funcionam na hora.';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get onboardingStart => 'Vamos lá';

  @override
  String topUpStorePrice(String price) {
    return 'Você paga $price';
  }

  @override
  String get topUpUnavailable =>
      'As recargas estão temporariamente indisponíveis. Tente mais tarde.';

  @override
  String get achievements => 'Conquistas';

  @override
  String get friends => 'Amigos';

  @override
  String get myTickets => 'Meus bilhetes';

  @override
  String levelLabel(int level) {
    return 'Nível $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moedas',
      one: '$count moeda',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Seu ano termina em $date. Tempo restante: $days. Depois os níveis recomeçam.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'eSIMs que faltam para o nível $level: $count';
  }

  @override
  String get levelTop => 'Você completou toda a rota';

  @override
  String levelNeed(int count) {
    return 'eSIMs a instalar: $count';
  }

  @override
  String get levelsTitle => 'Níveis';

  @override
  String get ticketsEmpty =>
      'Um bilhete aparece quando você instala um eSIM. Os bilhetes nunca são zerados.';

  @override
  String get allTickets => 'Todos os bilhetes';

  @override
  String get statTrips => 'Viagens';

  @override
  String get statData => 'Dados';

  @override
  String get statDays => 'Dias online';

  @override
  String get rulesTitle => 'O que conta';

  @override
  String ruleLevel(String price) {
    return 'Contam para o nível os eSIMs a partir de $price comprados com dinheiro e instalados.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Quando um amigo instalar seu presente a partir de $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Amigo convidado, após o primeiro eSIM a partir de $price: $inviter para você, $invitee para ele. Convites premiados por ano: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Após o último nível, um eSIM a partir de $price para um país novo rende $coins. Cada país uma vez por ano.';
  }

  @override
  String ruleCoins(String price) {
    return '1 moeda = $price. As moedas valem só para eSIM: não podem ser sacadas nem enviadas.';
  }

  @override
  String get ruleOrder =>
      'Um pedido pago com moedas não conta para o nível nem rende novas moedas.';

  @override
  String get ruleRefund =>
      'Em um reembolso, as moedas gastas voltam e os prêmios desse eSIM são retirados.';

  @override
  String get ruleReset =>
      'Os níveis recomeçam uma vez por ano. Moedas e bilhetes permanecem.';

  @override
  String get coinHistory => 'Histórico';

  @override
  String get coinHistoryEmpty => 'Ainda não há moedas';

  @override
  String get coinSpend => 'Gastar em um eSIM';

  @override
  String get coinKindLevel => 'Novo nível';

  @override
  String get coinKindGift => 'Presente instalado';

  @override
  String get coinKindReferral => 'Convite';

  @override
  String get coinKindCountry => 'País novo';

  @override
  String get coinKindSpend => 'Pago com moedas';

  @override
  String get coinKindReturn => 'Moedas devolvidas';

  @override
  String get coinKindClawback => 'Prêmio retirado';

  @override
  String get coinKindAdjustment => 'Ajuste';

  @override
  String get yourFriendId => 'Seu ID para amigos';

  @override
  String get addFriend => 'Adicionar amigo';

  @override
  String get friendIdHint =>
      'Digite o ID do seu amigo. Ele fica no topo do perfil.';

  @override
  String get friendIdField => 'ID do amigo';

  @override
  String get actionFind => 'Buscar';

  @override
  String get friendNotFound => 'Esse ID não existe. Confira e tente de novo.';

  @override
  String get sendRequest => 'Enviar pedido';

  @override
  String get requestSent => 'Pedido enviado';

  @override
  String get friendRequestIncoming => 'quer adicionar você como amigo';

  @override
  String get alreadyFriends => 'Vocês já são amigos';

  @override
  String get thisIsYou => 'Este é o seu ID';

  @override
  String get actionAccept => 'Aceitar';

  @override
  String get actionDecline => 'Recusar';

  @override
  String get actionCancelRequest => 'Cancelar pedido';

  @override
  String get friendsEmptyTitle => 'Viajem juntos';

  @override
  String get friendsEmptyBody =>
      'Adicione amigos pelo ID, veja os níveis deles e dê eSIMs de presente.';

  @override
  String get friendRemove => 'Remover dos amigos';

  @override
  String get friendBlock => 'Bloquear';

  @override
  String get friendUnblock => 'Desbloquear';

  @override
  String friendRemoveBody(String name) {
    return '$name vai sair dos seus amigos.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name não poderá enviar pedidos nem presentes para você.';
  }

  @override
  String get blockedTitle => 'Bloqueados';

  @override
  String get blockedEmpty => 'Você não bloqueou ninguém';

  @override
  String get giveEsim => 'Dar um eSIM';

  @override
  String get myGifts => 'Meus presentes';

  @override
  String get giftsSent => 'Enviados';

  @override
  String get giftsReceived => 'Recebidos';

  @override
  String get giftsEmpty => 'Ainda não há presentes';

  @override
  String giftTo(String name) {
    return 'para $name';
  }

  @override
  String giftFrom(String name) {
    return 'Presente de $name';
  }

  @override
  String get giftStatusPending => 'Aguardando';

  @override
  String giftSentYou(String name) {
    return '$name enviou um presente para você';
  }

  @override
  String get giftOpen => 'Abrir presente';

  @override
  String get giftDaysStart => 'Os dias começam quando você se conectar lá.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins quando $name instalar';
  }

  @override
  String get giftOnTheWay => 'O presente está a caminho';

  @override
  String giftNotified(String name) {
    return '$name acabou de ser avisado.';
  }

  @override
  String giftSentTo(String name) {
    return 'Presente para $name enviado';
  }

  @override
  String get someFriend => 'um amigo';

  @override
  String get checkoutForFriend => 'Este eSIM é para um amigo';

  @override
  String get checkoutOneMore => 'Mais um para um amigo';

  @override
  String get checkoutChooseFriend => 'Escolha um amigo';

  @override
  String get checkoutNoFriends =>
      'Adicione um amigo primeiro para enviar um presente.';

  @override
  String giftPaper(int number) {
    return 'Papel de presente $number';
  }

  @override
  String get giftMessage => 'Escreva um recado';

  @override
  String checkoutUseCoins(int count) {
    return 'Usar moedas: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Cobrem $value de $price';
  }

  @override
  String get checkoutYourEsim => 'Seu eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Presente para $name';
  }

  @override
  String get checkoutToPay => 'A pagar';

  @override
  String checkoutPayCoins(int count) {
    return 'Pagar com moedas: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'O celular de $name pode não ser compatível com eSIM.';
  }

  @override
  String get checkoutLevelStep => '+1 no seu nível após instalar';

  @override
  String get checkoutTooCheap =>
      'Este eSIM é barato demais para contar em níveis e moedas';

  @override
  String get errorNotFriends => 'Você só pode enviar presentes para amigos.';

  @override
  String get errorFriendBlocked => 'Esta pessoa está bloqueada.';

  @override
  String get errorFriendLimit => 'Você atingiu o limite de amigos.';

  @override
  String get errorGiftUnavailable => 'Este presente não está disponível.';

  @override
  String get errorInsufficientCoins => 'Way Coin insuficiente.';

  @override
  String eventLevelUpBody(String name) {
    return 'Agora você é: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Novo bilhete: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name instalou seu presente';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Agora você tem $coins.';
  }

  @override
  String get eventSeasonTitle => 'Ano novo, rota nova';

  @override
  String eventSeasonBody(int level) {
    return 'Você terminou no nível $level. Os níveis e os prêmios recomeçam.';
  }

  @override
  String get eventSeasonKeep => 'Suas moedas e bilhetes permanecem.';

  @override
  String referralCoinsHero(String coins) {
    return '$coins por um amigo';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Seu amigo ganha $coins. Vocês dois recebem após a instalação do primeiro eSIM dele a partir de $price.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Convites premiados por ano: $count';
  }

  @override
  String get scanQr => 'Ler código QR';

  @override
  String get scanQrNoCamera =>
      'Sem acesso à câmera. Permita nas configurações do telefone ou digite o ID.';

  @override
  String get friendQrHint =>
      'Seu amigo pode ler este código para adicionar você';

  @override
  String get photoTitle => 'Foto do perfil';

  @override
  String get photoVisible => 'Seus amigos a veem.';

  @override
  String get photoChoose => 'Escolher uma foto';

  @override
  String get photoRemove => 'Remover a foto';

  @override
  String get photoFailed => 'Não foi possível abrir a foto. Tente outra.';
}
