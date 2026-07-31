import { Injectable } from '@nestjs/common';

export enum SearchCategory {
  PATIENTS = 'patients',
  DOCTORS = 'doctors',
  HOSPITALS = 'hospitals',
  LABS = 'labs',
  MEDICINES = 'medicines',
  APPOINTMENTS = 'appointments',
  EMERGENCIES = 'emergencies',
  AUDIT_LOGS = 'auditLogs',
  PRESCRIPTIONS = 'prescriptions',
}

export interface SearchResultItem {
  id: string;
  title: string;
  subtitle: string;
  category: SearchCategory;
  relevanceScore: number;
  fhirResourceType: string;
  metadata?: Record<String, any>;
  createdAt: string;
  badgeText?: string;
  imageUrl?: string;
}

export interface SearchResponse {
  query: string;
  totalResults: number;
  items: SearchResultItem[];
  categoryCounts: Record<string, number>;
  suggestions: string[];
  executionTimeMs: number;
}

export interface RecentSearchItem {
  query: string;
  timestamp: string;
  category?: string;
}

@Injectable()
export class SearchService {
  private recentSearches: Map<string, RecentSearchItem[]> = new Map();

  private mockDatabase: SearchResultItem[] = [
    // Patients
    {
      id: 'PADHE35100',
      title: 'Robert Chen',
      subtitle: 'Patient ID: PADHE35100 • Male, 45 • Hypertension',
      category: SearchCategory.PATIENTS,
      relevanceScore: 98,
      fhirResourceType: 'Patient',
      metadata: { gender: 'male', dob: '1979-04-12', phone: '+15550192' },
      createdAt: '2026-07-28T10:00:00Z',
      badgeText: 'Active Patient',
    },
    {
      id: 'P-9410',
      title: 'Sarah Miller',
      subtitle: 'Patient ID: P-9410 • Female, 32 • Type 2 Diabetes',
      category: SearchCategory.PATIENTS,
      relevanceScore: 90,
      fhirResourceType: 'Patient',
      metadata: { gender: 'female', dob: '1992-11-05' },
      createdAt: '2026-07-27T08:30:00Z',
      badgeText: 'Active Patient',
    },

    // Doctors
    {
      id: 'DOC-8801',
      title: 'Dr. John Doe',
      subtitle: 'Cardiology Specialist • St. Jude Hospital',
      category: SearchCategory.DOCTORS,
      relevanceScore: 95,
      fhirResourceType: 'Practitioner',
      metadata: { specialty: 'Cardiology', license: 'MD-99120' },
      createdAt: '2026-06-15T09:00:00Z',
      badgeText: 'Cardiologist',
    },
    {
      id: 'DOC-4412',
      title: 'Dr. Elena Rostova',
      subtitle: 'Neurology Department Head • Metro Health',
      category: SearchCategory.DOCTORS,
      relevanceScore: 88,
      fhirResourceType: 'Practitioner',
      metadata: { specialty: 'Neurology', license: 'MD-44819' },
      createdAt: '2026-05-10T11:00:00Z',
      badgeText: 'Neurologist',
    },

    // Hospitals
    {
      id: 'HOSP-001',
      title: 'St. Jude General Hospital',
      subtitle: 'Tertiary Care Center • 500 Beds • 24/7 Emergency',
      category: SearchCategory.HOSPITALS,
      relevanceScore: 92,
      fhirResourceType: 'Organization',
      metadata: { address: '742 Evergreen Terrace', rating: 4.8 },
      createdAt: '2026-01-01T00:00:00Z',
      badgeText: 'Hospital',
    },

    // Labs
    {
      id: 'LAB-5821',
      title: 'Fasting Blood Sugar & Lipid Profile',
      subtitle: 'Lab Test #5821 • Patient: Robert Chen • Glucose: 112 mg/dL',
      category: SearchCategory.LABS,
      relevanceScore: 94,
      fhirResourceType: 'DiagnosticReport',
      metadata: { status: 'final', result: 'Slightly elevated glucose' },
      createdAt: '2026-07-30T08:30:00Z',
      badgeText: 'Completed Lab',
    },

    // Medicines
    {
      id: 'MED-1002',
      title: 'Amlodipine 5mg OD',
      subtitle: 'Calcium Channel Blocker • Oral Tablet • Stock: 1,400 units',
      category: SearchCategory.MEDICINES,
      relevanceScore: 96,
      fhirResourceType: 'Medication',
      metadata: { manufacturer: 'PharmaCore', dosageForm: 'Tablet' },
      createdAt: '2026-07-01T00:00:00Z',
      badgeText: 'Rx Medicine',
    },

    // Appointments
    {
      id: 'APP-9912',
      title: 'Cardiology Consultation',
      subtitle: 'Dr. John Doe with Robert Chen • Today at 06:30 PM',
      category: SearchCategory.APPOINTMENTS,
      relevanceScore: 91,
      fhirResourceType: 'Appointment',
      metadata: { status: 'booked', mode: 'In-Person' },
      createdAt: '2026-07-29T14:00:00Z',
      badgeText: 'Today Appointment',
    },

    // Emergency cases
    {
      id: 'EMG-7710',
      title: 'Ambulance SOS Dispatch AMB-108',
      subtitle: 'Cardiac Distress Alert • ETA 5 mins • Patient: Robert Chen',
      category: SearchCategory.EMERGENCIES,
      relevanceScore: 99,
      fhirResourceType: 'Encounter',
      metadata: { priority: 'critical', lat: 37.7749, lng: -122.4194 },
      createdAt: '2026-07-30T13:45:00Z',
      badgeText: 'Active Emergency',
    },

    // Audit logs
    {
      id: 'AUDIT-4491',
      title: 'HIPAA EHR Access Log #4491',
      subtitle: 'User DOC-8801 accessed profile PADHE35100 • Granted',
      category: SearchCategory.AUDIT_LOGS,
      relevanceScore: 82,
      fhirResourceType: 'AuditEvent',
      metadata: { action: 'read', ip: '192.168.1.50' },
      createdAt: '2026-07-30T12:00:00Z',
      badgeText: 'Security Audit',
    },

    // Prescriptions
    {
      id: 'RX-3301',
      title: 'Prescription Rx-3301',
      subtitle: 'Amlodipine 5mg OD + Metoprolol 25mg • Prescribed by Dr. John',
      category: SearchCategory.PRESCRIPTIONS,
      relevanceScore: 93,
      fhirResourceType: 'MedicationRequest',
      metadata: { status: 'active', refillsRemaining: 3 },
      createdAt: '2026-07-25T16:00:00Z',
      badgeText: 'Active Prescription',
    },
  ];

