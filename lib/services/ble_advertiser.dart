import 'package:flutter_ble_peripheral/flutter_ble_peripheral.dart';
import 'dart:developer' as developer;

/// Singleton for BLE advertising (iOS compatible)
class BleAdvertiser {
  static final BleAdvertiser _instance = BleAdvertiser._internal();
  factory BleAdvertiser() => _instance;
  BleAdvertiser._internal();

  final FlutterBlePeripheral _peripheral = FlutterBlePeripheral();
  bool _isAdvertising = false;

  bool get isAdvertising => _isAdvertising;

  /// Start advertising a service UUID
  Future<void> startAdvertising(String serviceUuid) async {
    if (_isAdvertising) {
      throw Exception('Already advertising');
    }

    try {
      await _peripheral.start(
        advertiseData: AdvertiseData(
          serviceUuid: serviceUuid,
          includeDeviceName: false,
        ),
      );
      _isAdvertising = true;
    } catch (e) {
      throw Exception('Failed to start advertising: $e');
    }

    _isAdvertising = true;
    developer.log('Started advertising with UUID: $serviceUuid');
  }

  /// Stop advertising
  Future<void> stopAdvertising() async {
    if (!_isAdvertising) return;

    try {
      await _peripheral.stop();
      _isAdvertising = false;
    } catch (e) {
      throw Exception('Failed to stop advertising: $e');
    }

    developer.log('Stopped advertising');
  }
}

// Usage:
// final advertiser = BleAdvertiser();
// await advertiser.startAdvertising('0000180D-0000-1000-8000-00805F9B34FB');
// await advertiser.stopAdvertising();