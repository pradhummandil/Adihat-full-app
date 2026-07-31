import 'package:flutter/foundation.dart';

class TelemedicineAnalyticsMetrics {
  final int totalConsultationsToday;
  final int activeRoomsCount;
  final double avgCallDurationMinutes;
  final String networkReliabilityRate;
  final int pendingWaitingRoomPatients;

  TelemedicineAnalyticsMetrics({
    required this.totalConsultationsToday,
    required this.activeRoomsCount,
    required this.avgCallDurationMinutes,
    required this.networkReliabilityRate,
    required this.pendingWaitingRoomPatients,
  });

  Map<String, dynamic> toJson() => {
        'totalConsultationsToday': totalConsultationsToday,
        'activeRoomsCount': activeRoomsCount,
        'avgCallDurationMinutes': avgCallDurationMinutes,
        'networkReliabilityRate': networkReliabilityRate,
        'pendingWaitingRoomPatients': pendingWaitingRoomPatients,
      };
}

class TelemedicineAnalyticsService {
  static Future<TelemedicineAnalyticsMetrics> fetchPlatformAnalytics() async {
    debugPrint('TelemedicineAnalyticsService: Fetching realtime consultation telemetry metrics...');
    return TelemedicineAnalyticsMetrics(
      totalConsultationsToday: 324,
      activeRoomsCount: 42,
      avgCallDurationMinutes: 14.5,
      networkReliabilityRate: '99.98%',
      pendingWaitingRoomPatients: 8,
    );
  }
}
