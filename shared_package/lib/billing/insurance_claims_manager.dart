import 'package:flutter/foundation.dart';

enum ClaimType { cashless, reimbursement }

class DetailedInsuranceClaim {
  final String claimId;
  final String invoiceId;
  final String patientId; // PADHxxxxxx
  final ClaimType claimType;
  final String insuranceCompany;
  final String policyNumber;
  final String tpaName; // Third Party Administrator
  final String tpaId;
  final double totalClaimedAmount;
  final double approvedAmount;
  final double patientCoPayAmount;
  final String claimStatus; // submitted, under_review, pre_auth_approved, approved, rejected, settled
  final String? rejectionReason;
  final List<String> documentUrls;
  final DateTime submittedAt;
  final DateTime? settledAt;

  DetailedInsuranceClaim({
    required this.claimId,
    required this.invoiceId,
    required this.patientId,
    required this.claimType,
    required this.insuranceCompany,
    required this.policyNumber,
    required this.tpaName,
    required this.tpaId,
    required this.totalClaimedAmount,
    this.approvedAmount = 0.0,
    this.patientCoPayAmount = 0.0,
    required this.claimStatus,
    this.rejectionReason,
    this.documentUrls = const [],
    required this.submittedAt,
    this.settledAt,
  });

  Map<String, dynamic> toJson() => {
        'claimId': claimId,
        'invoiceId': invoiceId,
        'patientId': patientId,
        'claimType': claimType.name,
        'insuranceCompany': insuranceCompany,
        'policyNumber': policyNumber,
        'tpaName': tpaName,
        'tpaId': tpaId,
        'totalClaimedAmount': totalClaimedAmount,
        'approvedAmount': approvedAmount,
        'patientCoPayAmount': patientCoPayAmount,
        'claimStatus': claimStatus,
        'rejectionReason': rejectionReason,
        'documentUrls': documentUrls,
        'submittedAt': submittedAt.toIso8601String(),
        'settledAt': settledAt?.toIso8601String(),
      };
}

class InsuranceClaimsManager {
  static Future<DetailedInsuranceClaim> submitClaim({
    required String invoiceId,
    required String patientId,
    required ClaimType claimType,
    required String insuranceCompany,
    required String policyNumber,
    required String tpaName,
    required double claimAmount,
  }) async {
    final claimId = 'CLM-${DateTime.now().millisecondsSinceEpoch}';
    final claim = DetailedInsuranceClaim(
      claimId: claimId,
      invoiceId: invoiceId,
      patientId: patientId,
      claimType: claimType,
      insuranceCompany: insuranceCompany,
      policyNumber: policyNumber,
      tpaName: tpaName,
      tpaId: 'TPA-${insuranceCompany.substring(0, 3).toUpperCase()}',
      totalClaimedAmount: claimAmount,
      claimStatus: 'submitted',
      submittedAt: DateTime.now(),
    );

    debugPrint('InsuranceClaimsManager: Submitted ${claimType.name.toUpperCase()} Insurance Claim $claimId for $patientId');
    return claim;
  }
}
