import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'dart:developer' as developer;

/// Singleton for BLE scanning
class BleScanner {
  static final BleScanner _instance = BleScanner._internal();
  factory BleScanner() => _instance;
  BleScanner._internal();

  bool _isScanning = false;
  bool get isScanning => _isScanning;

  /// Start scanning for BLE devices
  Future<void> startScan({void Function(ScanResult)? onResult}) async {
    if (_isScanning) {
      throw Exception('Already scanning');
    }

    try {
      _isScanning = true;

      FlutterBluePlus.scanResults.listen((results) {
        for (var result in results) {
          developer.log('Found device: ${result.device.platformName} - ${result.device.remoteId}');
          onResult?.call(result);
        }
      });

      await FlutterBluePlus.startScan();
    } catch (e) {
      _isScanning = false;
      throw Exception('Failed to start scan: $e');
    }
  }

  /// Stop scanning
  Future<void> stopScan() async {
    if (!_isScanning) return;

    try {
      await FlutterBluePlus.stopScan();
      _isScanning = false;
    } catch (e) {
      throw Exception('Failed to stop scan: $e');
    }
  }
}

// Usage:
// final scanner = BleScanner();
// await scanner.startScan(onResult: (result) => print(result.device.platformName));
// await scanner.stopScan();