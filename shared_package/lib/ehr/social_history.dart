class SocialHistory {
  final String smokingStatus; // never, former, current
  final String alcoholUsage; // none, occasional, moderate, heavy
  final String occupation;
  final String dietType; // vegetarian, non-vegetarian, vegan

  SocialHistory({
    required this.smokingStatus,
    required this.alcoholUsage,
    required this.occupation,
    required this.dietType,
  });

  Map<String, dynamic> toJson() => {
        'smokingStatus': smokingStatus,
        'alcoholUsage': alcoholUsage,
        'occupation': occupation,
        'dietType': dietType,
      };
}
