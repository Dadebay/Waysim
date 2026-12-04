import 'dart:convert';
import 'dart:io' show Platform;

import 'package:dio/dio.dart';
import 'package:in_app_update/in_app_update.dart';

import '../utils/app_logger.dart';
import '../utils/app_version.dart';

/// What the store currently offers. [version] is null on Android, where Google
/// Play only says "an update exists", never its version name.
class StoreRelease {
  const StoreRelease({this.version, this.url});

  final String? version;
  final String? url;
}

abstract interface class StoreVersionService {
  /// The newer release in the store, or null when up to date or unknown.
  Future<StoreRelease?> newerThan(String currentVersion);
}

class NoopStoreVersionService implements StoreVersionService {
  @override
  Future<StoreRelease?> newerThan(String currentVersion) async => null;
}

/// iOS asks the public iTunes lookup; Android asks Google Play. Any failure
/// (offline, sideloaded build, not in the store yet) is "nothing to show".
class StoreVersionServiceImpl implements StoreVersionService {
  StoreVersionServiceImpl({
    required this.bundleId,
    Dio? dio,
    this.country,
    bool? isIOS,
    bool? isAndroid,
  }) : _dio = dio ?? Dio(),
       _isIOS = isIOS ?? Platform.isIOS,
       _isAndroid = isAndroid ?? Platform.isAndroid;

  final String bundleId;
  final String? country;
  final Dio _dio;
  final bool _isIOS;
  final bool _isAndroid;

  @override
  Future<StoreRelease?> newerThan(String currentVersion) async {
    try {
      if (_isIOS) return await _ios(currentVersion);
      if (_isAndroid) return await _android(currentVersion);
    } on Object catch (e) {
      AppLogger.group(
        'STORE check failed',
        level: Level.error,
        lines: [
          AnsiColor.paint('$e', AnsiColor.red),
          'Offline, VPN blocking the store, or not published yet.',
        ],
      );
    }
    return null;
  }

  Future<StoreRelease?> _ios(String currentVersion) async {
    final response = await _dio.get<Object?>(
      'https://itunes.apple.com/lookup',
      queryParameters: {
        'bundleId': bundleId,
        if (country != null && country!.isNotEmpty) 'country': country,
      },
      options: Options(
        responseType: ResponseType.plain,
        sendTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(seconds: 8),
      ),
    );
    final release = parseItunes(response.data, currentVersion);
    final seen = _storeVersion(response.data);
    _logResult(
      'App Store',
      currentVersion,
      seen,
      release,
      source: 'itunes.apple.com/lookup?bundleId=$bundleId',
    );
    return release;
  }

  static void _logResult(
    String store,
    String installed,
    String? seen,
    StoreRelease? release, {
    required String source,
  }) {
    final newer = release != null;
    AppLogger.group(
      'STORE $store: ${newer ? 'UPDATE AVAILABLE' : 'up to date'}',
      level: newer ? Level.warning : Level.info,
      lines: [
        'source    $source',
        'installed ${AnsiColor.paint(installed, AnsiColor.cyan)}',
        'store     ${AnsiColor.paint(seen ?? 'unknown', AnsiColor.magenta)}',
        if (release?.url != null) 'link      ${release!.url}',
        newer
            ? AnsiColor.paint('-> update sheet will show', AnsiColor.green)
            : AnsiColor.paint('-> nothing to show', AnsiColor.grey),
      ],
    );
  }

  static String? _storeVersion(Object? body) {
    try {
      final decoded = body is String ? jsonDecode(body) : body;
      final results = decoded is Map ? decoded['results'] : null;
      final first = results is List && results.isNotEmpty
          ? results.first
          : null;
      final v = first is Map ? first['version'] : null;
      return v is String ? v : null;
    } on Object {
      return null;
    }
  }

  Future<StoreRelease?> _android(String currentVersion) async {
    try {
      final page = await _dio.get<String>(
        'https://play.google.com/store/apps/details',
        queryParameters: {'id': bundleId, 'hl': 'en', 'gl': 'US'},
        options: Options(
          responseType: ResponseType.plain,
          headers: {'User-Agent': 'Mozilla/5.0 (Linux; Android 13)'},
          sendTimeout: const Duration(seconds: 8),
          receiveTimeout: const Duration(seconds: 8),
        ),
      );
      final version = parsePlayPage(page.data);
      if (version != null) {
        final release = AppVersion.isOlder(currentVersion, version)
            ? StoreRelease(version: version)
            : null;
        _logResult(
          'Google Play',
          currentVersion,
          version,
          release,
          source: 'play.google.com/store/apps/details?id=$bundleId',
        );
        return release;
      }
      AppLogger.w('Play page had no version, asking Play Core instead');
    } on Object catch (e) {
      AppLogger.w('Play page lookup failed, asking Play Core: $e');
    }
    final info = await InAppUpdate.checkForUpdate();
    if (info.updateAvailability != UpdateAvailability.updateAvailable) {
      return null;
    }
    return const StoreRelease();
  }

  /// Finds the version in the Play listing page, e.g. `[[["1.0.5"]]`.
  static String? parsePlayPage(String? html) {
    if (html == null) return null;
    return RegExp(
      r'\[\[\["(\d+(?:\.\d+){1,3})"\]\]',
    ).firstMatch(html)?.group(1);
  }

  /// Parses the iTunes lookup body (a JSON map, or its text).
  static StoreRelease? parseItunes(Object? body, String currentVersion) {
    Object? decoded = body;
    if (body is String) {
      try {
        decoded = jsonDecode(body);
      } on FormatException {
        return null;
      }
    }
    final map = decoded is Map ? decoded : null;
    final results = map?['results'];
    if (results is! List || results.isEmpty) return null;
    final app = results.first;
    if (app is! Map) return null;
    final version = app['version'];
    if (version is! String || version.isEmpty) return null;
    if (!AppVersion.isOlder(currentVersion, version)) return null;
    final url = app['trackViewUrl'];
    return StoreRelease(version: version, url: url is String ? url : null);
  }
}
