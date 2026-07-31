import 'dart:async';
import 'package:flutter/foundation.dart';
import 'bluetooth_connection_state.dart';
import 'bluetooth_device.dart';

class MedicalBluetoothManager {
  final List<MedicalBluetoothDevice> _discoveredDevices = [];
  final List<MedicalBluetoothDevice> _connectedDevices = [];

  List<MedicalBluetoothDevice> get discoveredDevices => List.unmodifiable(_discoveredDevices);
  List<MedicalBluetoothDevice> get connectedDevices => List.unmodifiable(_connectedDevices);

  Stream<List<MedicalBluetoothDevice>> scan() async* {
    debugPrint('MedicalBluetoothManager: Starting BLE Scan for medical devices...');
    _discoveredDevices.clear();
    
    // Discovered Devices Mock Stream
    final mockDevices = [
      MedicalBluetoothDevice(
        deviceId: 'BLE-BP-01',
        name: 'Omron BP Monitor Evolv',
        macAddress: 'AA:BB:CC:11:22:33',
        deviceType: SupportedMedicalDevice.bloodPressureMonitor,
        rssi: -55,
      ),
      MedicalBluetoothDevice(
        deviceId: 'BLE-OXI-02',
        name: 'Beurer Pulse Oximeter PO60',
        macAddress: 'DD:EE:FF:44:55:66',
        deviceType: SupportedMedicalDevice.pulseOximeter,
        rssi: -48,
      ),
      MedicalBluetoothDevice(
        deviceId: 'BLE-GLU-03',
        name: 'Accu-Chek Instant Glucometer',
        macAddress: '11:22:33:77:88:99',
        deviceType: SupportedMedicalDevice.glucometer,
        rssi: -62,
      ),
    ];

    _discoveredDevices.addAll(mockDevices);
    yield _discoveredDevices;
  }

  Future<bool> connect(MedicalBluetoothDevice device) async {
    debugPrint('MedicalBluetoothManager: Connecting to ${device.name} (${device.macAddress})...');
    await Future.delayed(const Duration(milliseconds: 400));
    _connectedDevices.add(
      MedicalBluetoothDevice(
        deviceId: device.deviceId,
        name: device.name,
        macAddress: device.macAddress,
        deviceType: device.deviceType,
        status: ConnectionStatus.connected,
        rssi: device.rssi,
        batteryLevel: 95,
      ),
    );
    return true;
  }

  Future<bool> disconnect(String deviceId) async {
    debugPrint('MedicalBluetoothManager: Disconnecting device $deviceId...');
    _connectedDevices.removeWhere((d) => d.deviceId == deviceId);
    return true;
  }

  Future<void> autoReconnect() async {
    for (final device in _connectedDevices) {
      debugPrint('MedicalBluetoothManager: Auto-reconnecting to ${device.name}...');
    }
  }
}