  async search(
    query: string,
    category?: string,
    limit: number = 20,
    offset: number = 0,
  ): Promise<SearchResponse> {
    const startTime = Date.now();
    const q = (query || '').trim().toLowerCase();

    let filtered = this.mockDatabase.filter((item) => {
      if (category && category !== 'all' && item.category !== category) {
        return false;
      }
      if (!q) return true;

      const titleMatch = item.title.toLowerCase().includes(q);
      const subMatch = item.subtitle.toLowerCase().includes(q);
      const idMatch = item.id.toLowerCase().includes(q);

      return titleMatch || subMatch || idMatch;
    });

    // Compute dynamic relevance scores
    filtered = filtered.map((item) => {
      let score = item.relevanceScore;
      if (q) {
        if (item.title.toLowerCase().startsWith(q) || item.id.toLowerCase() === q) {
          score += 20;
        } else if (item.title.toLowerCase().includes(q)) {
          score += 10;
        }
      }
      return { ...item, relevanceScore: Math.min(score, 100) };
    });

    // Sort by relevance score descending
    filtered.sort((a, b) => b.relevanceScore - a.relevanceScore);

    // Compute category distribution
    const categoryCounts: Record<string, number> = {};
    Object.values(SearchCategory).forEach((cat) => {
      categoryCounts[cat] = this.mockDatabase.filter(
        (i) => i.category === cat && (!q || i.title.toLowerCase().includes(q) || i.subtitle.toLowerCase().includes(q) || i.id.toLowerCase().includes(q)),
      ).length;
    });

    // Suggestions engine
    const suggestions = this.generateSuggestions(q);

    const paginated = filtered.slice(offset, offset + limit);
    const executionTimeMs = Date.now() - startTime;

    return {
      query: query || '',
      totalResults: filtered.length,
      items: paginated,
      categoryCounts,
      suggestions,
      executionTimeMs,
    };
  }

