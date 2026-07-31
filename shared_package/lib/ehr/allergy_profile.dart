class AllergyItem {
  final String allergyId;
  final String allergen;
  final String category; // food, drug, environmental
  final String severity; // mild, moderate, severe, anaphylactic
  final String reaction;

  AllergyItem({
    required this.allergyId,
    required this.allergen,
    required this.category,
    required this.severity,
    required this.reaction,
  });

  Map<String, dynamic> toJson() => {
        'allergyId': allergyId,
        'allergen': allergen,
        'category': category,
        'severity': severity,
        'reaction': reaction,
      };
}
