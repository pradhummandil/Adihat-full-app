/// Marketplace Category Enum
enum MarketplaceCategory {
  hospital,
  doctor,
  lab,
  pharmacy,
  package,
}

/// Healthcare Provider / Listing Model
class MarketplaceProviderItem {
  final String providerId;
  final MarketplaceCategory category;
  final String name;
  final String title;
  final String specialty;
  final double rating;
  final int reviewCount;
  final String location;
  final double startingPrice;
  final String imageUrl;
  final bool isAvailableToday;
  final List<String> availableSlots;
  final List<String> badges;

  MarketplaceProviderItem({
    required this.providerId,
    required this.category,
    required this.name,
    required this.title,
    required this.specialty,
    required this.rating,
    required this.reviewCount,
    required this.location,
    required this.startingPrice,
    required this.imageUrl,
    required this.isAvailableToday,
    required this.availableSlots,
    required this.badges,
  });

  Map<String, dynamic> toJson() => {
        'providerId': providerId,
        'category': category.name,
        'name': name,
        'title': title,
        'specialty': specialty,
        'rating': rating,
        'reviewCount': reviewCount,
        'location': location,
        'startingPrice': startingPrice,
        'imageUrl': imageUrl,
        'isAvailableToday': isAvailableToday,
        'availableSlots': availableSlots,
        'badges': badges,
      };
}

/// Verified Patient Review Model
class ProviderReviewItem {
  final String reviewId;
  final String providerId;
  final String patientId;
  final String patientName;
  final double rating;
  final String comment;
  final DateTime createdAt;

  ProviderReviewItem({
    required this.reviewId,
    required this.providerId,
    required this.patientId,
    required this.patientName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'reviewId': reviewId,
        'providerId': providerId,
        'patientId': patientId,
        'patientName': patientName,
        'rating': rating,
        'comment': comment,
        'createdAt': createdAt.toIso8601String(),
      };
}

/// Instant Online Booking Model
class MarketplaceBooking {
  final String bookingId;
  final String providerId;
  final String providerName;
  final String patientId;
  final MarketplaceCategory category;
  final String slotTime;
  final double totalPrice;
  final String bookingStatus;
  final DateTime createdAt;

  MarketplaceBooking({
    required this.bookingId,
    required this.providerId,
    required this.providerName,
    required this.patientId,
    required this.category,
    required this.slotTime,
    required this.totalPrice,
    required this.bookingStatus,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'bookingId': bookingId,
        'providerId': providerId,
        'providerName': providerName,
        'patientId': patientId,
        'category': category.name,
        'slotTime': slotTime,
        'totalPrice': totalPrice,
        'bookingStatus': bookingStatus,
        'createdAt': createdAt.toIso8601String(),
      };
}

/// Gemini AI Marketplace Match Result Model
class AiMarketplaceMatchResult {
  final String matchId;
  final String symptomsEntered;
  final String suggestedCategory;
  final double confidenceScore;
  final String aiMatchReason;
  final List<MarketplaceProviderItem> matchedProviders;

  AiMarketplaceMatchResult({
    required this.matchId,
    required this.symptomsEntered,
    required this.suggestedCategory,
    required this.confidenceScore,
    required this.aiMatchReason,
    required this.matchedProviders,
  });

  Map<String, dynamic> toJson() => {
        'matchId': matchId,
        'symptomsEntered': symptomsEntered,
        'suggestedCategory': suggestedCategory,
        'confidenceScore': confidenceScore,
        'aiMatchReason': aiMatchReason,
        'matchedProviders': matchedProviders.map((p) => p.toJson()).toList(),
      };
}
