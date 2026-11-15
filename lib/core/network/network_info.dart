import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

import '../constants/app_environment.dart';

abstract interface class NetworkInfo {
  Future<bool> get isConnected;
  Stream<bool> get onConnectivityChanged;
}

/// Whether the API host can really be reached.
typedef ReachabilityProbe = Future<bool> Function();

class NetworkInfoImpl implements NetworkInfo {
  NetworkInfoImpl(this._connectivity, {ReachabilityProbe? probe})
    : _probe = probe ?? _canReachApi;

  final Connectivity _connectivity;
  final ReachabilityProbe _probe;

  /// The OS reports a link, not internet: a VPN left on with the network off
  /// (or Wi-Fi without a route out) still counts as "connected". So when a
  /// link exists, confirm it by opening a connection to the API host.
  @override
  Future<bool> get isConnected async =>
      _reachable(await _connectivity.checkConnectivity());

  @override
  Stream<bool> get onConnectivityChanged =>
      _connectivity.onConnectivityChanged.asyncMap(_reachable);

  Future<bool> _reachable(List<ConnectivityResult> results) async {
    if (!results.any((r) => r != ConnectivityResult.none)) return false;
    try {
      return await _probe();
    } on Object {
      return false;
    }
  }

  static Future<bool> _canReachApi() async {
    final uri = Uri.parse(AppEnvironment.apiBaseUrl);
    final port = uri.hasPort ? uri.port : (uri.scheme == 'http' ? 80 : 443);
    try {
      final socket = await Socket.connect(
        uri.host,
        port,
        timeout: const Duration(seconds: 5),
      );
      socket.destroy();
      return true;
    } on Object {
      return false;
    }
  }
}
