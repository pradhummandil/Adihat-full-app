import 'package:flutter/foundation.dart';
import 'search_models.dart';

/// Global Search Service Engine for Shared Core Platform
class GlobalSearchService {
  static final List<RecentSearchItem> _inMemoryRecent = [
    RecentSearchItem(query: 'Robert Chen', timestamp: DateTime.now().subtract(const Duration(hours: 1)), category: SearchCategory.patients),
    RecentSearchItem(query: 'Amlodipine 5mg', timestamp: DateTime.now().subtract(const Duration(hours: 3)), category: SearchCategory.medicines),
    RecentSearchItem(query: 'Dr. John Doe', timestamp: DateTime.now().subtract(const Duration(hours: 12)), category: SearchCategory.doctors),
  ];

  static final List<SearchResultItem> _masterDataset = [
    SearchResultItem(
      id: 'PADHE35100',
      title: 'Robert Chen',
      subtitle: 'Patient ID: PADHE35100 • Male, 45 • Hypertension',
      category: SearchCategory.patients,
      relevanceScore: 98,
      fhirResourceType: 'Patient',
      metadata: {'gender': 'male', 'dob': '1979-04-12', 'phone': '+15550192'},
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      badgeText: 'Active Patient',
    ),
    SearchResultItem(
      id: 'P-9410',
      title: 'Sarah Miller',
      subtitle: 'Patient ID: P-9410 • Female, 32 • Type 2 Diabetes',
      category: SearchCategory.patients,
      relevanceScore: 90,
      fhirResourceType: 'Patient',
      metadata: {'gender': 'female', 'dob': '1992-11-05'},
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      badgeText: 'Active Patient',
    ),
    SearchResultItem(
      id: 'DOC-8801',
      title: 'Dr. John Doe',
      subtitle: 'Cardiology Specialist • St. Jude Hospital',
      category: SearchCategory.doctors,
      relevanceScore: 95,
      fhirResourceType: 'Practitioner',
      metadata: {'specialty': 'Cardiology', 'license': 'MD-99120'},
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
      badgeText: 'Cardiologist',
    ),
    SearchResultItem(
      id: 'DOC-4412',
      title: 'Dr. Elena Rostova',
      subtitle: 'Neurology Department Head • Metro Health',
      category: SearchCategory.doctors,
      relevanceScore: 88,
      fhirResourceType: 'Practitioner',
      metadata: {'specialty': 'Neurology', 'license': 'MD-44819'},
      createdAt: DateTime.now().subtract(const Duration(days: 80)),
      badgeText: 'Neurologist',
    ),
    SearchResultItem(
      id: 'HOSP-001',
      title: 'St. Jude General Hospital',
      subtitle: 'Tertiary Care Center • 500 Beds • 24/7 Emergency',
      category: SearchCategory.hospitals,
      relevanceScore: 92,
      fhirResourceType: 'Organization',
      metadata: {'address': '742 Evergreen Terrace', 'rating': 4.8},
      createdAt: DateTime.now().subtract(const Duration(days: 200)),
      badgeText: 'Hospital',
    ),
    SearchResultItem(
      id: 'LAB-5821',
      title: 'Fasting Blood Sugar & Lipid Profile',
      subtitle: 'Lab Test #5821 • Patient: Robert Chen • Glucose: 112 mg/dL',
      category: SearchCategory.labs,
      relevanceScore: 94,
      fhirResourceType: 'DiagnosticReport',
      metadata: {'status': 'final', 'result': 'Slightly elevated glucose'},
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      badgeText: 'Completed Lab',
    ),
    SearchResultItem(
      id: 'MED-1002',
      title: 'Amlodipine 5mg OD',
      subtitle: 'Calcium Channel Blocker • Oral Tablet • Stock: 1,400 units',
      category: SearchCategory.medicines,
      relevanceScore: 96,
      fhirResourceType: 'Medication',
      metadata: {'manufacturer': 'PharmaCore', 'dosageForm': 'Tablet'},
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      badgeText: 'Rx Medicine',
    ),
    SearchResultItem(
      id: 'APP-9912',
      title: 'Cardiology Consultation',
      subtitle: 'Dr. John Doe with Robert Chen • Today at 06:30 PM',
      category: SearchCategory.appointments,
      relevanceScore: 91,
      fhirResourceType: 'Appointment',
      metadata: {'status': 'booked', 'mode': 'In-Person'},
      createdAt: DateTime.now().subtract(const Duration(hours: 18)),
      badgeText: 'Today Appointment',
    ),
    SearchResultItem(
      id: 'EMG-7710',
      title: 'Ambulance SOS Dispatch AMB-108',
      subtitle: 'Cardiac Distress Alert • ETA 5 mins • Patient: Robert Chen',
      category: SearchCategory.emergencies,
      relevanceScore: 99,
      fhirResourceType: 'Encounter',
      metadata: {'priority': 'critical', 'lat': 37.7749, 'lng': -122.4194},
      createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
      badgeText: 'Active Emergency',
    ),
    SearchResultItem(
      id: 'AUDIT-4491',
      title: 'HIPAA EHR Access Log #4491',
      subtitle: 'User DOC-8801 accessed profile PADHE35100 • Granted',
      category: SearchCategory.auditLogs,
      relevanceScore: 82,
      fhirResourceType: 'AuditEvent',
      metadata: {'action': 'read', 'ip': '192.168.1.50'},
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      badgeText: 'Security Audit',
    ),
    SearchResultItem(
      id: 'RX-3301',
      title: 'Prescription Rx-3301',
      subtitle: 'Amlodipine 5mg OD + Metoprolol 25mg • Prescribed by Dr. John',
      category: SearchCategory.prescriptions,
      relevanceScore: 93,
      fhirResourceType: 'MedicationRequest',
      metadata: {'status': 'active', 'refillsRemaining': 3},
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      badgeText: 'Active Prescription',
    ),
  ];

