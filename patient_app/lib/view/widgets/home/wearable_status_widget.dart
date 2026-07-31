import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';
import '../../../services/wearable_service.dart';

class WearableStatusWidget extends StatefulWidget {
  const WearableStatusWidget({Key? key}) : super(key: key);

  @override
  State<WearableStatusWidget> createState() => _WearableStatusWidgetState();
}

class _WearableStatusWidgetState extends State<WearableStatusWidget> {
  final WearableRepository _wearableRepo = DefaultWearableService();
  bool _isConnected = false;
  Map<String, dynamic>? _vitals;

  @override
  void initState() {
    super.initState();
    _initWearable();
  }

  Future<void> _initWearable() async {
    await _wearableRepo.initializePlatform(WearablePlatform.googleFit);
    final vitals = await _wearableRepo.fetchLatestVitals();
    if (mounted) {
      setState(() {
        _isConnected = true;
        _vitals = vitals;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFFE8FAE7), Color(0xFFF7FFEE)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF16833D).withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.watch_rounded,
                    color: Color(0xFF16833D), size: 22),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wearable Vitals Sync',
                    style: style_(
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF005014),
                    ),
                  ),
                  Text(
                    _isConnected
                        ? 'Smart Watch • ❤️ ${_vitals?['heartRate'] ?? 72} BPM'
                        : 'Searching for wearable...',
                    style: style_(
                      fontSize: width * 0.028,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF16833D).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xFF16833D),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Connected',
                  style: style_(
                    fontSize: width * 0.027,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF16833D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
