class MedicalHistoryItem {
  final String historyId;
  final String conditionName;
  final String icdCode;
  final DateTime diagnosedDate;
  final String status; // active, resolved, in_remission

  MedicalHistoryItem({
    required this.historyId,
    required this.conditionName,
    required this.icdCode,
    required this.diagnosedDate,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
        'historyId': historyId,
        'conditionName': conditionName,
        'icdCode': icdCode,
        'diagnosedDate': diagnosedDate.toIso8601String(),
        'status': status,
      };
}
