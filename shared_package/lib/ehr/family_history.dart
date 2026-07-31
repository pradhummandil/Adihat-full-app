class FamilyHistoryItem {
  final String historyId;
  final String relation; // father, mother, sibling, grandparent
  final String condition;
  final int? ageOfOnset;

  FamilyHistoryItem({
    required this.historyId,
    required this.relation,
    required this.condition,
    this.ageOfOnset,
  });

  Map<String, dynamic> toJson() => {
        'historyId': historyId,
        'relation': relation,
        'condition': condition,
        'ageOfOnset': ageOfOnset,
      };
}
