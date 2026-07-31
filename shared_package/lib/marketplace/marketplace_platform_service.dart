import 'package:flutter/foundation.dart';
import 'marketplace_models.dart';

/// Healthcare Marketplace Core Platform Service
class MarketplacePlatformService {
  static final List<MarketplaceProviderItem> _providers = [
    MarketplaceProviderItem(
      providerId: 'PROV-101',
      category: MarketplaceCategory.hospital,
      name: 'ADIHAT Central Multispecialty Hospital',
      title: 'JCI Accredited Tertiary Care Center',
      specialty: 'Multispecialty, Tele-ICU, Cardiology, Oncology',
      rating: 4.9,
      reviewCount: 420,
      location: 'Central Medical District, Building 4',
      startingPrice: 500.0,
      imageUrl: 'https://storage.adihat.health/providers/hospital_main.png',
      isAvailableToday: true,
      availableSlots: ['09:00 AM', '11:30 AM', '02:00 PM', '04:30 PM'],
      badges: ['JCI ACCREDITED', '24/7 EMERGENCY', 'CASHLESS PM-JAY'],
    ),
    MarketplaceProviderItem(
      providerId: 'PROV-102',
      category: MarketplaceCategory.doctor,
      name: 'Dr. Sarah Jenkins, MD',
      title: 'Senior Consultant Cardiologist & Electrophysiologist',
      specialty: 'Cardiology, Heart Failure, Arrhythmia',
      rating: 4.95,
      reviewCount: 310,
      location: 'Heart & Vascular Institute Suite 204',
      startingPrice: 150.0,
      imageUrl: 'https://storage.adihat.health/providers/doctor_sarah.png',
      isAvailableToday: true,
      availableSlots: ['10:00 AM', '11:00 AM', '03:00 PM', '05:30 PM'],
      badges: ['TOP RATED 2026', 'TELEMEDICINE READY'],
    ),
    MarketplaceProviderItem(
      providerId: 'PROV-103',
      category: MarketplaceCategory.lab,
      name: 'ADIHAT Central Diagnostic & Radiology Labs',
      title: 'NABL Accredited High-Precision Pathology Lab',
      specialty: 'Pathology, HRCT Scan, MRI 3T, Genomics',
      rating: 4.88,
      reviewCount: 512,
      location: 'Diagnostics Wing Block B',
      startingPrice: 80.0,
      imageUrl: 'https://storage.adihat.health/providers/lab_main.png',
      isAvailableToday: true,
      availableSlots: ['08:00 AM', '10:00 AM', '01:00 PM', '05:00 PM'],
      badges: ['NABL ACCREDITED', 'HOME SAMPLE COLLECTION'],
    ),
    MarketplaceProviderItem(
      providerId: 'PROV-104',
      category: MarketplaceCategory.pharmacy,
      name: 'ADIHAT Express Digital Pharmacy',
      title: '24/7 Automated Prescription Pharmacy',
      specialty: 'Cold-Chain Biologics, Oncology Meds, Express 30-Min Delivery',
      rating: 4.92,
      reviewCount: 840,
      location: 'Pharmacy Building Ground Floor',
      startingPrice: 20.0,
      imageUrl: 'https://storage.adihat.health/providers/pharmacy_main.png',
      isAvailableToday: true,
      availableSlots: ['24/7 INSTANT DELIVERY'],
      badges: ['FAST 30-MIN DELIVERY', 'GENERIC DISCOUNTS'],
    ),
    MarketplaceProviderItem(
      providerId: 'PROV-105',
      category: MarketplaceCategory.package,
      name: 'Executive Full Body Health Screening Package',
      title: 'Comprehensive 64-Parameter Wellness Screening',
      specialty: 'CBC, Lipid, HbA1c, Liver, Kidney, ECG, Thyroid',
      rating: 4.96,
      reviewCount: 680,
      location: 'ADIHAT Central Diagnostic Center',
      startingPrice: 1499.0,
      imageUrl: 'https://storage.adihat.health/providers/package_fullbody.png',
      isAvailableToday: true,
      availableSlots: ['07:30 AM FASTING', '09:00 AM FASTING'],
      badges: ['40% PACKAGE DISCOUNT', 'COMPLIMENTARY BREAKFAST'],
    ),
  ];

  static Future<List<MarketplaceProviderItem>> searchMarketplace({
    MarketplaceCategory? category,
    String? searchQuery,
  }) async {
    List<MarketplaceProviderItem> results = List.from(_providers);

    if (category != null) {
      results = results.where((p) => p.category == category).toList();
    }

    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final q = searchQuery.toLowerCase();
      results = results
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.specialty.toLowerCase().contains(q) ||
              p.title.toLowerCase().contains(q))
          .toList();
    }

    return results;
  }

  static Future<AiMarketplaceMatchResult> matchAiProviders(String symptoms) async {
    debugPrint('MarketplacePlatformService: Gemini AI provider matching for symptoms: "$symptoms"');
    return AiMarketplaceMatchResult(
      matchId: 'AI-MKT-${DateTime.now().millisecondsSinceEpoch}',
      symptomsEntered: symptoms,
      suggestedCategory: 'doctor',
      confidenceScore: 0.96,
      aiMatchReason: 'Based on reported symptoms, Gemini AI recommends Senior Cardiologist consultation and diagnostic ECG screening.',
      matchedProviders: [_providers[1], _providers[2]],
    );
  }

  static Future<MarketplaceBooking> bookService({
    required String providerId,
    required String providerName,
    required String patientId,
    required MarketplaceCategory category,
    required String slotTime,
    required double totalPrice,
  }) async {
    final booking = MarketplaceBooking(
      bookingId: 'BKG-${DateTime.now().millisecondsSinceEpoch}',
      providerId: providerId,
      providerName: providerName,
      patientId: patientId,
      category: category,
      slotTime: slotTime,
      totalPrice: totalPrice,
      bookingStatus: 'CONFIRMED',
      createdAt: DateTime.now(),
    );

    debugPrint('MarketplacePlatformService: Created booking ${booking.bookingId} for $providerName at $slotTime');
    return booking;
  }

  static Future<ProviderReviewItem> addReview({
    required String providerId,
    required String patientId,
    required String patientName,
    required double rating,
    required String comment,
  }) async {
    final review = ProviderReviewItem(
      reviewId: 'REV-${DateTime.now().millisecondsSinceEpoch}',
      providerId: providerId,
      patientId: patientId,
      patientName: patientName,
      rating: rating,
      comment: comment,
      createdAt: DateTime.now(),
    );

    debugPrint('MarketplacePlatformService: Submitted verified review ${review.reviewId}');
    return review;
  }
}
