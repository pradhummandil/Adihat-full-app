class InsuranceClaimModel {
  final String claimId;
  final String invoiceId;
  final String patientId;
  final String insuranceProvider;
  final String policyNumber;
  final double claimAmount;
  final double approvedAmount;
  final String claimStatus; // submitted, under_review, approved, rejected, paid

  InsuranceClaimModel({
    required this.claimId,
    required this.invoiceId,
    required this.patientId,
    required this.insuranceProvider,
    required this.policyNumber,
    required this.claimAmount,
    this.approvedAmount = 0.0,
    required this.claimStatus,
  });

  Map<String, dynamic> toJson() => {
        'claimId': claimId,
        'invoiceId': invoiceId,
        'patientId': patientId,
        'insuranceProvider': insuranceProvider,
        'policyNumber': policyNumber,
        'claimAmount': claimAmount,
        'approvedAmount': approvedAmount,
        'claimStatus': claimStatus,
      };
}
