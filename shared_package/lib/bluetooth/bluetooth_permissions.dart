import 'package:flutter/foundation.dart';

class MedicalBluetoothPermissions {
  static Future<bool> requestBluetoothPermissions() async {
    debugPrint('MedicalBluetoothPermissions: Requesting BLE Scan & Connect permissions...');
    return true;
  }

  static Future<bool> isBluetoothEnabled() async {
    return true;
  }

  static Future<bool> isLocationServicesEnabled() async {
    return true;
  }
}
