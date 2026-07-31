class MedicalBluetoothConstants {
  // Standard GATT Service UUIDs
  static const String heartRateServiceUuid = '0000180d-0000-1000-8000-00805f9b34fb';
  static const String bloodPressureServiceUuid = '00001810-0000-1000-8000-00805f9b34fb';
  static const String pulseOximeterServiceUuid = '00001822-0000-1000-8000-00805f9b34fb';
  static const String healthThermometerServiceUuid = '00001809-0000-1000-8000-00805f9b34fb';
  static const String glucoseServiceUuid = '00001808-0000-1000-8000-00805f9b34fb';
  static const String weightScaleServiceUuid = '0000181d-0000-1000-8000-00805f9b34fb';

  static const Duration scanTimeout = Duration(seconds: 15);
  static const Duration reconnectInterval = Duration(seconds: 5);
}
