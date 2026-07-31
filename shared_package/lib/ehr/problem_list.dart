class ProblemListItem {
  final String problemId;
  final String problemDescription;
  final String icdCode;
  final DateTime onsetDate;
  final bool isActive;

  ProblemListItem({
    required this.problemId,
    required this.problemDescription,
    required this.icdCode,
    required this.onsetDate,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() => {
        'problemId': problemId,
        'problemDescription': problemDescription,
        'icdCode': icdCode,
        'onsetDate': onsetDate.toIso8601String(),
        'isActive': isActive,
      };
}
