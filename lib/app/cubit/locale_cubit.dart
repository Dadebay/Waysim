import 'package:flutter/widgets.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import '../../core/localization/app_language.dart';
import '../../core/storage/local_storage.dart';
import '../../core/storage/storage_keys.dart';

/// Follows the phone's language until the user picks one in Settings.
class LocaleCubit extends HydratedCubit<Locale> {
  LocaleCubit(this._storage, {Locale? deviceLocale})
    : super(
        AppLanguage.fromLocale(
          deviceLocale ?? WidgetsBinding.instance.platformDispatcher.locale,
        ).locale,
      ) {
    _saveContentLanguage(state);
  }

  final LocalStorage _storage;
  bool _chosen = false;

  void setLocale(Locale locale) {
    _chosen = true;
    final next = AppLanguage.fromLocale(locale).locale;
    if (next == state) {
      // Nothing to emit, but the choice itself has to be remembered.
      HydratedBloc.storage.write(storageToken, toJson(state));
    } else {
      emit(next);
    }
  }

  @override
  void onChange(Change<Locale> change) {
    super.onChange(change);
    _saveContentLanguage(change.nextState);
  }

  void _saveContentLanguage(Locale locale) =>
      _storage.setString(StorageKeys.contentLanguage, locale.languageCode);

  @override
  Locale? fromJson(Map<String, dynamic> json) {
    final code = json['languageCode'] as String?;
    // Older versions stored English for everyone who never opened Settings.
    if (code == null || (json['chosen'] != true && code == 'en')) return null;
    _chosen = true;
    return AppLanguage.fromLocale(
      Locale.fromSubtags(
        languageCode: code,
        scriptCode: json['scriptCode'] as String?,
      ),
    ).locale;
  }

  @override
  Map<String, dynamic>? toJson(Locale state) => _chosen
      ? {
          'languageCode': state.languageCode,
          'scriptCode': state.scriptCode,
          'chosen': true,
        }
      : null;
}
