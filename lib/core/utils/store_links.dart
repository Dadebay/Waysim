import 'dart:io' show Platform;

import '../constants/app_constants.dart';
import 'safe_url.dart';

/// Where "Update" should send the user: [preferred] (the store's own link,
/// when known), else this platform's store page, else [fallback], else the
/// website's download page.
Uri storeUri({
  String? preferred,
  String? fallback,
  bool? isIOS,
  bool? isAndroid,
}) {
  final ios = isIOS ?? Platform.isIOS;
  final android = isAndroid ?? Platform.isAndroid;
  final platform = ios
      ? AppConstants.appStoreUrl
      : android
      ? AppConstants.playStoreUrl
      : null;
  return safeHttpsUri(preferred) ??
      safeHttpsUri(platform) ??
      safeHttpsUri(fallback) ??
      Uri.https(AppConstants.webHost, '/app');
}
