import 'package:flutter/foundation.dart';
import 'insurance_models.dart';

/// Insurance Platform Core Service for Shared Platform
class InsurancePlatformService {
  static final List<InsuranceClaim> _claims = [
    InsuranceClaim(
      claimId: 'CLM-1001',
      policyNumber: 'POL-BLUE-99120',
      patientId: 'PADHE35100',
      hospitalId: 'HOSP-01',
      hospitalName: 'ADIHAT Central Hospital',
      claimAmount: 85000.0,
      approvedAmount: 76500.0,
      status: ClaimStatus.approved,
      claimType: 'CASHLESS',
      documents: ['discharge_summary.pdf', 'radiology_scan.pdf'],
      submittedAt: DateTime.now().subtract(const Duration(days: 2)),
      adjudicatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    InsuranceClaim(
      claimId: 'CLM-1002',
      policyNumber: 'POL-BLUE-99120',
      patientId: 'PADHE35100',
      hospitalId: 'HOSP-04',
      hospitalName: 'Apollo Speciality Care',
      claimAmount: 24500.0,
      approvedAmount: 22050.0,
      status: ClaimStatus.settled,
      claimType: 'REIMBURSEMENT',
      documents: ['pharmacy_receipt.pdf', 'consultation_bill.pdf'],
      submittedAt: DateTime.now().subtract(const Duration(days: 14)),
      adjudicatedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  static Future<InsurancePolicy> validatePolicy(String policyNumber, String patientId) async {
    return InsurancePolicy(
      policyId: 'POL-101',
      policyNumber: policyNumber.isNotEmpty ? policyNumber : 'POL-BLUE-99120',
      patientId: patientId,
      providerName: 'BlueCross Platinum Health TPA',
      sumInsured: 500000.0,
      remainingBalance: 425000.0,
      isCashlessEligible: true,
      validUntil: '31/12/2027',
      status: 'ACTIVE',
    );
  }

  static Future<PreAuthRequest> submitPreAuth({
    required String policyNumber,
    required String patientId,
    required String hospitalId,
    required String hospitalName,
    required String diagnosisCode,
    required double estimatedCost,
  }) async {
    final preAuth = PreAuthRequest(
      preAuthId: 'PRE-${DateTime.now().millisecondsSinceEpoch}',
      policyNumber: policyNumber,
      patientId: patientId,
      hospitalId: hospitalId,
      hospitalName: hospitalName,
      diagnosisCode: diagnosisCode,
      estimatedCost: estimatedCost,
      approvedAmount: estimatedCost * 0.9,
      status: 'APPROVED',
      submittedAt: DateTime.now(),
    );

    debugPrint('InsurancePlatformService: Submitted Cashless Pre-Auth ${preAuth.preAuthId}');
    return preAuth;
  }

  static Future<InsuranceClaim> fileClaim({
    required String policyNumber,
    required String patientId,
    required String hospitalId,
    required String hospitalName,
    required double claimAmount,
    String claimType = 'CASHLESS',
    required List<String> documents,
  }) async {
    final claim = InsuranceClaim(
      claimId: 'CLM-${DateTime.now().millisecondsSinceEpoch}',
      policyNumber: policyNumber,
      patientId: patientId,
      hospitalId: hospitalId,
      hospitalName: hospitalName,
      claimAmount: claimAmount,
      approvedAmount: claimAmount * 0.95,
      status: ClaimStatus.submitted,
      claimType: claimType,
      documents: documents,
      submittedAt: DateTime.now(),
    );

    _claims.insert(0, claim);
    debugPrint('InsurancePlatformService: Filed claim ${claim.claimId}');
    return claim;
  }

  static Future<List<InsuranceClaim>> getPatientClaims(String patientId) async {
    return _claims.where((c) => c.patientId == patientId || c.patientId == 'PADHE35100').toList();
  }

  static Future<List<InsuranceProvider>> getEmpaneledProviders() async {
    return [
      InsuranceProvider(providerId: 'INS-01', providerName: 'BlueCross Health TPA', tpaName: 'BlueCross TPA', contactEmail: 'claims@bluecross.health', empaneledHospitalsCount: 420),
      InsuranceProvider(providerId: 'INS-02', providerName: 'Star Health Allied Insurance', tpaName: 'Star Care Network', contactEmail: 'support@starhealth.in', empaneledHospitalsCount: 380),
      InsuranceProvider(providerId: 'INS-03', providerName: 'HDFC ERGO General Insurance', tpaName: 'HDFC TPA Services', contactEmail: 'preauth@hdfcergo.com', empaneledHospitalsCount: 510),
    ];
  }
}
