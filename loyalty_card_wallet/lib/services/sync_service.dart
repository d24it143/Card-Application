import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

class SyncService {
  static final _connectivity = Connectivity();
  static late StreamSubscription<List<ConnectivityResult>> _subscription;

  static void init() {
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      if (results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.wifi)) {
        _syncData();
      }
    });
  }

  static void _syncData() {
    // Basic Prototype: Just printing to the console to simulate cloud sync
    debugPrint('===============================================');
    debugPrint('SyncService: Internet connection restored.');
    debugPrint('SyncService: Syncing local Hive data to Cloud...');
    debugPrint('===============================================');
  }

  static void dispose() {
    _subscription.cancel();
  }
}
