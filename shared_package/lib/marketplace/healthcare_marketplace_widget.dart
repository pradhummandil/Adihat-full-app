import 'package:flutter/material.dart';
import 'marketplace_models.dart';
import 'marketplace_platform_service.dart';

/// Full Interactive Healthcare Marketplace & Online Booking Console Widget
class HealthcareMarketplaceWidget extends StatefulWidget {
  final String patientId;

  const HealthcareMarketplaceWidget({
    super.key,
    this.patientId = 'PADHE35100',
  });

  @override
  State<HealthcareMarketplaceWidget> createState() => _HealthcareMarketplaceWidgetState();
}

class _HealthcareMarketplaceWidgetState extends State<HealthcareMarketplaceWidget> {
  MarketplaceCategory? _selectedCategory;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _symptomsController = TextEditingController();

  List<MarketplaceProviderItem> _providers = [];
  AiMarketplaceMatchResult? _aiMatchResult;
  bool _isLoading = true;
  bool _isAiMatching = false;

  @override
  void initState() {
    super.initState();
    _loadMarketplaceData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _symptomsController.dispose();
    super.dispose();
  }

  Future<void> _loadMarketplaceData() async {
    setState(() => _isLoading = true);
    final results = await MarketplacePlatformService.searchMarketplace(
      category: _selectedCategory,
      searchQuery: _searchController.text.trim(),
    );

    if (mounted) {
      setState(() {
        _providers = results;
        _isLoading = false;
      });
    }
  }

  Future<void> _runAiSymptomMatcher() async {
    if (_symptomsController.text.trim().isEmpty) return;
    setState(() => _isAiMatching = true);
    final match = await MarketplacePlatformService.matchAiProviders(_symptomsController.text.trim());

    if (mounted) {
      setState(() {
        _aiMatchResult = match;
        _isAiMatching = false;
      });
    }
  }

  void _showBookingModal(MarketplaceProviderItem provider) {
    String selectedSlot = provider.availableSlots.isNotEmpty ? provider.availableSlots.first : '10:00 AM Today';

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setModalState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Instant Online Booking', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(icon: const Icon(Icons.close, color: Colors.white54), onPressed: () => Navigator.pop(dialogCtx)),
                ],
              ),
              const Divider(color: Colors.white10),
              Text(provider.name, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 15)),
              Text(provider.title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 12),
              const Text('Select Available Time Slot:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: provider.availableSlots.map((slot) {
                  final isSelected = selectedSlot == slot;
                  return ChoiceChip(
                    label: Text(slot, style: TextStyle(fontSize: 11, color: isSelected ? Colors.black : Colors.white)),
                    selected: isSelected,
                    selectedColor: Colors.cyanAccent,
                    backgroundColor: Colors.white10,
                    onSelected: (val) => setModalState(() => selectedSlot = slot),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Price: \$${provider.startingPrice.toInt()}', style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 18)),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      final nav = Navigator.of(dialogCtx);

                      await MarketplacePlatformService.bookService(
                        providerId: provider.providerId,
                        providerName: provider.name,
                        patientId: widget.patientId,
                        category: provider.category,
                        slotTime: selectedSlot,
                        totalPrice: provider.startingPrice,
                      );

                      nav.pop();
                      messenger.showSnackBar(
                        SnackBar(content: Text('Booking confirmed for ${provider.name} at $selectedSlot!')),
                      );
                    },
                    child: const Text('Confirm & Book Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Healthcare Marketplace Desk', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadMarketplaceData,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search & Gemini AI Symptom Matcher Header
          Container(
            color: const Color(0xFF1E293B),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (val) => _loadMarketplaceData(),
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Search Doctors, Hospitals, Labs, Pharmacies, Packages...',
                    hintStyle: const TextStyle(color: Colors.white38),
                    prefixIcon: const Icon(Icons.search, color: Colors.cyanAccent),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear, color: Colors.white38),
                      onPressed: () {
                        _searchController.clear();
                        _loadMarketplaceData();
                      },
                    ),
                    filled: true,
                    fillColor: const Color(0xFF0F172A),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 12),
                // Category Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildCategoryFilterChip(null, 'All Services'),
                      _buildCategoryFilterChip(MarketplaceCategory.hospital, 'Hospitals'),
                      _buildCategoryFilterChip(MarketplaceCategory.doctor, 'Doctors'),
                      _buildCategoryFilterChip(MarketplaceCategory.lab, 'Labs & Radiology'),
                      _buildCategoryFilterChip(MarketplaceCategory.pharmacy, 'Pharmacies'),
                      _buildCategoryFilterChip(MarketplaceCategory.package, 'Health Packages'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Main Marketplace Content List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Gemini AI Symptom Matcher Card
                      _buildAiSymptomMatcherCard(),
                      const SizedBox(height: 16),

                      if (_aiMatchResult != null) ...[
                        _buildAiMatchResultsCard(_aiMatchResult!),
                        const SizedBox(height: 16),
                      ],

                      // Provider List Cards
                      const Text('Top Recommended Healthcare Providers', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 12),
                      ..._providers.map((p) => _buildProviderCard(p)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterChip(MarketplaceCategory? cat, String label) {
    final isSelected = _selectedCategory == cat;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedCategory = cat);
        _loadMarketplaceData();
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.cyanAccent : const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? Colors.cyanAccent : Colors.white24),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildAiSymptomMatcherCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.purpleAccent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.purpleAccent, size: 18),
              SizedBox(width: 6),
              Text('GEMINI AI SYMPTOM MATCHING', style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _symptomsController,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  decoration: const InputDecoration(
                    hintText: 'Describe symptoms (e.g. chest tightness, fever)...',
                    hintStyle: TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple.shade700),
                onPressed: _runAiSymptomMatcher,
                child: Text(_isAiMatching ? 'Matching...' : 'Match AI', style: const TextStyle(color: Colors.white, fontSize: 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAiMatchResultsCard(AiMarketplaceMatchResult match) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('AI RECOMMENDATION MATCH (${(match.confidenceScore * 100).toInt()}% Score)', style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 12)),
              IconButton(icon: const Icon(Icons.close, color: Colors.white54, size: 16), onPressed: () => setState(() => _aiMatchResult = null)),
            ],
          ),
          Text(match.aiMatchReason, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildProviderCard(MarketplaceProviderItem p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.blue.shade900,
                child: Icon(_getCategoryIcon(p.category), color: Colors.cyanAccent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(p.title, style: const TextStyle(color: Colors.white70, fontSize: 11)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 14),
                        const SizedBox(width: 4),
                        Text('${p.rating}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                        Text(' (${p.reviewCount} reviews)', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            children: p.badges.map((b) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: Colors.blue.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
              child: Text(b, style: const TextStyle(color: Colors.cyanAccent, fontSize: 9, fontWeight: FontWeight.bold)),
            )).toList(),
          ),
          const Divider(color: Colors.white10, height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Starting from \$${p.startingPrice.toInt()}', style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 16)),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
                onPressed: () => _showBookingModal(p),
                icon: const Icon(Icons.calendar_today, size: 14, color: Colors.white),
                label: const Text('Book Online', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(MarketplaceCategory cat) {
    switch (cat) {
      case MarketplaceCategory.hospital:
        return Icons.local_hospital;
      case MarketplaceCategory.doctor:
        return Icons.person;
      case MarketplaceCategory.lab:
        return Icons.biotech;
      case MarketplaceCategory.pharmacy:
        return Icons.local_pharmacy;
      case MarketplaceCategory.package:
        return Icons.card_giftcard;
    }
  }
}