  /// Unified Global Search
  static Future<SearchResponse> search(
    String query, {
    SearchFilter? filter,
    int limit = 20,
    int offset = 0,
  }) async {
    final sw = Stopwatch()..start();
    final q = query.trim().toLowerCase();

    var results = _masterDataset.where((item) {
      if (filter?.selectedCategory != null && item.category != filter!.selectedCategory) {
        return false;
      }
      if (filter?.fhirResourceType != null &&
          item.fhirResourceType.toLowerCase() != filter!.fhirResourceType!.toLowerCase()) {
        return false;
      }
      if (item.relevanceScore < (filter?.minRelevanceScore ?? 0)) {
        return false;
      }

      if (q.isEmpty) return true;

      final titleMatch = item.title.toLowerCase().contains(q);
      final subMatch = item.subtitle.toLowerCase().contains(q);
      final idMatch = item.id.toLowerCase().contains(q);
      final catMatch = item.category.name.toLowerCase().contains(q);

      return titleMatch || subMatch || idMatch || catMatch;
    }).toList();

    // Dynamically score relevance
    results = results.map((item) {
      int score = item.relevanceScore;
      if (q.isNotEmpty) {
        if (item.title.toLowerCase().startsWith(q) || item.id.toLowerCase() == q) {
          score += 20;
        } else if (item.title.toLowerCase().contains(q)) {
          score += 10;
        }
      }
      return SearchResultItem(
        id: item.id,
        title: item.title,
        subtitle: item.subtitle,
        category: item.category,
        relevanceScore: score.clamp(0, 100),
        fhirResourceType: item.fhirResourceType,
        metadata: item.metadata,
        createdAt: item.createdAt,
        badgeText: item.badgeText,
        imageUrl: item.imageUrl,
      );
    }).toList();

    results.sort((a, b) => b.relevanceScore.compareTo(a.relevanceScore));

    // Category breakdown count
    final Map<String, int> counts = {};
    for (var cat in SearchCategory.values) {
      counts[cat.name] = _masterDataset.where((i) => i.category == cat).length;
    }

    final suggestions = await getAutocompleteSuggestions(query);
    final paginated = results.skip(offset).take(limit).toList();
    sw.stop();

    return SearchResponse(
      query: query,
      totalResults: results.length,
      items: paginated,
      categoryCounts: counts,
      suggestions: suggestions,
      executionTimeMs: sw.elapsedMilliseconds,
    );
  }

  /// Autocomplete Suggestions Engine
  static Future<List<String>> getAutocompleteSuggestions(String query) async {
    final q = query.trim().toLowerCase();
    final allSuggestions = [
      'Robert Chen',
      'Sarah Miller',
      'Dr. John Doe',
      'Dr. Elena Rostova',
      'Amlodipine 5mg',
      'Fasting Blood Sugar Check',
      'Cardiology Consultation',
      'St. Jude General Hospital',
      'Ambulance SOS Dispatch',
      'Prescription Rx-3301',
      'HIPAA EHR Access Log',
    ];

    if (q.isEmpty) {
      return allSuggestions.take(5).toList();
    }
    return allSuggestions.where((s) => s.toLowerCase().contains(q)).take(5).toList();
  }

  /// Recent Searches Operations
  static Future<List<RecentSearchItem>> getRecentSearches(String userId) async {
    return List.unmodifiable(_inMemoryRecent);
  }

  static Future<void> addRecentSearch(String query, {SearchCategory? category}) async {
    if (query.trim().isEmpty) return;
    _inMemoryRecent.removeWhere((i) => i.query.toLowerCase() == query.trim().toLowerCase());
    _inMemoryRecent.insert(
      0,
      RecentSearchItem(query: query.trim(), timestamp: DateTime.now(), category: category),
    );
    if (_inMemoryRecent.length > 10) {
      _inMemoryRecent.removeLast();
    }
    debugPrint('GlobalSearchService: Added recent search "$query"');
  }

  static Future<void> clearRecentSearches() async {
    _inMemoryRecent.clear();
    debugPrint('GlobalSearchService: Cleared recent searches');
  }

  /// FHIR Search Integration
  static Future<Map<String, dynamic>> searchFhir(String query, {String? resourceType}) async {
    final response = await search(query, limit: 50);
    var items = response.items;
    if (resourceType != null && resourceType.isNotEmpty) {
      items = items.where((i) => i.fhirResourceType.toLowerCase() == resourceType.toLowerCase()).toList();
    }

    return {
      'resourceType': 'Bundle',
      'type': 'searchset',
      'total': items.length,
      'entry': items.map((item) => {
            'fullUrl': 'urn:uuid:${item.id}',
            'resource': {
              'resourceType': item.fhirResourceType,
              'id': item.id,
              'meta': {
                'lastUpdated': item.createdAt.toIso8601String(),
              },
              'text': {
                'status': 'generated',
                'div': '<div xmlns="http://www.w3.org/1999/xhtml"><b>${item.title}</b> - ${item.subtitle}</div>',
              },
              'identifier': [
                {
                  'system': 'urn:adihat:system:id',
                  'value': item.id,
                },
              ],
              'extension': [
                {
                  'url': 'http://adihat.org/fhir/StructureDefinition/relevanceScore',
                  'valueInteger': item.relevanceScore,
                },
              ],
              if (item.metadata != null) ...item.metadata!,
            },
            'search': {
              'mode': 'match',
              'score': item.relevanceScore / 100.0,
            },
          }).toList(),
    };
  }
}
