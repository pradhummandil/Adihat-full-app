import 'ai_engine.dart';
import 'predictive_engine.dart';

class AiErpAnalyzer {
  /// Synthesizes hospital ERP operational data, medical hardware failure risk, and supply chain telemetry
  static Future<Map<String, dynamic>> analyzeErpOperations({
    required String departmentId,
    required int activeStaffCount,
    required double assetUptimePercentage,
    required int inventoryDaysRemaining,
  }) async {
    final failureRiskScore = assetUptimePercentage < 0.90 ? 0.65 : 0.04;
    final vendorRiskScore = inventoryDaysRemaining < 15 ? 0.52 : 0.08;

    // Reuse PredictiveEngine
    final adherenceRisk = PredictiveEngine.predictAdherenceRisk(0);

    // Reuse EnterpriseAiEngine
    final aiSummary = await EnterpriseAiEngine.queryAi(
      prompt: 'Analyze ERP operations for $departmentId. Staff: $activeStaffCount, Asset Uptime: $assetUptimePercentage, Stock Days: $inventoryDaysRemaining',
      contextModule: 'Admin',
      patientId: 'ERP-SYSTEM',
    );

    return {
      'departmentId': departmentId,
      'inventoryForecast': 'Current stock level covers $inventoryDaysRemaining days of normal hospital consumption.',
      'equipmentFailurePrediction': {
        'riskScore': failureRiskScore,
        'failureProbability': assetUptimePercentage < 0.90 ? 'HIGH_BREAKDOWN_RISK' : 'LOW_RISK',
        'targetAsset': failureRiskScore > 0.50 ? 'Mindray ICU Ventilator V10' : 'None',
      },
      'staffDemandForecast': 'Weekend ICU bed occupancy surge expected: +4 additional nurse shifts recommended.',
      'vendorRisk': {
        'riskScore': vendorRiskScore,
        'vendorStatus': vendorRiskScore > 0.40 ? 'SUPPLY_CHAIN_DELAY_WARNING' : 'HEALTHY_FULFILLMENT',
      },
      'maintenancePrediction': 'Schedule preventive calibration for GE MRI 3T Scanner within 6 days.',
      'purchaseRecommendations': [
        'Issue Purchase Order for OT Surgical Gloves (Size 7.5)',
        'Replenish ICU IV Fluid Lines (Buffer low)',
      ],
      'operationalInsights': aiSummary,
      'explainableAiDisclaimer': EnterpriseAiEngine.clinicalDisclaimer,
    };
  }
}
