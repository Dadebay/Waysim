import 'dart:ui';

enum AppLanguage {
  en('English', 'gb', Locale('en')),
  es('Español', 'es', Locale('es')),
  ru('Русский', 'ru', Locale('ru')),
  da('Dansk', 'dk', Locale('da')),
  de('Deutsch', 'de', Locale('de')),
  fi('Suomi', 'fi', Locale('fi')),
  fr('Français', 'fr', Locale('fr')),
  it('Italiano', 'it', Locale('it')),
  ja('日本語', 'jp', Locale('ja')),
  ko('한국어', 'kr', Locale('ko')),
  nb('Norsk', 'no', Locale('nb')),
  nl('Nederlands', 'nl', Locale('nl')),
  pl('Polski', 'pl', Locale('pl')),
  pt('Português', 'br', Locale('pt')),
  sv('Svenska', 'se', Locale('sv')),
  tr('Türkçe', 'tr', Locale('tr')),
  uk('Українська', 'ua', Locale('uk')),
  zh('简体中文', 'cn', Locale('zh')),
  zhHant(
    '繁體中文',
    'hk',
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  );

  const AppLanguage(this.nativeName, this.flagCode, this.locale);

  final String nativeName;
  final String flagCode;
  final Locale locale;

  /// The closest app language; English when there is none.
  static AppLanguage fromLocale(Locale locale) {
    final code = locale.languageCode;
    if (code == 'zh') {
      final traditional = locale.scriptCode == null
          ? const {'TW', 'HK', 'MO'}.contains(locale.countryCode)
          : locale.scriptCode == 'Hant';
      return traditional ? zhHant : zh;
    }
    if (code == 'no' || code == 'nn') return nb;
    return values.firstWhere(
      (language) => language.locale.languageCode == code,
      orElse: () => en,
    );
  }
}