  async autocomplete(query: string): Promise<string[]> {
    return this.generateSuggestions((query || '').trim().toLowerCase());
  }

  private generateSuggestions(q: string): string[] {
    const baseSuggestions = [
      'Robert Chen',
      'Dr. John Doe',
      'Amlodipine 5mg',
      'Fasting Blood Sugar Check',
      'Cardiology Consultation',
      'St. Jude General Hospital',
      'Ambulance SOS Dispatch',
      'Prescription Rx-3301',
      'HIPAA EHR Access Log',
    ];

    if (!q) return baseSuggestions.slice(0, 5);
    return baseSuggestions
      .filter((s) => s.toLowerCase().includes(q))
      .slice(0, 5);
  }

  async getRecentSearches(userId: string): Promise<RecentSearchItem[]> {
    return this.recentSearches.get(userId) || [
      { query: 'Robert Chen', timestamp: new Date(Date.now() - 3600000).toISOString(), category: 'patients' },
      { query: 'Amlodipine 5mg', timestamp: new Date(Date.now() - 7200000).toISOString(), category: 'medicines' },
      { query: 'Dr. John Doe', timestamp: new Date(Date.now() - 86400000).toISOString(), category: 'doctors' },
    ];
  }

  async addRecentSearch(userId: string, query: string, category?: string): Promise<RecentSearchItem[]> {
    const list = await this.getRecentSearches(userId);
    const filtered = list.filter((i) => i.query.toLowerCase() !== query.toLowerCase());
    const newItem: RecentSearchItem = {
      query,
      timestamp: new Date().toISOString(),
      category,
    };
    const updated = [newItem, ...filtered].slice(0, 10);
    this.recentSearches.set(userId, updated);
    return updated;
  }

  async clearRecentSearches(userId: string): Promise<boolean> {
    this.recentSearches.set(userId, []);
    return true;
  }

  async searchFhir(query: string, resourceType?: string): Promise<any> {
    const searchRes = await this.search(query, undefined, 50, 0);
    let items = searchRes.items;
    if (resourceType) {
      items = items.filter((i) => i.fhirResourceType.toLowerCase() === resourceType.toLowerCase());
    }

    return {
      resourceType: 'Bundle',
      type: 'searchset',
      total: items.length,
      entry: items.map((item) => ({
        fullUrl: `urn:uuid:${item.id}`,
        resource: {
          resourceType: item.fhirResourceType,
          id: item.id,
          meta: {
            lastUpdated: item.createdAt,
          },
          text: {
            status: 'generated',
            div: `<div xmlns="http://www.w3.org/1999/xhtml"><b>${item.title}</b> - ${item.subtitle}</div>`,
          },
          identifier: [
            {
              system: 'urn:adihat:system:id',
              value: item.id,
            },
          ],
          extension: [
            {
              url: 'http://adihat.org/fhir/StructureDefinition/relevanceScore',
              valueInteger: item.relevanceScore,
            },
          ],
          ...item.metadata,
        },
        search: {
          mode: 'match',
          score: item.relevanceScore / 100,
        },
      })),
    };
  }
}
