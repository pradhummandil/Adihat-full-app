import 'package:flutter/material.dart';
import 'search_models.dart';
import 'search_service.dart';

/// Global Search Modal / Widget Component
class GlobalSearchWidget extends StatefulWidget {
  final String? initialQuery;
  final Function(SearchResultItem)? onItemSelected;

  const GlobalSearchWidget({
    super.key,
    this.initialQuery,
    this.onItemSelected,
  });

  static Future<SearchResultItem?> showSearchModal(BuildContext context) {
    return showModalBottomSheet<SearchResultItem>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const GlobalSearchWidget(),
    );
  }

  @override
  State<GlobalSearchWidget> createState() => _GlobalSearchWidgetState();
}

class _GlobalSearchWidgetState extends State<GlobalSearchWidget> {
  final TextEditingController _queryController = TextEditingController();
  SearchCategory? _selectedCategory;
  SearchResponse? _searchResponse;
  List<RecentSearchItem> _recentSearches = [];
  List<String> _autocompleteSuggestions = [];
  bool _isLoading = false;
  bool _showFhirModal = false;
  Map<String, dynamic>? _fhirBundle;

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null) {
      _queryController.text = widget.initialQuery!;
    }
    _queryController.addListener(_onQueryChanged);
    _loadRecentSearches();
    _performSearch();
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  Future<void> _loadRecentSearches() async {
    final recent = await GlobalSearchService.getRecentSearches('PADHE35100');
    if (mounted) {
      setState(() => _recentSearches = recent);
    }
  }

  void _onQueryChanged() async {
    final q = _queryController.text;
    if (q.isNotEmpty) {
      final sug = await GlobalSearchService.getAutocompleteSuggestions(q);
      if (mounted) {
        setState(() => _autocompleteSuggestions = sug);
      }
    } else {
      if (mounted) {
        setState(() => _autocompleteSuggestions = []);
      }
    }
    _performSearch();
  }

  Future<void> _performSearch() async {
    setState(() => _isLoading = true);
    final q = _queryController.text;
    final res = await GlobalSearchService.search(
      q,
      filter: SearchFilter(selectedCategory: _selectedCategory),
    );
    if (mounted) {
      setState(() {
        _searchResponse = res;
        _isLoading = false;
      });
    }
  }

  void _executeSearch(String query) {
    _queryController.text = query;
    GlobalSearchService.addRecentSearch(query, category: _selectedCategory);
    _loadRecentSearches();
    _performSearch();
  }

  Future<void> _inspectFhir(String query) async {
    final bundle = await GlobalSearchService.searchFhir(query);
    if (mounted) {
      setState(() {
        _fhirBundle = bundle;
        _showFhirModal = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Container(
      height: mediaQuery.size.height * 0.88,
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFC),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Header handle
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12),

          // Search Input Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF005AC4).withValues(alpha: 0.3)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Color(0xFF005AC4)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _queryController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: 'Search patients, doctors, labs, medicines, FHIR...',
                        border: InputBorder.none,
                      ),
                      onSubmitted: (val) => _executeSearch(val),
                    ),
                  ),
                  if (_queryController.text.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                      onPressed: () {
                        _queryController.clear();
                        _performSearch();
                      },
                    ),
                  IconButton(
                    icon: const Icon(Icons.code, color: Color(0xFF005AC4)),
                    tooltip: 'Inspect FHIR R4 Bundle',
                    onPressed: () => _inspectFhir(_queryController.text),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Category Filters (9 Types)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildCategoryFilterChip('All Results', null),
                ...SearchCategory.values.map(
                  (cat) => _buildCategoryFilterChip(cat.displayName, cat),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Autocomplete / Suggestions bar if active
          if (_autocompleteSuggestions.isNotEmpty && _queryController.text.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              color: Colors.blue.shade50.withValues(alpha: 0.5),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome, size: 14, color: Color(0xFF005AC4)),
                    const SizedBox(width: 6),
                    const Text('Suggestions: ', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF005AC4))),
                    ..._autocompleteSuggestions.map((sug) => GestureDetector(
                          onTap: () => _executeSearch(sug),
                          child: Container(
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.blue.shade200),
                            ),
                            child: Text(sug, style: const TextStyle(fontSize: 11, color: Color(0xFF005AC4))),
                          ),
                        )),
                  ],
                ),
              ),
            ),

          // Recent Searches Bar
          if (_recentSearches.isNotEmpty && _queryController.text.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Recent Searches', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
                      GestureDetector(
                        onTap: () async {
                          await GlobalSearchService.clearRecentSearches();
                          _loadRecentSearches();
                        },
                        child: const Text('Clear All', style: TextStyle(fontSize: 11, color: Colors.red)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _recentSearches
                          .map((r) => GestureDetector(
                                onTap: () => _executeSearch(r.query),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 6),
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.history, size: 12, color: Colors.grey),
                                      const SizedBox(width: 4),
                                      Text(r.query, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
                                    ],
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),

          const Divider(height: 1),

          // Main Results List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFF005AC4)))
                : _showFhirModal && _fhirBundle != null
                    ? _buildFhirInspectionView()
                    : _searchResponse == null || _searchResponse!.items.isEmpty
                        ? const Center(
                            child: Text(
                              'No matching results found across the ecosystem.',
                              style: TextStyle(color: Colors.grey),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: _searchResponse!.items.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = _searchResponse!.items[index];
                              return _buildSearchResultTile(item);
                            },
                          ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterChip(String label, SearchCategory? cat) {
    final isSelected = _selectedCategory == cat;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedCategory = cat);
        _performSearch();
      },
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF005AC4) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF005AC4) : Colors.grey.shade300,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResultTile(SearchResultItem item) {
    Color iconColor;
    IconData iconData;

    switch (item.category) {
      case SearchCategory.patients:
        iconColor = Colors.blue;
        iconData = Icons.person;
        break;
      case SearchCategory.doctors:
        iconColor = Colors.indigo;
        iconData = Icons.medical_services;
        break;
      case SearchCategory.hospitals:
        iconColor = Colors.purple;
        iconData = Icons.local_hospital;
        break;
      case SearchCategory.labs:
        iconColor = Colors.amber.shade800;
        iconData = Icons.biotech;
        break;
      case SearchCategory.medicines:
        iconColor = Colors.teal;
        iconData = Icons.medication;
        break;
      case SearchCategory.appointments:
        iconColor = Colors.cyan;
        iconData = Icons.event;
        break;
      case SearchCategory.emergencies:
        iconColor = Colors.red;
        iconData = Icons.warning;
        break;
      case SearchCategory.auditLogs:
        iconColor = Colors.blueGrey;
        iconData = Icons.security;
        break;
      case SearchCategory.prescriptions:
        iconColor = Colors.green;
        iconData = Icons.description;
        break;
    }

    return GestureDetector(
      onTap: () {
        GlobalSearchService.addRecentSearch(item.title, category: item.category);
        if (widget.onItemSelected != null) {
          widget.onItemSelected!(item);
        } else {
          Navigator.pop(context, item);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: iconColor.withValues(alpha: 0.12),
              child: Icon(iconData, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1E293B)),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${item.relevanceScore}% Match',
                          style: TextStyle(color: Colors.green.shade800, fontSize: 9, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(item.subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: iconColor.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          item.category.displayName.toUpperCase(),
                          style: TextStyle(color: iconColor, fontSize: 9, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'FHIR: ${item.fhirResourceType}',
                        style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFhirInspectionView() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('FHIR R4 Bundle Result', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF005AC4))),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => setState(() => _showFhirModal = false),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                child: SelectableText(
                  _fhirBundle.toString(),
                  style: const TextStyle(fontFamily: 'monospace', color: Colors.greenAccent, fontSize: 11),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
