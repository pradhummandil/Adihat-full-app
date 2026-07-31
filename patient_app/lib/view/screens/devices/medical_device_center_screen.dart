import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adihat_shared_package/shared_package.dart';

class MedicalDeviceCenterScreen extends StatefulWidget {
  const MedicalDeviceCenterScreen({Key? key}) : super(key: key);

  @override
  State<MedicalDeviceCenterScreen> createState() => _MedicalDeviceCenterScreenState();
}

class _MedicalDeviceCenterScreenState extends State<MedicalDeviceCenterScreen> {
  final List<MedicalBluetoothDevice> _devices = [
    MedicalBluetoothDevice(
      deviceId: 'BLE-BP-01',
      name: 'Omron BP Monitor Evolv',
      macAddress: 'AA:BB:CC:11:22:33',
      deviceType: SupportedMedicalDevice.bloodPressureMonitor,
      status: ConnectionStatus.connected,
      batteryLevel: 88,
    ),
    MedicalBluetoothDevice(
      deviceId: 'BLE-OXI-02',
      name: 'Beurer Pulse Oximeter PO60',
      macAddress: 'DD:EE:FF:44:55:66',
      deviceType: SupportedMedicalDevice.pulseOximeter,
      status: ConnectionStatus.connected,
      batteryLevel: 94,
    ),
    MedicalBluetoothDevice(
      deviceId: 'BLE-GLU-03',
      name: 'Accu-Chek Instant Glucometer',
      macAddress: '11:22:33:77:88:99',
      deviceType: SupportedMedicalDevice.glucometer,
      status: ConnectionStatus.disconnected,
      batteryLevel: 45,
    ),
  ];

  void _pairNewDevice() {
    Get.snackbar(
      'Scanning Medical Devices',
      'Searching for nearby Bluetooth Smart medical hardware...',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Device Center'),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF16833D).withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF16833D).withOpacity(0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Active BLE Peripherals', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 4),
                    Text('Automatic GATT vital streaming active', style: TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF16833D),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.bluetooth_searching, size: 18),
                  label: const Text('Pair Device'),
                  onPressed: _pairNewDevice,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Connected Hardware & Vitals', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          // Connected Devices List
          ..._devices.map((device) => _buildDeviceCard(device)).toList(),

          const SizedBox(height: 20),
          const Text('Recent Medical Sync History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          _buildHistoryTile('Blood Pressure Reading', '122/81 mmHg • Pulse 74 bpm', 'Today 09:30 AM', Icons.favorite, Colors.red),
          _buildHistoryTile('Pulse Oximeter Reading', 'SpO2 98% • Perfusion 4.5%', 'Today 08:15 AM', Icons.water_drop, Colors.blue),
          _buildHistoryTile('Blood Glucose Test', '104 mg/dL • Fasting', 'Yesterday 07:45 AM', Icons.opacity, Colors.purple),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(MedicalBluetoothDevice device) {
    final isConnected = device.status == ConnectionStatus.connected;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isConnected ? const Color(0xFF16833D).withOpacity(0.3) : Colors.grey.shade300),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isConnected ? const Color(0xFF16833D).withOpacity(0.12) : Colors.grey.shade200,
            child: Icon(
              isConnected ? Icons.bluetooth_connected : Icons.bluetooth_disabled,
              color: isConnected ? const Color(0xFF16833D) : Colors.grey,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(device.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 2),
                Text(
                  'MAC: ${device.macAddress} • Battery: ${device.batteryLevel}%',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isConnected ? const Color(0xFF16833D).withOpacity(0.1) : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isConnected ? 'Connected' : 'Offline',
              style: TextStyle(
                color: isConnected ? const Color(0xFF16833D) : Colors.grey.shade700,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTile(String title, String subtitle, String time, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text(subtitle, style: const TextStyle(color: Colors.black87, fontSize: 12)),
              ],
            ),
          ),
          Text(time, style: TextStyle(color: Colors.grey.shade600, fontSize: 10)),
        ],
      ),
    );
  }
}
