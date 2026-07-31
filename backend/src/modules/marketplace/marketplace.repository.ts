import { Injectable } from '@nestjs/common';
import { db } from '../../config/firebase.config';

@Injectable()
export class MarketplaceRepository {
  private get providersCol() {
    return db().collection('marketplace_providers');
  }

  private get bookingsCol() {
    return db().collection('marketplace_bookings');
  }

  private get reviewsCol() {
    return db().collection('marketplace_reviews');
  }

  async searchMarketplace(category?: string, query?: string) {
    const snapshot = await this.providersCol.get();
    let providers = [
      {
        providerId: 'PROV-101',
        category: 'hospital',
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
      },
      {
        providerId: 'PROV-102',
        category: 'doctor',
        name: 'Dr. Sarah Jenkins, MD',
        title: 'Senior Consultant Cardiologist & Electrophysiologist',
        specialty: 'Cardiology, Heart Failure, Arrhythmia',
        rating: 4.95,
        reviewCount: 310,
        location: 'Heart & Vascular Institute Suite 204',
        startingPrice: 150.0,
        imageUrl: 'https://storage.adihat.health/providers/doctor_sarah.png',
        isAvailableToday: true,
        availableSlots: ['10:00 AM', '11:00 AM', '03:00 PM'],
        badges: ['TOP RATED 2026', 'TELEMEDICINE READY'],
      },
      {
        providerId: 'PROV-103',
        category: 'lab',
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
      },
      {
        providerId: 'PROV-104',
        category: 'pharmacy',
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
      },
      {
        providerId: 'PROV-105',
        category: 'package',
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
      },
    ];

    if (!snapshot.empty) {
      providers = snapshot.docs.map((doc) => ({ providerId: doc.id, ...doc.data() as any }));
    }

    if (category && category.isNotEmpty) {
      providers = providers.filter((p) => p.category.toLowerCase() === category.toLowerCase());
    }

    if (query && query.isNotEmpty) {
      const q = query.toLowerCase();
      providers = providers.filter(
        (p) => p.name.toLowerCase().includes(q) || p.specialty.toLowerCase().includes(q) || p.title.toLowerCase().includes(q),
      );
    }

    return providers;
  }

  async matchAiProviders(symptoms: string) {
    return {
      matchId: `AI-MKT-${Date.now()}`,
      symptomsEntered: symptoms || 'Chest tightness and palpitation',
      suggestedCategory: 'doctor',
      confidenceScore: 0.96,
      aiMatchReason: 'Based on reported cardiac symptoms (chest tightness), Gemini AI recommends Senior Cardiologist consultation and 12-Lead ECG Screening.',
      matchedProviders: [
        {
          providerId: 'PROV-102',
          name: 'Dr. Sarah Jenkins, MD',
          specialty: 'Cardiology, Heart Failure, Arrhythmia',
          rating: 4.95,
          startingPrice: 150.0,
          nextSlot: 'Today 10:00 AM',
        },
        {
          providerId: 'PROV-103',
          name: 'ADIHAT Central Diagnostic Labs (ECG & Echocardiogram)',
          specialty: 'Cardiovascular Diagnostics',
          rating: 4.88,
          startingPrice: 80.0,
          nextSlot: 'Today 08:00 AM',
        },
      ],
    };
  }

  async getProviderDetails(providerId: string) {
    const doc = await this.providersCol.doc(providerId).get();
    if (!doc.exists) {
      return {
        providerId,
        category: 'doctor',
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
        reviews: [
          { reviewId: 'REV-01', patientName: 'Robert Chen', rating: 5, comment: 'Dr. Sarah Jenkins was exceptionally thorough and explained the ECG results clearly.', createdAt: '2026-07-28' },
          { reviewId: 'REV-02', patientName: 'Maria Garcia', rating: 5, comment: 'Fast consultation and instant digital prescription. Highly recommend!', createdAt: '2026-07-25' },
        ],
      };
    }
    return doc.data();
  }

  async bookService(bookingData: any) {
    const bookingId = `BKG-${Date.now()}`;
    const payload = {
      bookingId,
      providerId: bookingData.providerId || 'PROV-102',
      providerName: bookingData.providerName || 'Dr. Sarah Jenkins, MD',
      patientId: bookingData.patientId || 'PADHE35100',
      category: bookingData.category || 'doctor',
      slotTime: bookingData.slotTime || '10:00 AM Today',
      totalPrice: bookingData.totalPrice || 150.0,
      bookingStatus: 'CONFIRMED',
      createdAt: new Date().toISOString(),
    };

    await this.bookingsCol.doc(bookingId).set(payload);
    return payload;
  }

  async addReview(reviewData: any) {
    const reviewId = `REV-${Date.now()}`;
    const payload = {
      reviewId,
      providerId: reviewData.providerId || 'PROV-102',
      patientId: reviewData.patientId || 'PADHE35100',
      patientName: reviewData.patientName || 'Robert Chen',
      rating: reviewData.rating || 5,
      comment: reviewData.comment || 'Excellent healthcare service and seamless online booking experience.',
      createdAt: new Date().toISOString(),
    };

    await this.reviewsCol.doc(reviewId).set(payload);
    return payload;
  }

  async getPersonalizedRecommendations(patientId: string) {
    return [
      {
        providerId: 'PROV-105',
        category: 'package',
        name: 'Executive Full Body Health Screening Package',
        recommendationReason: 'Recommended annually for cardiovascular & metabolic risk prevention.',
        rating: 4.96,
        startingPrice: 1499.0,
      },
      {
        providerId: 'PROV-102',
        category: 'doctor',
        name: 'Dr. Sarah Jenkins, MD',
        recommendationReason: 'Top Cardiology Specialist matching your RPM telemetry history.',
        rating: 4.95,
        startingPrice: 150.0,
      },
    ];
  }

  async getMarketplaceAnalytics() {
    return {
      totalMarketplaceListings: 1450,
      dailyOnlineBookings: 840,
      aiMatchSuccessRatePercentage: 98.6,
      averageProviderRating: 4.92,
      totalVerifiedReviews: 24100,
    };
  }
}
