/// Search Category enum covering all 9 healthcare entities
enum SearchCategory {
  patients,
  doctors,
  hospitals,
  labs,
  medicines,
  appointments,
  emergencies,
  auditLogs,
  prescriptions,
}

extension SearchCategoryExtension on SearchCategory {
  String get displayName {
    switch (this) {
      case SearchCategory.patients:
        return 'Patients';
      case SearchCategory.doctors:
        return 'Doctors';
      case SearchCategory.hospitals:
        return 'Hospitals';
      case SearchCategory.labs:
        return 'Labs & Diagnostics';
      case SearchCategory.medicines:
        return 'Medicines & Rx';
      case SearchCategory.appointments:
        return 'Appointments';
      case SearchCategory.emergencies:
        return 'Emergency Cases';
      case SearchCategory.auditLogs:
        return 'Audit Logs';
      case SearchCategory.prescriptions:
        return 'Prescriptions';
    }
  }

  String get fhirType {
    switch (this) {
      case SearchCategory.patients:
        return 'Patient';
      case SearchCategory.doctors:
        return 'Practitioner';
      case SearchCategory.hospitals:
        return 'Organization';
      case SearchCategory.labs:
        return 'DiagnosticReport';
      case SearchCategory.medicines:
        return 'Medication';
      case SearchCategory.appointments:
        return 'Appointment';
      case SearchCategory.emergencies:
        return 'Encounter';
      case SearchCategory.auditLogs:
        return 'AuditEvent';
      case SearchCategory.prescriptions:
        return 'MedicationRequest';
    }
  }
}

/// Unified Search Result Item
class SearchResultItem {
  final String id;
  final String title;
  final String subtitle;
  final SearchCategory category;
  final int relevanceScore;
  final String fhirResourceType;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;
  final String? badgeText;
  final String? imageUrl;

  SearchResultItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    this.relevanceScore = 80,
    required this.fhirResourceType,
    this.metadata,
    required this.createdAt,
    this.badgeText,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'category': category.name,
        'relevanceScore': relevanceScore,
        'fhirResourceType': fhirResourceType,
        'metadata': metadata,
        'createdAt': createdAt.toIso8601String(),
        if (badgeText != null) 'badgeText': badgeText,
        if (imageUrl != null) 'imageUrl': imageUrl,
      };

  factory SearchResultItem.fromJson(Map<String, dynamic> json) {
    return SearchResultItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      category: SearchCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => SearchCategory.patients,
      ),
      relevanceScore: (json['relevanceScore'] as num?)?.toInt() ?? 80,
      fhirResourceType: json['fhirResourceType'] ?? 'Basic',
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
      badgeText: json['badgeText'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }
}

/// Aggregated Search Response
class SearchResponse {
  final String query;
  final int totalResults;
  final List<SearchResultItem> items;
  final Map<String, int> categoryCounts;
  final List<String> suggestions;
  final int executionTimeMs;

  SearchResponse({
    required this.query,
    required this.totalResults,
    required this.items,
    required this.categoryCounts,
    required this.suggestions,
    required this.executionTimeMs,
  });

  Map<String, dynamic> toJson() => {
        'query': query,
        'totalResults': totalResults,
        'items': items.map((i) => i.toJson()).toList(),
        'categoryCounts': categoryCounts,
        'suggestions': suggestions,
        'executionTimeMs': executionTimeMs,
      };

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['items'] as List<dynamic>?)
            ?.map((e) => SearchResultItem.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    final counts = (json['categoryCounts'] as Map<String, dynamic>?)?.map(
          (k, v) => MapEntry(k, (v as num).toInt()),
        ) ??
        {};
    final sug = (json['suggestions'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [];

    return SearchResponse(
      query: json['query'] ?? '',
      totalResults: json['totalResults'] ?? list.length,
      items: list,
      categoryCounts: counts,
      suggestions: sug,
      executionTimeMs: json['executionTimeMs'] ?? 0,
    );
  }
}

/// Search Filter Options
class SearchFilter {
  final SearchCategory? selectedCategory;
  final DateTimeRange? dateRange;
  final String? fhirResourceType;
  final int minRelevanceScore;

  SearchFilter({
    this.selectedCategory,
    this.dateRange,
    this.fhirResourceType,
    this.minRelevanceScore = 0,
  });
}

/// Recent Search Entry
class RecentSearchItem {
  final String query;
  final DateTime timestamp;
  final SearchCategory? category;

  RecentSearchItem({
    required this.query,
    required this.timestamp,
    this.category,
  });

  Map<String, dynamic> toJson() => {
        'query': query,
        'timestamp': timestamp.toIso8601String(),
        if (category != null) 'category': category!.name,
      };

  factory RecentSearchItem.fromJson(Map<String, dynamic> json) => RecentSearchItem(
        query: json['query'] ?? '',
        timestamp: json['timestamp'] != null
            ? DateTime.tryParse(json['timestamp'].toString()) ?? DateTime.now()
            : DateTime.now(),
        category: json['category'] != null
            ? SearchCategory.values.firstWhere(
                (e) => e.name == json['category'],
                orElse: () => SearchCategory.patients,
              )
            : null,
      );
}

/// Helper container for DateTimeRange
class DateTimeRange {
  final DateTime start;
  final DateTime end;
  DateTimeRange({required this.start, required this.end});
}
