/// Insurance Claim Status Enum
enum ClaimStatus {
  submitted,
  preauthorized,
  underReview,
  approved,
  rejected,
  settled,
}

/// Insurance Provider Model
class InsuranceProvider {
  final String providerId;
  final String providerName;
  final String tpaName;
  final String contactEmail;
  final int empaneledHospitalsCount;

  InsuranceProvider({
    required this.providerId,
    required this.providerName,
    required this.tpaName,
    required this.contactEmail,
    required this.empaneledHospitalsCount,
  });

  Map<String, dynamic> toJson() => {
        'providerId': providerId,
        'providerName': providerName,
        'tpaName': tpaName,
        'contactEmail': contactEmail,
        'empaneledHospitalsCount': empaneledHospitalsCount,
      };

  factory InsuranceProvider.fromJson(Map<String, dynamic> json) => InsuranceProvider(
        providerId: json['providerId'] as String? ?? '',
        providerName: json['providerName'] as String? ?? '',
        tpaName: json['tpaName'] as String? ?? '',
        contactEmail: json['contactEmail'] as String? ?? '',
        empaneledHospitalsCount: json['empaneledHospitalsCount'] as int? ?? 0,
      );
}

/// Active Health Insurance Policy Model
class InsurancePolicy {
  final String policyId;
  final String policyNumber;
  final String patientId;
  final String providerName;
  final double sumInsured;
  final double remainingBalance;
  final bool isCashlessEligible;
  final String validUntil;
  final String status;

  InsurancePolicy({
    required this.policyId,
    required this.policyNumber,
    required this.patientId,
    required this.providerName,
    required this.sumInsured,
    required this.remainingBalance,
    required this.isCashlessEligible,
    required this.validUntil,
    this.status = 'ACTIVE',
  });

  Map<String, dynamic> toJson() => {
        'policyId': policyId,
        'policyNumber': policyNumber,
        'patientId': patientId,
        'providerName': providerName,
        'sumInsured': sumInsured,
        'remainingBalance': remainingBalance,
        'isCashlessEligible': isCashlessEligible,
        'validUntil': validUntil,
        'status': status,
      };

  factory InsurancePolicy.fromJson(Map<String, dynamic> json) => InsurancePolicy(
        policyId: json['policyId'] as String? ?? '',
        policyNumber: json['policyNumber'] as String? ?? '',
        patientId: json['patientId'] as String? ?? '',
        providerName: json['providerName'] as String? ?? '',
        sumInsured: (json['sumInsured'] as num?)?.toDouble() ?? 0.0,
        remainingBalance: (json['remainingBalance'] as num?)?.toDouble() ?? 0.0,
        isCashlessEligible: json['isCashlessEligible'] as bool? ?? true,
        validUntil: json['validUntil'] as String? ?? '',
        status: json['status'] as String? ?? 'ACTIVE',
      );
}

/// Pre-Authorization Request Model
class PreAuthRequest {
  final String preAuthId;
  final String policyNumber;
  final String patientId;
  final String hospitalId;
  final String hospitalName;
  final String diagnosisCode;
  final double estimatedCost;
  final double approvedAmount;
  final String status;
  final DateTime submittedAt;

  PreAuthRequest({
    required this.preAuthId,
    required this.policyNumber,
    required this.patientId,
    required this.hospitalId,
    required this.hospitalName,
    required this.diagnosisCode,
    required this.estimatedCost,
    required this.approvedAmount,
    required this.status,
    required this.submittedAt,
  });

  Map<String, dynamic> toJson() => {
        'preAuthId': preAuthId,
        'policyNumber': policyNumber,
        'patientId': patientId,
        'hospitalId': hospitalId,
        'hospitalName': hospitalName,
        'diagnosisCode': diagnosisCode,
        'estimatedCost': estimatedCost,
        'approvedAmount': approvedAmount,
        'status': status,
        'submittedAt': submittedAt.toIso8601String(),
      };
}

/// Insurance Claim Model
class InsuranceClaim {
  final String claimId;
  final String policyNumber;
  final String patientId;
  final String hospitalId;
  final String hospitalName;
  final double claimAmount;
  final double approvedAmount;
  final ClaimStatus status;
  final String claimType; // CASHLESS or REIMBURSEMENT
  final List<String> documents;
  final DateTime submittedAt;
  final DateTime? adjudicatedAt;

  InsuranceClaim({
    required this.claimId,
    required this.policyNumber,
    required this.patientId,
    required this.hospitalId,
    required this.hospitalName,
    required this.claimAmount,
    required this.approvedAmount,
    required this.status,
    this.claimType = 'CASHLESS',
    required this.documents,
    required this.submittedAt,
    this.adjudicatedAt,
  });

  Map<String, dynamic> toJson() => {
        'claimId': claimId,
        'policyNumber': policyNumber,
        'patientId': patientId,
        'hospitalId': hospitalId,
        'hospitalName': hospitalName,
        'claimAmount': claimAmount,
        'approvedAmount': approvedAmount,
        'status': status.name,
        'claimType': claimType,
        'documents': documents,
        'submittedAt': submittedAt.toIso8601String(),
        'adjudicatedAt': adjudicatedAt?.toIso8601String(),
      };
}
