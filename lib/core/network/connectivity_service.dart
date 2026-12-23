import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

/// Reports whether the internet is actually reachable, not just the network.
class ConnectivityService {
  ConnectivityService(this._connectivity);

  static const _retryInterval = Duration(seconds: 3);
  static const _lookupTimeout = Duration(seconds: 5);

  final Connectivity _connectivity;
  final _controller = StreamController<bool>.broadcast();

  StreamSubscription<List<ConnectivityResult>>? _subscription;
  Timer? _retryTimer;

  Stream<bool> get onStatusChanged => _controller.stream.distinct();

  void start() {
    _subscription = _connectivity.onConnectivityChanged.listen(
      (_) => unawaited(refresh()),
    );
    unawaited(refresh());
  }

  Future<void> refresh() async {
    final isOnline = await _isReachable();
    if (_controller.isClosed) return;
    _controller.add(isOnline);

    // Poll while offline because some devices miss the change event.
    _retryTimer?.cancel();
    if (!isOnline) {
      _retryTimer = Timer(_retryInterval, () => unawaited(refresh()));
    }
  }

  Future<void> dispose() async {
    _retryTimer?.cancel();
    await _subscription?.cancel();
    await _controller.close();
  }

  Future<bool> _isReachable() async {
    final results = await _connectivity.checkConnectivity();
    if (results.every((result) => result == ConnectivityResult.none)) {
      return false;
    }

    try {
      final addresses = await InternetAddress.lookup(
        'google.com',
      ).timeout(_lookupTimeout);
      return addresses.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }
}
