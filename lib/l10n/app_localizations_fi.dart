// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appName => 'Waysim';

  @override
  String get tabHome => 'Etusivu';

  @override
  String get tabMyEsim => 'Oma eSIM';

  @override
  String get tabProfile => 'Profiili';

  @override
  String greetingNamed(String name) {
    return 'Hei, $name!';
  }

  @override
  String get greeting => 'Hei!';

  @override
  String get signIn => 'Kirjaudu';

  @override
  String get searchHint => 'Missä tarvitset eSIMin?';

  @override
  String get supportFabLabel => 'Tuki';

  @override
  String get homeLocal => 'Paikallinen';

  @override
  String get homeRegional => 'Alueellinen';

  @override
  String priceFrom(String price) {
    return 'alk. $price';
  }

  @override
  String get myEsimTitle => 'Oma eSIM';

  @override
  String get myEsimCurrent => 'Nykyiset';

  @override
  String get myEsimArchive => 'Arkisto';

  @override
  String get myEsimEmptyTitle => 'Ei vielä eSIMejä';

  @override
  String get myEsimEmptyBody =>
      'Osta paketti matkallesi – se vie vain pari minuuttia.';

  @override
  String get buyEsim => 'Hanki eSIM';

  @override
  String get howEsimWorks => 'Näin eSIM toimii';

  @override
  String get profileTitle => 'Profiili';

  @override
  String get profileGuestTitle => 'Kirjaudu ostaaksesi eSIMejä';

  @override
  String get profileGuestBody =>
      'Ostokset, saldo ja eSIMit tallentuvat tilillesi.';

  @override
  String get signUp => 'Rekisteröidy';

  @override
  String get settings => 'Asetukset';

  @override
  String get more => 'Lisää';

  @override
  String get settingsLanguage => 'Kieli';

  @override
  String get settingsTheme => 'Teema';

  @override
  String get themeLight => 'Vaalea';

  @override
  String get themeDark => 'Tumma';

  @override
  String get actionRetry => 'Yritä uudelleen';

  @override
  String get offlineBanner => 'Ei yhteyttä';

  @override
  String get errorNetwork =>
      'Ei internetyhteyttä. Tarkista verkko ja yritä uudelleen.';

  @override
  String get errorTimeout => 'Pyyntö aikakatkaistiin. Yritä uudelleen.';

  @override
  String get errorServer =>
      'Meillä meni jokin vikaan. Yritä myöhemmin uudelleen.';

  @override
  String get errorUnauthorized =>
      'Istuntosi on vanhentunut. Kirjaudu uudelleen.';

  @override
  String get signedOutOnDevice =>
      'Sinut kirjattiin ulos tällä laitteella. Kirjaudu uudelleen.';

  @override
  String get errorNotFound => 'Emme löytäneet etsimääsi.';

  @override
  String get errorUnknown => 'Jokin meni vikaan. Yritä uudelleen.';

  @override
  String get actionCopy => 'Kopioi';

  @override
  String get toastCopied => 'Kopioitu';

  @override
  String get actionContinue => 'Jatka';

  @override
  String get actionCancel => 'Peruuta';

  @override
  String get actionClose => 'Sulje';

  @override
  String get actionGotIt => 'Selvä';

  @override
  String get actionLater => 'Myöhemmin';

  @override
  String get actionPasteCode => 'Liitä koodi';

  @override
  String get settingsGallery => 'Designgalleria (debug)';

  @override
  String unitGb(String value) {
    return '$value Gt';
  }

  @override
  String unitMb(String value) {
    return '$value Mt';
  }

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää',
      one: '$count päivä',
    );
    return '$_temp0';
  }

  @override
  String get dataUnlimited => 'Rajaton';

  @override
  String dailyAllowance(String size) {
    return '$size päivässä';
  }

  @override
  String unlimitedPlan(String daily, String days) {
    return 'Rajaton · $daily · $days';
  }

  @override
  String regionCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maata',
      one: '$count maa',
    );
    return '$_temp0';
  }

  @override
  String get bannerEsimTitle => 'Mikä on eSIM?';

  @override
  String get bannerEsimBody =>
      'Digitaalinen SIM-kortti: käyttöön minuuteissa, ilman muovia';

  @override
  String get bannerEsimAction => 'Näin se toimii →';

  @override
  String bannerInviteTitle(String reward) {
    return 'Kutsu ystävä – saat $reward';
  }

  @override
  String get bannerInviteAction => 'Kutsu →';

  @override
  String get bannerTravelTitle => 'Verkossa joka matkalla';

  @override
  String get bannerTravelBody => 'Paikalliset paketit suosittuihin kohteisiin';

  @override
  String get bannerTravelAction => 'Katso maat →';

  @override
  String get catalogEmpty => 'Ei vielä kohteita';

  @override
  String get searchRecent => 'Viimeisimmät haut';

  @override
  String get searchClear => 'Tyhjennä';

  @override
  String get searchCountries => 'Maat';

  @override
  String get searchRegions => 'Alueet';

  @override
  String searchNoResults(String query) {
    return 'Ei tuloksia haulle ”$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Kokeile maan nimeä tai koodia, esim. ”Turkki” tai ”US”.';

  @override
  String get searchBack => 'Takaisin';

  @override
  String get compatSheetTitle => 'Tukeeko puhelimeni eSIMiä?';

  @override
  String get compatSheetIos =>
      'Waysim ei voi tarkistaa tämän iPhonen eSIM-laitteistoa automaattisesti. Joissakin alueellisissa malleissa on kaksi fyysistä SIM-korttia, joten eSIM-paketti ei ehkä toimi tässä puhelimessa.';

  @override
  String get compatSheetAndroid =>
      'Waysim ei voinut varmistaa tämän laitteen eSIM-tukea. Tarkista valmistajan tiedot ennen paketin ostamista.';

  @override
  String get compatUnverifiedRow => 'eSIM-tukea ei varmistettu';

  @override
  String get compatModelSupportedRow =>
      'iPhone 12 Pro tukee eSIMiä useimmilla alueilla';

  @override
  String get compat12ProSheet =>
      'iPhone 12 Pro -mallit A2341, A2406 ja A2407 tukevat eSIMiä. Manner-Kiinassa, Hongkongissa ja Macaossa myytävässä mallissa A2408 on kaksi fyysistä SIM-korttia. iOS ei kerro tätä mallinumeroa Waysimille.';

  @override
  String get compatWarningTitle => 'Puhelimesi ei ehkä tue eSIMiä';

  @override
  String get compatWarningBody =>
      'Voit silti ostaa paketin, mutta eSIM ei toimi puhelimessa ilman eSIM-tukea. Jatketaanko?';

  @override
  String get actionContinueAnyway => 'Jatka silti';

  @override
  String get packagesUnlimited => 'Rajaton';

  @override
  String get packagesLimited => 'Rajallinen';

  @override
  String get packagesChoose => 'Valitse paketti';

  @override
  String get esimActivatingNote =>
      'Joissakin maissa eSIM aktivoituu vasta, kun olet perillä ja puhelin löytää paikallisen verkon. Siihen asti asetuksissa voi lukea ”Aktivoidaan…”. Se on normaalia: älä poista eSIMiä.';

  @override
  String get packagesEmpty => 'Ei paketteja tässä luokassa';

  @override
  String get packageDetailsLink => 'Paketin tiedot';

  @override
  String buyFor(String price) {
    return 'Osta hintaan $price';
  }

  @override
  String get purchaseDisclaimer =>
      'Tilaamalla vahvistat, että laitteesi tukee eSIMiä eikä ole operaattorilukittu.';

  @override
  String get oneTimePurchase =>
      'Kertaostos – ei tilausta eikä automaattista uusimista.';

  @override
  String get detailCoverage => 'Kattavuus';

  @override
  String get detailData => 'Data';

  @override
  String detailDataFull(String size) {
    return '$size täydellä nopeudella';
  }

  @override
  String detailDataUnlimited(String size) {
    return 'Rajaton, $size päivässä täydellä nopeudella';
  }

  @override
  String get detailValidity => 'Voimassaolo';

  @override
  String get detailValidityNote =>
      'Alkaa, kun eSIM yhdistää ensimmäisen kerran verkkoon kohteessa';

  @override
  String get detailNetwork => 'Verkko';

  @override
  String get detailHotspot => 'Yhteyden jako';

  @override
  String get detailTopUp => 'Lisälataus';

  @override
  String get detailCalls => 'Puhelut ja tekstiviestit';

  @override
  String get detailInstall => 'Asennus';

  @override
  String get detailAvailable => 'Saatavilla';

  @override
  String get detailUnavailable => 'Ei saatavilla';

  @override
  String get detailDataOnly => 'Vain data';

  @override
  String get detailCallsIncluded => 'Sisältyy';

  @override
  String detailInstallWithin(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivän kuluessa',
      one: '$count päivän kuluessa',
    );
    return '$_temp0';
  }

  @override
  String get coverageCountries => 'Kattavuusmaat';

  @override
  String get confirmTitle => 'Vahvista ostos';

  @override
  String get confirmPrice => 'Hinta';

  @override
  String get confirmBalanceNow => 'Saldo nyt';

  @override
  String get confirmBalanceAfter => 'Saldo ostoksen jälkeen';

  @override
  String get confirmConsent =>
      'Haluan eSIMin heti ja ymmärrän, etten voi perua ostosta asennuksen jälkeen. Kertaostos – ei tilausta eikä automaattista uusimista.';

  @override
  String confirmPay(String price) {
    return 'Maksa $price';
  }

  @override
  String get insufficientTitle => 'Saldo ei riitä';

  @override
  String insufficientBody(String missing) {
    return 'Tarvitset vielä $missing tämän paketin ostamiseen.';
  }

  @override
  String insufficientAction(String amount) {
    return 'Lataa $amount';
  }

  @override
  String get orderPreparing => 'Valmistellaan eSIMiäsi…';

  @override
  String get orderPreparingHint => 'Tämä kestää yleensä muutaman sekunnin.';

  @override
  String get orderSlow =>
      'Tämä kestää tavallista pidempään. Lähetämme ilmoituksen, kun eSIM on valmis.';

  @override
  String get orderFailedTitle => 'Tilausta ei voitu viimeistellä';

  @override
  String get orderFailedBody =>
      'Jos sinua veloitettiin, rahat on palautettu saldollesi.';

  @override
  String orderPriceChanged(String price) {
    return 'Hinta muuttui: $price. Tarkista se ja yritä uudelleen.';
  }

  @override
  String get orderBackToPlans => 'Takaisin paketteihin';

  @override
  String get actionGoToMyEsim => 'Siirry kohtaan Oma eSIM';

  @override
  String get esimReadyTitle => 'eSIM on valmis!';

  @override
  String get esimReadyBody =>
      'Asenna se nyt, kun sinulla on Wi-Fi. Paketin päivät alkavat kulua vasta, kun yhdistät kohteessa.';

  @override
  String get esimInstall => 'Asenna eSIM';

  @override
  String get maintenanceBanner =>
      'Ostokset ja lataukset ovat tilapäisesti tauolla.';

  @override
  String get errorMaintenance =>
      'Ostokset ovat tilapäisesti tauolla. Yritä myöhemmin uudelleen.';

  @override
  String get errorPackageUnavailable => 'Tämä paketti ei ole enää saatavilla.';

  @override
  String get errorOrderFailed =>
      'Tilausta ei voitu viimeistellä. Jos sinua veloitettiin, rahat on palautettu saldollesi.';

  @override
  String get errorTooManyRequests => 'Liikaa pyyntöjä. Odota hetki.';

  @override
  String get errorOtpDailyLimit =>
      'Olet saavuttanut tämän sähköpostin kirjautumiskoodien päivärajan. Yritä huomenna uudelleen.';

  @override
  String get errorAppCheckFailed =>
      'Emme voineet varmentaa tätä sovelluksen kopiota. Päivitä Waysim tai yritä myöhemmin uudelleen.';

  @override
  String get errorBoundToOtherDevice =>
      'Tämä eSIM on jo liitetty toiseen laitteeseen.';

  @override
  String get agoJustNow => 'juuri nyt';

  @override
  String agoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min sitten',
      one: '$count min sitten',
    );
    return '$_temp0';
  }

  @override
  String agoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count t sitten',
      one: '$count t sitten',
    );
    return '$_temp0';
  }

  @override
  String agoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää sitten',
      one: '$count päivä sitten',
    );
    return '$_temp0';
  }

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get statusProvisioning => 'Käsitellään';

  @override
  String get statusNotInstalled => 'Ei asennettu';

  @override
  String get statusInstalled => 'Asennettu';

  @override
  String get statusActive => 'Aktiivinen';

  @override
  String get statusUsedUp => 'Käytetty loppuun';

  @override
  String get statusExpired => 'Vanhentunut';

  @override
  String get statusFailedRefunded => 'Epäonnistui, hyvitetty';

  @override
  String get myEsimArchiveEmpty => 'Arkisto on tyhjä';

  @override
  String esimLeftOf(String left, String total) {
    return '$left / $total jäljellä';
  }

  @override
  String esimDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count päivää jäljellä',
      one: '$count päivä jäljellä',
    );
    return '$_temp0';
  }

  @override
  String esimInstallBy(String date) {
    return 'Asenna viimeistään $date';
  }

  @override
  String get esimValidityFromFirst =>
      'Voimassaolo alkaa ensimmäisestä yhteydestä';

  @override
  String esimDeviceUpdated(String device, String ago) {
    return '$device · Päivitetty $ago';
  }

  @override
  String esimUpdated(String ago) {
    return 'Päivitetty $ago';
  }

  @override
  String esimRegionTitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maata',
      one: '$count maa',
    );
    return '$name ($_temp0)';
  }

  @override
  String esimPackageLine(String volume, String duration) {
    return '$volume · $duration';
  }

  @override
  String get actionInstall => 'Asenna';

  @override
  String get howTitle => 'Näin eSIM toimii';

  @override
  String get howStep1Title => 'Valitse paketti';

  @override
  String get howStep1Body =>
      'Etsi matkakohteesi ja valitse tarvitsemasi datamäärä ja päivät.';

  @override
  String get howStep2Title => 'Maksa paketti';

  @override
  String get howStep2Body =>
      'Maksa kortilla tai saldolla – yhdellä napautuksella.';

  @override
  String get howStep3Title => 'Asenna ennen matkaa';

  @override
  String get howStep3Body =>
      'Skannaa QR-koodi tai asenna yhdellä napautuksella, kun sinulla on Wi-Fi. Älä sen jälkeen poista eSIMiä.';

  @override
  String get howStep4Title => 'Ota käyttöön perillä';

  @override
  String get howStep4Body =>
      'Valitse Waysim-eSIM mobiilidatalle ja ota sille käyttöön dataverkkovierailu.';

  @override
  String get esimDetailTitle => 'eSIMin tiedot';

  @override
  String get installOneTap => 'Asenna yhdellä napautuksella';

  @override
  String installOneTapNote(String date) {
    return 'iPhonelle, jossa on iOS 17.4 tai uudempi · Asenna viimeistään $date';
  }

  @override
  String get installByQr => 'Asenna QR-koodilla';

  @override
  String get installQrNote =>
      'Skannaa QR-koodi matkapuhelimesi kameralla: avaa tämä näyttö toisella laitteella tai tulosta koodi.';

  @override
  String get installQrRetryNote =>
      'Jos asennus epäonnistuu ilman ilmoitusta virheellisestä koodista, odota 5 minuuttia ja yritä kerran uudelleen. Jos koodi ei ole enää voimassa, pyydä tuelta uusi.';

  @override
  String get installArrivalNote =>
      'eSIM yhdistää, kun saavut kohteeseen ja puhelin löytää paikallisen verkon.';

  @override
  String get installStuckNote =>
      'Jumittuuko asennus kohtaan ”Yhdistetään”? Sulje se ja katso Asetukset → Mobiiliverkko. Jos eSIM on siellä, älä poista sitä. Jos iPhone ilmoittaa, ettei koodi ole enää voimassa, älä yritä sitä uudelleen vaan pyydä tuelta uusi.';

  @override
  String get installAlreadyIssued =>
      'Tämä eSIM on jo merkitty asennetuksi tai aktiiviseksi. Katso Asetukset → Mobiiliverkko. Jos se puuttuu, koodi on ehkä käytetty; pyydä tuelta uusi. Älä poista puhelimessa jo olevaa eSIMiä.';

  @override
  String get installLinkFailed =>
      'Asennusta ei voitu avata. Käytä alla olevaa QR-koodia tai manuaalista asennusta.';

  @override
  String get installManual => 'Manuaalinen asennus';

  @override
  String get esimSmdp => 'SM-DP+-osoite';

  @override
  String get esimActivationCode => 'Aktivointikoodi';

  @override
  String get esimIccid => 'ICCID';

  @override
  String get esimFullActivationCode => 'Koko aktivointikoodi';

  @override
  String get esimFullActivationCodeHint =>
      'Valitse Samsungilla/Androidilla Lisää eSIM → Skannaa QR-koodi → Anna aktivointikoodi käsin ja liitä yllä oleva koko koodi, joka alkaa LPA:1\$. Valikkojen nimet voivat vaihdella.';

  @override
  String get installManualIosHint =>
      'Avaa iPhonessa Asetukset → Mobiiliverkko → Lisää eSIM → Käytä QR-koodia → Anna tiedot käsin. Liitä yllä oleva SM-DP+-osoite ja aktivointikoodi ja jätä vahvistuskoodi tyhjäksi.';

  @override
  String get esimKeepWarning =>
      'Älä poista eSIMiä puhelimesta paketin ollessa aktiivinen. Voit asentaa sen uudelleen vain samaan puhelimeen.';

  @override
  String get esimRoamingWarning =>
      'Vältä oman operaattorisi roaming-maksut poistamalla dataverkkovierailu käytöstä pää-SIMissäsi.';

  @override
  String get instructionsTitle => 'Ohjeet';

  @override
  String get tabIphone => 'iPhone';

  @override
  String get tabAndroid => 'Android';

  @override
  String get iosStep1 => 'Yhdistä Wi-Fiin.';

  @override
  String get iosStep2 => 'Avaa Asetukset → Mobiiliverkko → Lisää eSIM.';

  @override
  String get iosStep3 => 'Valitse ”Käytä QR-koodia” tai ”Anna tiedot käsin”.';

  @override
  String get iosStep4 =>
      'Anna liittymälle nimi ”Waysim”. Pidä päänumerosi puheluita ja iMessagea varten.';

  @override
  String get iosStep5 =>
      'Kun laskeudut, ota Waysim-liittymä ja dataverkkovierailu käyttöön ja valitse se mobiilidatalle.';

  @override
  String get androidStep1 => 'Yhdistä Wi-Fiin.';

  @override
  String get androidStep2 =>
      'Etsi asetuksista SIM-hallinta tai SIM-kortit ja valitse Lisää eSIM (nimet vaihtelevat puhelimittain).';

  @override
  String get androidStep3 =>
      'Valitse ”Skannaa QR-koodi”. Jos et voi skannata, napauta skannerin alla olevaa manuaalista syöttöä ja liitä yllä oleva koko aktivointikoodi.';

  @override
  String get androidStep4 =>
      'Anna liittymälle nimi ”Waysim” ja pidä pää-SIM puheluita varten.';

  @override
  String get androidStep5 =>
      'Kun laskeudut, ota Waysim-liittymä ja dataverkkovierailu käyttöön ja käytä sitä mobiilidataan.';

  @override
  String get usageTitle => 'Datan käyttö';

  @override
  String get usageUnlimitedNote =>
      'Rajaton paketti – operaattori näyttää käytön';

  @override
  String get topUpPackage => 'Lataa paketti';

  @override
  String get topUpPlansTitle => 'Lisää dataa';

  @override
  String get topUpPlansSubtitle => 'Valitse tähän eSIMiin lisättävä paketti';

  @override
  String get topUpPlansEmpty => 'Tälle eSIMille ei ole lisäpaketteja.';

  @override
  String get topUpAddedTitle => 'Paketti lisätty';

  @override
  String get topUpAddedBody => 'Uusi data ja päivät ovat nyt eSIMissäsi.';

  @override
  String get loginTitle => 'Kirjaudu tai rekisteröidy';

  @override
  String get loginBody =>
      'Lähetämme 6-numeroisen koodin sähköpostiisi. Salasanaa ei tarvita.';

  @override
  String get emailLabel => 'Sähköposti';

  @override
  String get emailHint => 'nimi@example.com';

  @override
  String get demoAccounts => 'Testitilit';

  @override
  String get demoNewAccount => 'Uusi tili';

  @override
  String get demoExistingAccount => 'Tili, jolla on historiaa';

  @override
  String demoCodeHint(String code) {
    return 'Testikoodi: $code (sähköpostia ei lähetetä)';
  }

  @override
  String get inviteLabel => 'Kutsukoodi (valinnainen)';

  @override
  String get termsConsent =>
      'Olen vähintään 18-vuotias ja hyväksyn asiakirjan Käyttöehdot. Tietojen käsittelystä kerrotaan asiakirjassa Tietosuojakäytäntö.';

  @override
  String get termsConsentStart =>
      'Olen vähintään 18-vuotias ja hyväksyn asiakirjan ';

  @override
  String get termsOfUseLink => 'Käyttöehdot';

  @override
  String get termsConsentMiddle =>
      '. Tietojen käsittelystä kerrotaan asiakirjassa ';

  @override
  String get privacyPolicyLink => 'Tietosuojakäytäntö';

  @override
  String get termsConsentEnd => '.';

  @override
  String get loginErrorEmail => 'Anna kelvollinen sähköpostiosoite';

  @override
  String get loginErrorTerms => 'Hyväksy ehdot jatkaaksesi';

  @override
  String get codeTitle => 'Anna koodi';

  @override
  String get codeInstructions => 'Jatka antamalla 6-numeroinen koodi.';

  @override
  String get codeLabel => 'Sähköpostissa oleva koodi';

  @override
  String resendIn(String time) {
    return 'Lähetä uudelleen: $time';
  }

  @override
  String get resendNow => 'Lähetä uudelleen';

  @override
  String get changeEmail => 'Vaihda sähköposti';

  @override
  String get checkSpam => 'Eikö viestiä näy? Tarkista roskapostikansio.';

  @override
  String get codeErrorWrong => 'Väärä koodi. Yritä uudelleen.';

  @override
  String get codeErrorExpired => 'Koodi on vanhentunut. Pyydä uusi.';

  @override
  String get codeErrorTooMany =>
      'Liian monta yritystä. Yritä myöhemmin uudelleen.';

  @override
  String get nameTitle => 'Miksi kutsumme sinua?';

  @override
  String get nameBody => 'Valinnainen – käytämme sitä tervehdyksessä.';

  @override
  String get nameHint => 'Nimesi';

  @override
  String get actionSkip => 'Ohita';

  @override
  String profileId(String id) {
    return 'ID $id';
  }

  @override
  String get actionTopUp => 'Lataa saldoa';

  @override
  String get orders => 'Tilaukset';

  @override
  String get inviteFriends => 'Kutsu ystäviä';

  @override
  String get myDevices => 'Omat laitteet';

  @override
  String get deleteAccount => 'Poista tili';

  @override
  String get signOut => 'Kirjaudu ulos';

  @override
  String get signOutConfirmTitle => 'Kirjaudutaanko ulos?';

  @override
  String get signOutConfirmBody =>
      'Haluatko varmasti kirjautua ulos tililtäsi?';

  @override
  String get settingsNotifications => 'Ilmoitukset';

  @override
  String get notifEsimTitle => 'Ilmoitukset';

  @override
  String get notifEsimBody => 'eSIMin tila, saldo ja datan käyttö';

  @override
  String get notifNewsTitle => 'Uutiset ja tarjoukset';

  @override
  String get notifNewsBody => 'Alennukset ja uudet maat';

  @override
  String aboutVersion(String version, String build) {
    return 'Versio $version ($build)';
  }

  @override
  String get aboutTagline => 'Mobiili-internet matkoille';

  @override
  String get aboutApp => 'Tietoja sovelluksesta';

  @override
  String get devicesTitle => 'Omat laitteet';

  @override
  String get devicesNote => 'Hallitse tilillesi kirjautuneita laitteita.';

  @override
  String get deviceRemove => 'Poista laite';

  @override
  String get deviceRemoveTitle => 'Poistetaanko tämä laite?';

  @override
  String deviceRemoveBody(String device) {
    return 'Kirjaudutaanko ulos Waysimista laitteella $device? Voit kirjautua sillä uudelleen.';
  }

  @override
  String get deviceRemoved => 'Laite poistettu.';

  @override
  String get deviceThis => 'Tämä laite';

  @override
  String deviceLastSeen(String ago) {
    return 'Viimeksi aktiivinen $ago';
  }

  @override
  String get deleteTitle => 'Poista tili';

  @override
  String get deleteWarnTitle => 'Tätä ei voi kumota';

  @override
  String deleteBullet1(String balance) {
    return 'Saldosi ($balance) ja bonuksesi menetetään.';
  }

  @override
  String get deleteBullet2 =>
      'Asentamattomat paketit perutaan ilman hyvitystä.';

  @override
  String get deleteBullet3 =>
      'Jo asennetut eSIMit toimivat paketin loppuun asti.';

  @override
  String get deleteBullet4 =>
      'Henkilötiedot anonymisoidaan 30 päivän kuluessa. Maksutiedot säilytetään niin kauan kuin laki vaatii.';

  @override
  String get deleteRefundNote =>
      'Haluatko hyvityksen käyttämättömästä latauksesta? Ota yhteyttä tukeen ennen poistamista.';

  @override
  String get deleteSupportLink => 'Ota yhteyttä tukeen';

  @override
  String deleteCodeBody(String email) {
    return 'Vahvista antamalla 6-numeroinen koodi, jonka lähetimme osoitteeseen $email.';
  }

  @override
  String get deleteConfirm => 'Poista tilini';

  @override
  String get deleteDone => 'Tili poistettu';

  @override
  String get topUpTitle => 'Lataa saldoa';

  @override
  String get topUpCurrentBalance => 'Nykyinen saldo';

  @override
  String get topUpChooseAmount => 'Valitse summa';

  @override
  String topUpAmountInvalid(String min, String max) {
    return 'Anna summa väliltä $min–$max';
  }

  @override
  String get topUpMethod => 'Maksutapa';

  @override
  String get topUpNote =>
      'Saldoa voi käyttää vain eSIM-paketteihin, eikä sitä voi nostaa. Käyttämätön lataus voidaan hyvittää palautuskäytännön mukaisesti. Maksupalvelu voi periä maksun.';

  @override
  String topUpButton(String amount) {
    return 'Lataa $amount';
  }

  @override
  String get contactsTitle => 'Ota yhteyttä';

  @override
  String get topUpDoneTitle => 'Saldo ladattu';

  @override
  String topUpDoneBody(String amount) {
    return 'Saldoosi lisättiin $amount.';
  }

  @override
  String get actionDone => 'Valmis';

  @override
  String get topUpExpiredTitle => 'Maksu vanhentui';

  @override
  String get topUpExpiredBody =>
      'Maksua ei viimeistelty. Aloita maksaminen alusta.';

  @override
  String get actionTryAgain => 'Yritä uudelleen';

  @override
  String get ordersTitle => 'Tilaukset';

  @override
  String get ordersTabPurchases => 'Ostokset';

  @override
  String get ordersTabTopUps => 'Lataukset';

  @override
  String get ordersTabActivity => 'Tapahtumat';

  @override
  String get ordersEmptyPurchases => 'Ei vielä ostoksia';

  @override
  String get ordersEmptyTopUps => 'Ei vielä latauksia';

  @override
  String get ordersEmptyActivity => 'Ei vielä saldotapahtumia';

  @override
  String get paymentDetailTitle => 'Maksun tiedot';

  @override
  String get paymentDetailTransaction => 'Tapahtuman tiedot';

  @override
  String get orderDetailTitle => 'Tilauksen tiedot';

  @override
  String get activityDetailTitle => 'Tapahtuman tiedot';

  @override
  String get detailOrderNumber => 'Tilausnumero';

  @override
  String get detailStatus => 'Tila';

  @override
  String get detailPackage => 'Paketti';

  @override
  String get detailFailureReason => 'Epäonnistumisen syy';

  @override
  String get detailCompletedAt => 'Valmistui';

  @override
  String get detailEsimId => 'eSIM-tunnus';

  @override
  String get detailOrderId => 'Tilaustunnus';

  @override
  String get detailViewEsim => 'Näytä eSIM';

  @override
  String get detailType => 'Tyyppi';

  @override
  String get detailNote => 'Huomautus';

  @override
  String get detailBalanceAfter => 'Saldo jälkeen';

  @override
  String get detailReference => 'Liittyvä tietue';

  @override
  String get detailEntryId => 'Tapahtumatunnus';

  @override
  String get detailViewReference => 'Näytä liittyvät tiedot';

  @override
  String get paymentDetailTopUpAmount => 'Latauksen summa';

  @override
  String get paymentDetailNumber => 'Maksun numero';

  @override
  String get paymentDetailDate => 'Luotu';

  @override
  String get paymentDetailCredited => 'Lisätty saldoon';

  @override
  String get paymentDetailCreditedAt => 'Hyvitetty saldoon';

  @override
  String get paymentDetailId => 'Maksutunnus';

  @override
  String get paymentDetailReview =>
      'Maksu on tarkistettava käsin ennen saldon päivittämistä.';

  @override
  String orderNumberDate(String number, String date) {
    return 'Tilaus $number · $date';
  }

  @override
  String get orderCompleted => 'Valmis';

  @override
  String orderPurchaseTitle(String place, String plan) {
    return '$place · $plan';
  }

  @override
  String orderAddOnTitle(String place, String plan) {
    return 'Paketin lisälataus · $place +$plan';
  }

  @override
  String get referralTitle => 'Kutsu ystäviä';

  @override
  String referralHeroTitle(String reward) {
    return '$reward jokaisesta ystävästä';
  }

  @override
  String referralHeroBody(String reward) {
    return 'Ystävä rekisteröityy koodillasi – saat $reward saldoosi.';
  }

  @override
  String get referralYourCode => 'Koodisi';

  @override
  String get referralShare => 'Jaa kutsu';

  @override
  String referralShareText(String code) {
    return 'Matka tulossa? Tutustu Waysimin eSIM-paketteihin. Käytä kutsukoodiani rekisteröityessäsi:\n$code';
  }

  @override
  String referralShareLinkText(String link, String code) {
    return 'Matka tulossa? Tutustu Waysimin eSIM-paketteihin. Rekisteröidy kutsulinkistäni:\n$link\n\nKutsukoodi: $code';
  }

  @override
  String get referralStatInvited => 'Kutsuttu';

  @override
  String get referralStatCredited => 'Hyvitetty';

  @override
  String get referralStatPending => 'Tarkistuksessa';

  @override
  String get referralStatRejected => 'Hylätty';

  @override
  String get referralRulesTitle => 'Säännöt';

  @override
  String get referralRule1 =>
      'Bonuksen voi käyttää vain eSIM-paketteihin, eikä sitä voi nostaa.';

  @override
  String get referralRule2 =>
      'Vain uudet Waysim-käyttäjät lasketaan – yksi bonus laitetta kohti.';

  @override
  String get referralRule3 => 'Enintään 10 bonusta kuukaudessa.';

  @override
  String get referralRule4 =>
      'Kutsut tarkistetaan automaattisesti. Itsensä kutsuminen ja valetilit hylätään.';

  @override
  String get referralRule5 =>
      'Bonuksen summa määräytyy ystävän rekisteröityessä.';

  @override
  String get referralFullTerms => 'Täydet ehdot';

  @override
  String get referralYourInvites => 'Kutsusi';

  @override
  String referralInviteCredited(String reward) {
    return '+$reward hyvitetty';
  }

  @override
  String referralInviteSignedUp(String date) {
    return 'Rekisteröityi: $date';
  }

  @override
  String get referralEmpty => 'Ei vielä kutsuja';

  @override
  String get supportSheetTitle => 'Miten voimme auttaa?';

  @override
  String get supportAiTitle => 'Tekoälychat';

  @override
  String get supportAiBody => 'Vastaukset heti, 24/7';

  @override
  String get supportMailTitle => 'Kirjoita meille';

  @override
  String get supportMailBody => 'Ihminen vastaa sähköpostilla';

  @override
  String supportMailSubject(String id) {
    return 'Waysim – yhteydenotto, ID $id';
  }

  @override
  String supportMailTemplate(String id, String app, String system) {
    return 'Kuvaile kysymyksesi tähän.\n\n— Tekniset tiedot —\nID: $id\nSovellus: $app\nJärjestelmä: $system';
  }

  @override
  String supportMailFallback(String email) {
    return 'Sähköpostisovellusta ei löytynyt. Osoitteemme on $email.';
  }

  @override
  String get actionCopyAddress => 'Kopioi osoite';

  @override
  String get chatTitle => 'Waysim-avustaja';

  @override
  String get chatBadge => 'Tekoälyavusteinen';

  @override
  String get chatDisclaimer =>
      'Tekoäly voi erehtyä. Se ei näe maksujasi eikä voi muuttaa saldoasi. Älä lähetä salasanoja tai korttitietoja.';

  @override
  String get chatGreeting =>
      'Hei! Olen Waysimin tekoälyavustaja. Kysy paketin valinnasta, eSIMin asennuksesta tai yhteydestä ulkomailla.';

  @override
  String get chatChipInstall => 'Miten asennan eSIMin?';

  @override
  String get chatChipChoose => 'Minkä paketin valitsen?';

  @override
  String get chatChipNetwork => 'eSIM ei yhdistä';

  @override
  String get chatNotHelped => 'Eikö auttanut?';

  @override
  String get chatContactHuman => 'Ota yhteyttä tukeen';

  @override
  String get chatInputHint => 'Kirjoita viesti';

  @override
  String get chatHistoryNote => 'Keskusteluhistoria säilytetään 30 päivää';

  @override
  String get updateRequiredTitle => 'Päivitä sovellus';

  @override
  String get updateRequiredBody =>
      'Tätä versiota ei enää tueta. Päivitä Waysim, jotta voit ostaa ja käyttää eSIMejä.';

  @override
  String get updateRequiredAction => 'Päivitä';

  @override
  String get integrityWarningTitle =>
      'Tällä laitteella ei voi ansaita kutsubonuksia';

  @override
  String get integrityWarningBody =>
      'Puhelimesi näyttää muokatulta (root, jailbreak tai emulaattori). Kaikki muu toimii normaalisti.';

  @override
  String get noConnectionTitle => 'Olet offline-tilassa';

  @override
  String get noConnectionBody =>
      'Waysim tarvitsee internetin pakettien ja eSIMien lataamiseen. Tarkista Wi-Fi tai mobiilidata ja yritä uudelleen.';

  @override
  String get noConnectionWaiting => 'Odotetaan yhteyttä…';

  @override
  String get noConnectionContinue => 'Jatka offline-tilassa';

  @override
  String get statusSuspended => 'Keskeytetty';

  @override
  String get statusCancelled => 'Peruttu';

  @override
  String get statusRevoked => 'Mitätöity';

  @override
  String get statusFailed => 'Epäonnistui';

  @override
  String get paymentReview => 'Maksu tarkistettavana';

  @override
  String get paymentPending => 'Odottaa';

  @override
  String get supportTeam => 'Tukitiimi';

  @override
  String get supportLiveDisclaimer => 'Viestisi menevät Waysimin tukitiimille.';

  @override
  String get supportLiveGreeting =>
      'Lähetä meille kysymyksesi Waysimista tai eSIMistäsi.';

  @override
  String get inviteCodeInvalid =>
      'Virheellinen kutsukoodi. Tarkista se ja yritä uudelleen.';

  @override
  String get paymentFailed => 'Maksu ei onnistunut';

  @override
  String get paymentFailedBody =>
      'Maksua ei viimeistelty. Ota yhteyttä tukeen, jos sinua veloitettiin.';

  @override
  String get activationOnInstall => 'Alkaa, kun eSIM asennetaan.';

  @override
  String get notifPromptTitle =>
      'Salli ilmoitukset ja saat Waysimista kaiken irti';

  @override
  String get notifPromptBody =>
      'Saat esimerkiksi varoituksen, kun data on vähissä. Lähetämme joskus myös tarjouksia – voit muuttaa asetuksia profiilissasi milloin vain.';

  @override
  String get notifPromptLater => 'Ehkä myöhemmin';

  @override
  String get notifPromptEnable => 'Ota käyttöön';

  @override
  String get compatNoRow => 'Laitteesi ei tue eSIMejä';

  @override
  String get compatNoSheetTitle => 'Tarkista laitteesi';

  @override
  String get compatNoBody => 'Et ehkä voi käyttää Waysimia tällä laitteella.';

  @override
  String get compatNoOtherLead => 'Jos ostat toiselle laitteelle, ';

  @override
  String get compatNoOtherBold =>
      'varmista, että se tukee eSIMejä eikä ole operaattori- tai verkkolukittu.';

  @override
  String get compatYesRow => 'Laitteesi tukee eSIMejä';

  @override
  String get compatYesLead => 'Hienoa! Jos sait laitteen operaattorilta, ';

  @override
  String get compatYesBold =>
      'varmista, ettei se ole operaattori- tai verkkolukittu.';

  @override
  String get compatLockTitle =>
      'Näin tarkistat, onko laitteesi operaattori- tai verkkolukittu';

  @override
  String get compatLockIos =>
      'Avaa Asetukset → Yleiset → Tietoja. Operaattorilukituksen kohdalla pitäisi lukea ”Ei SIM-rajoituksia”. Lukitus voi estää matka-eSIMin toiminnan.';

  @override
  String get compatLockAndroid =>
      'Avaa laitteen asetukset ja etsi SIM-, operaattori- tai verkkolukitus (esim. Asetukset → Yhteydet → SIM-hallinta). Jos lukitusta tai rajoituksia ei näy, kaikki on kunnossa!';

  @override
  String get compatLockTip =>
      'Jos näkyy lukitus tai rajoituksia, sinun on ehkä otettava yhteyttä operaattoriisi.';

  @override
  String get compatNoCheckDevices => 'Katso tuetut laitteet';

  @override
  String get installTroubleTitle => 'Eikö asennus onnistu?';

  @override
  String get installTroubleStep1 =>
      'Käytä vakaata Wi-Fiä ja poista VPN käytöstä.';

  @override
  String get installTroubleStep2 =>
      'Katso ensin Asetukset → Mobiiliverkko. Jos eSIM on jo siellä, älä poista sitä. Jos sitä ei ole eikä virheellisestä koodista ilmoitettu, käynnistä puhelin uudelleen ja yritä vielä kerran.';

  @override
  String get installTroubleStepResetIos =>
      'Vain jos Wi-Fi tai mobiilidata ei itsessään toimi: Asetukset → Yleiset → Siirrä tai nollaa iPhone → Nollaa → Nollaa verkkoasetukset. Tämä poistaa tallennetut Wi-Fi-salasanat. Se ei korjaa virheellistä eSIM-koodia.';

  @override
  String get installTroubleStepResetAndroid =>
      'Vain jos Wi-Fi tai mobiilidata ei itsessään toimi: Asetukset → Järjestelmä → Nollausvalinnat → Nollaa Wi-Fi, mobiilidata ja Bluetooth. Tämä poistaa tallennetut Wi-Fi-salasanat. Se ei korjaa virheellistä eSIM-koodia.';

  @override
  String get installTroubleStep4 =>
      'Jos puhelin ilmoittaa, ettei koodi ole enää voimassa, älä yritä samaa QR- tai manuaalista koodia uudelleen. Pyydä tuelta uusi; älä poista puhelimessa jo olevaa eSIMiä.';

  @override
  String get installTroubleStep5 =>
      'Eikö vieläkään onnistu? Ota yhteyttä tukeen sovelluksesta.';

  @override
  String installStuckTitle(int minutes) {
    return 'Asennus kestänyt jo $minutes min';
  }

  @override
  String get installStuckBody =>
      'Sulje asennus ja katso Asetukset → Mobiiliverkko. Jos puhelin ilmoittaa, ettei koodi ole enää voimassa, pyydä tuelta uusi. Verkkoasetusten nollaus ei uusi koodia.';

  @override
  String get installStuckRestart => 'Käynnistä ajastin uudelleen';

  @override
  String get installCancelledByProvider =>
      'Tämä eSIM on merkitty perutuksi. Verkkoasetusten nollaus ei palauta sen koodia. Pyydä apua tuelta.';

  @override
  String get installNetworkResetGuide => 'Verkon nollausohjeet';

  @override
  String get installNetworkResetWarning =>
      'Verkkoasetusten nollaus ei poista tallennettuja eSIMejä. Se poistaa tallennetut Wi-Fi-salasanat ja nollaa mobiili-, VPN- ja APN-asetukset, joten yhteys voi katketa hetkeksi. Älä valitse Poista kaikki eSIMit.';

  @override
  String get installNetworkResetSettingsHint =>
      'iPhonessa tämä avaa Waysimin asetukset. Napauta vasemmasta yläkulmasta Asetukset ja sitten Yleiset → Siirrä tai nollaa iPhone → Nollaa → Nollaa verkkoasetukset.';

  @override
  String get installResetStep1 => 'Avaa iPhonen Asetukset';

  @override
  String get installResetStep2 => 'Yleiset';

  @override
  String get installResetStep3 => 'Siirrä tai nollaa iPhone';

  @override
  String get installResetStep4 => 'Nollaa';

  @override
  String get installResetStep5 => 'Nollaa verkkoasetukset';

  @override
  String get installReminderTitle => 'Waysim eSIM';

  @override
  String get installReminderBody =>
      'Onko eSIM asennettu? Jos se jumittui, avaa sovellus ja katso ohjeet.';

  @override
  String get installOpenSettings => 'Avaa asetukset';

  @override
  String get installOpenSettingsHint => 'Avaa puhelimen asetukset.';

  @override
  String get cardWaitingTitle => 'Vahvistetaan maksua';

  @override
  String get cardWaitingBody =>
      'Tämä kestää yleensä muutaman sekunnin. Näyttö päivittyy itsestään.';

  @override
  String get cardProcessingTitle => 'Maksua käsitellään';

  @override
  String get cardProcessingBody =>
      'Tämä kestää tavallista pidempään. Voit sulkea näytön – lähetämme ilmoituksen, kun maksu on mennyt läpi.';

  @override
  String get cardFailedBody =>
      'Maksu ei mennyt läpi. Yritä uudelleen tai käytä toista korttia.';

  @override
  String get cardOnBalanceBody =>
      'Tilausta ei voitu tehdä, joten maksusi lisättiin saldoosi. Valitse paketti uudelleen ja maksa saldolla.';

  @override
  String get paymentRefunded => 'Hyvitetty';

  @override
  String get paymentCardRefund => 'Hyvitys kortille';

  @override
  String get paymentOrderTitle => 'eSIM-ostos';

  @override
  String get orderTopUpTitle => 'Saldon lataus';

  @override
  String get onboardingLandedTitle => 'Sinä laskeuduit.\nNetti ei.';

  @override
  String get onboardingLandedBody =>
      'Kartta ei lataudu, taksia ei voi tilata ja lentokentän Wi-Fi pyytää taas rekisteröitymään.';

  @override
  String get onboardingLandedAction => 'Tuttua. Mitä nyt?';

  @override
  String get onboardingWhereTitle => 'Minne matka?';

  @override
  String get onboardingWhereBody =>
      'Yli 200 maata ja aluetta. Valitse kohde ja paketti parilla napautuksella.';

  @override
  String get onboardingEsimTitle => 'Ei muovia.\nEi klemmaria.';

  @override
  String get onboardingEsimBody =>
      'eSIM asennetaan suoraan sovelluksesta parissa minuutissa. Helpointa kotona Wi-Fissä.';

  @override
  String get onboardingOnlineTitle => 'Laskeuduit –\nja olet jo verkossa';

  @override
  String get onboardingOnlineBody =>
      'Ota Waysim-eSIM käyttöön, niin kartat, viestit ja taksit toimivat heti.';

  @override
  String get onboardingNext => 'Seuraava';

  @override
  String get onboardingStart => 'Aloitetaan';

  @override
  String topUpStorePrice(String price) {
    return 'Maksat $price';
  }

  @override
  String get topUpUnavailable =>
      'Lataaminen ei ole juuri nyt mahdollista. Yritä myöhemmin uudelleen.';

  @override
  String get achievements => 'Saavutukset';

  @override
  String get friends => 'Kaverit';

  @override
  String get myTickets => 'Omat liput';

  @override
  String levelLabel(int level) {
    return 'Taso $level';
  }

  @override
  String coinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolikkoa',
      one: '$count kolikko',
    );
    return '$_temp0';
  }

  @override
  String seasonEnds(String date, String days) {
    return 'Vuotesi päättyy $date. Aikaa jäljellä: $days. Sitten tasot alkavat alusta.';
  }

  @override
  String levelToNext(int level, int count) {
    return 'Tasoon $level puuttuvat eSIMit: $count';
  }

  @override
  String get levelTop => 'Olet kulkenut koko reitin';

  @override
  String levelNeed(int count) {
    return 'Asennettavia eSIMejä: $count';
  }

  @override
  String get levelsTitle => 'Tasot';

  @override
  String get ticketsEmpty =>
      'Lippu ilmestyy, kun asennat eSIMin. Lippuja ei koskaan nollata.';

  @override
  String get allTickets => 'Kaikki liput';

  @override
  String get statTrips => 'Matkat';

  @override
  String get statData => 'Data';

  @override
  String get statDays => 'Päiviä verkossa';

  @override
  String get rulesTitle => 'Mikä lasketaan';

  @override
  String ruleLevel(String price) {
    return 'Tasoon lasketaan rahalla ostetut ja asennetut eSIMit alkaen $price.';
  }

  @override
  String ruleGift(String price, String coins) {
    return 'Kun kaveri asentaa lahjasi, jonka hinta on vähintään $price: $coins.';
  }

  @override
  String ruleInvite(String price, String inviter, String invitee, int count) {
    return 'Kutsuttu kaveri ensimmäisen eSIMin (vähintään $price) jälkeen: sinulle $inviter, hänelle $invitee. Palkittuja kutsuja vuodessa: $count.';
  }

  @override
  String ruleCountry(String price, String coins) {
    return 'Viimeisen tason jälkeen vähintään $price eSIM uuteen maahan tuo $coins. Kukin maa kerran vuodessa.';
  }

  @override
  String ruleCoins(String price) {
    return '1 kolikko = $price. Kolikot käyvät vain eSIMeihin: niitä ei voi nostaa eikä lähettää.';
  }

  @override
  String get ruleOrder =>
      'Kolikoilla maksettu tilaus ei kerrytä tasoa eikä tuo uusia kolikoita.';

  @override
  String get ruleRefund =>
      'Hyvityksessä käytetyt kolikot palautuvat ja kyseisen eSIMin palkinnot perutaan.';

  @override
  String get ruleReset =>
      'Tasot alkavat alusta kerran vuodessa. Kolikot ja liput säilyvät.';

  @override
  String get coinHistory => 'Historia';

  @override
  String get coinHistoryEmpty => 'Ei vielä kolikoita';

  @override
  String get coinSpend => 'Käytä eSIMiin';

  @override
  String get coinKindLevel => 'Uusi taso';

  @override
  String get coinKindGift => 'Lahja asennettu';

  @override
  String get coinKindReferral => 'Kutsu';

  @override
  String get coinKindCountry => 'Uusi maa';

  @override
  String get coinKindSpend => 'Maksettu kolikoilla';

  @override
  String get coinKindReturn => 'Kolikot palautettu';

  @override
  String get coinKindClawback => 'Palkinto peruttu';

  @override
  String get coinKindAdjustment => 'Oikaisu';

  @override
  String get yourFriendId => 'Tunnuksesi kavereille';

  @override
  String get addFriend => 'Lisää kaveri';

  @override
  String get friendIdHint =>
      'Syötä kaverisi tunnus. Se näkyy hänen profiilinsa yläosassa.';

  @override
  String get friendIdField => 'Kaverin tunnus';

  @override
  String get actionFind => 'Etsi';

  @override
  String get friendNotFound => 'Tunnusta ei ole. Tarkista ja yritä uudelleen.';

  @override
  String get sendRequest => 'Lähetä pyyntö';

  @override
  String get requestSent => 'Pyyntö lähetetty';

  @override
  String get friendRequestIncoming => 'haluaa lisätä sinut kaveriksi';

  @override
  String get alreadyFriends => 'Olette jo kavereita';

  @override
  String get thisIsYou => 'Tämä on oma tunnuksesi';

  @override
  String get actionAccept => 'Hyväksy';

  @override
  String get actionDecline => 'Hylkää';

  @override
  String get actionCancelRequest => 'Peruuta pyyntö';

  @override
  String get friendsEmptyTitle => 'Matkustakaa yhdessä';

  @override
  String get friendsEmptyBody =>
      'Lisää kavereita tunnuksella, katso heidän tasonsa ja anna heille eSIMejä lahjaksi.';

  @override
  String get friendRemove => 'Poista kavereista';

  @override
  String get friendBlock => 'Estä';

  @override
  String get friendUnblock => 'Poista esto';

  @override
  String friendRemoveBody(String name) {
    return '$name poistuu kavereistasi.';
  }

  @override
  String friendBlockBody(String name) {
    return '$name ei voi lähettää sinulle pyyntöjä eikä lahjoja.';
  }

  @override
  String get blockedTitle => 'Estetyt';

  @override
  String get blockedEmpty => 'Et ole estänyt ketään';

  @override
  String get giveEsim => 'Anna eSIM';

  @override
  String get myGifts => 'Omat lahjat';

  @override
  String get giftsSent => 'Lähetetyt';

  @override
  String get giftsReceived => 'Saadut';

  @override
  String get giftsEmpty => 'Ei vielä lahjoja';

  @override
  String giftTo(String name) {
    return 'saaja: $name';
  }

  @override
  String giftFrom(String name) {
    return 'Lahja: $name';
  }

  @override
  String get giftStatusPending => 'Odottaa';

  @override
  String giftSentYou(String name) {
    return '$name lähetti sinulle lahjan';
  }

  @override
  String get giftOpen => 'Avaa lahja';

  @override
  String get giftDaysStart => 'Päivät alkavat, kun muodostat yhteyden perillä.';

  @override
  String giftCoinsWhenInstalled(String coins, String name) {
    return '$coins, kun $name asentaa lahjan';
  }

  @override
  String get giftOnTheWay => 'Lahja on matkalla';

  @override
  String giftNotified(String name) {
    return '$name sai juuri ilmoituksen.';
  }

  @override
  String giftSentTo(String name) {
    return 'Lahja lähetetty: $name';
  }

  @override
  String get someFriend => 'kaveri';

  @override
  String get checkoutForFriend => 'Tämä eSIM on kaverille';

  @override
  String get checkoutOneMore => 'Vielä yksi kaverille';

  @override
  String get checkoutChooseFriend => 'Valitse kaveri';

  @override
  String get checkoutNoFriends =>
      'Lisää ensin kaveri, niin voit lähettää lahjan.';

  @override
  String giftPaper(int number) {
    return 'Lahjapaperi $number';
  }

  @override
  String get giftMessage => 'Lisää viesti';

  @override
  String checkoutUseCoins(int count) {
    return 'Käytä kolikoita: $count';
  }

  @override
  String checkoutCoinsCover(String value, String price) {
    return 'Kattaa $value / $price';
  }

  @override
  String get checkoutYourEsim => 'Oma eSIM';

  @override
  String checkoutGiftLine(String name) {
    return 'Lahja: $name';
  }

  @override
  String get checkoutToPay => 'Maksettavaa';

  @override
  String checkoutPayCoins(int count) {
    return 'Maksa kolikoilla: $count';
  }

  @override
  String checkoutNoEsim(String name) {
    return 'Kaverin $name puhelin ei ehkä tue eSIMiä.';
  }

  @override
  String get checkoutLevelStep => '+1 tasoosi asennuksen jälkeen';

  @override
  String get checkoutTooCheap =>
      'Tämä eSIM on liian halpa kerryttämään tasoja ja kolikoita';

  @override
  String get errorNotFriends => 'Voit lähettää lahjoja vain kavereille.';

  @override
  String get errorFriendBlocked => 'Tämä henkilö on estetty.';

  @override
  String get errorFriendLimit => 'Kaveriraja on täynnä.';

  @override
  String get errorGiftUnavailable => 'Tämä lahja ei ole saatavilla.';

  @override
  String get errorInsufficientCoins => 'Way Coin -kolikoita ei ole tarpeeksi.';

  @override
  String eventLevelUpBody(String name) {
    return 'Olet nyt: $name.';
  }

  @override
  String eventTicket(String name) {
    return 'Uusi lippu: $name';
  }

  @override
  String eventGiftInstalled(String name) {
    return '$name asensi lahjasi';
  }

  @override
  String eventCoinBalance(String coins) {
    return 'Sinulla on nyt $coins.';
  }

  @override
  String get eventSeasonTitle => 'Uusi vuosi, uusi reitti';

  @override
  String eventSeasonBody(int level) {
    return 'Päätit tasolle $level. Tasot ja palkinnot alkavat alusta.';
  }

  @override
  String get eventSeasonKeep => 'Kolikot ja liput säilyvät.';

  @override
  String referralCoinsHero(String coins) {
    return 'Kaverista $coins';
  }

  @override
  String referralCoinsBody(String coins, String price) {
    return 'Kaverisi saa $coins. Saatte molemmat kolikot, kun hänen ensimmäinen vähintään $price eSIMinsä on asennettu.';
  }

  @override
  String referralCoinsLimit(int count) {
    return 'Palkittuja kutsuja vuodessa: $count';
  }

  @override
  String get scanQr => 'Skannaa QR-koodi';

  @override
  String get scanQrNoCamera =>
      'Ei kameran käyttöoikeutta. Salli se puhelimen asetuksissa tai kirjoita tunnus.';

  @override
  String get friendQrHint =>
      'Ystäväsi voi lisätä sinut skannaamalla tämän koodin';

  @override
  String get photoTitle => 'Profiilikuva';

  @override
  String get photoVisible => 'Ystäväsi näkevät sen.';

  @override
  String get photoChoose => 'Valitse kuva';

  @override
  String get photoRemove => 'Poista kuva';

  @override
  String get photoFailed => 'Kuvaa ei voitu avata. Kokeile toista.';
}
