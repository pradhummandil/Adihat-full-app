import { Injectable } from '@nestjs/common';
import { db } from '../../config/firebase.config';

@Injectable()
export class PopulationRepository {
  private get metricsCol() {
    return db().collection('population_metrics');
  }

  private get cohortsCol() {
    return db().collection('cohorts');
  }

  private get registriesCol() {
    return db().collection('disease_registries');
  }

  private get indicatorsCol() {
    return db().collection('health_indicators');
  }

  async getDashboardMetrics() {
    return {
      totalMonitoredPatients: 48500,
      highRiskCohortCount: 4210,
      averageReadmissionRate: 0.042,
      preventiveCareComplianceRate: 0.884,
      diseaseRegistriesActiveCount: 14,
      abdmFhirMeasureExportsToday: 540,
    };
  }

  async getCohorts() {
    const snapshot = await this.cohortsCol.get();
    if (snapshot.empty) {
      return [
        { cohortId: 'CHT-01', cohortName: 'Type 2 Diabetics (HbA1c > 8%)', criteriaDescription: 'ICD E11 & HbA1c > 8%', totalPatientCount: 1420, riskCategory: 'HIGH', createdAt: new Date().toISOString() },
        { cohortId: 'CHT-02', cohortName: 'Uncontrolled Hypertensive Seniors', criteriaDescription: 'ICD I10 & BP > 140/90', totalPatientCount: 2840, riskCategory: 'MODERATE', createdAt: new Date().toISOString() },
      ];
    }
    return snapshot.docs.map((doc) => doc.data());
  }

  async createCohort(cohortData: any) {
    const cohortId = cohortData.cohortId || `CHT-${Date.now()}`;
    const payload = {
      cohortId,
      cohortName: cohortData.cohortName || 'Custom Risk Cohort',
      criteriaDescription: cohortData.criteriaDescription || 'Automated Population Filter',
      totalPatientCount: cohortData.totalPatientCount || 100,
      riskCategory: cohortData.riskCategory || 'MODERATE',
      createdAt: new Date().toISOString(),
    };

    await this.cohortsCol.doc(cohortId).set(payload);
    return payload;
  }

  async getPatientRiskScore(patientId: string) {
    return {
      riskId: `RSK-${Date.now()}`,
      patientId: patientId || 'PADHE35100',
      overallRiskScore: 0.38,
      readmissionRisk: 0.12,
      chronicComplicationRisk: 0.42,
      riskTier: 'MODERATE',
      evaluatedAt: new Date().toISOString(),
    };
  }

  async getPopulationAnalytics() {
    return {
      epidemiologicalSurveillanceStatus: 'ACTIVE_MONITORING',
      activeOutbreakAlertsCount: 2,
      nationalAbdmReportingCompliance: '100_PERCENT_COMPLIANT',
    };
  }

  async getDiseaseHeatmaps() {
    return [
      { pointId: 'HEAT-01', region: 'North District Zone 4', diseaseName: 'Dengue Fever', intensity: 0.88, latitude: 28.6139, longitude: 77.2090, casesCount: 342, riskLevel: 'HIGH' },
      { pointId: 'HEAT-02', region: 'Central Urban Metro', diseaseName: 'Type 2 Diabetes', intensity: 0.74, latitude: 19.0760, longitude: 72.8777, casesCount: 1240, riskLevel: 'MODERATE' },
      { pointId: 'HEAT-03', region: 'Eastern Coastal Belt', diseaseName: 'Malaria Vector Surge', intensity: 0.92, latitude: 13.0827, longitude: 80.2707, casesCount: 512, riskLevel: 'CRITICAL' },
      { pointId: 'HEAT-04', region: 'Western Industrial Hub', diseaseName: 'Hypertension', intensity: 0.65, latitude: 23.0225, longitude: 72.5714, casesCount: 980, riskLevel: 'MODERATE' },
    ];
  }

  async getRiskClusters() {
    return [
      { clusterId: 'CLS-01', clusterName: 'Geriatric Cardiac Risk Group', primaryCondition: 'Coronary Artery Disease & HTN', patientCount: 1840, avgRiskScore: 84.5, region: 'Metropolitan Area' },
      { clusterId: 'CLS-02', clusterName: 'Pediatric Asthma Cluster', primaryCondition: 'Bronchial Asthma & Allergies', patientCount: 620, avgRiskScore: 68.2, region: 'Northern Suburbs' },
      { clusterId: 'CLS-03', clusterName: 'Diabetic Nephropathy Pre-ESRD', primaryCondition: 'CKD Stage 3 & Diabetes', patientCount: 950, avgRiskScore: 91.0, region: 'Eastern Healthcare Zone' },
    ];
  }

  async getVaccinationStats() {
    return {
      totalVaccinated: 44820,
      coveragePercentage: 92.4,
      vaccineBreakdown: {
        'COVID-19 Booster': 42100,
        'Influenza Quadrivalent': 31400,
        'Hepatitis B': 44000,
        'HPV Vaccine': 18900,
        'Polio Booster': 44800,
        'Pneumococcal PCV13': 22500,
      },
    };
  }

  async getDemographicsAnalytics() {
    return {
      ageBrackets: {
        '0-17 Years': { count: 8200, percentage: 16.9, highRiskCount: 310 },
        '18-35 Years': { count: 14500, percentage: 29.9, highRiskCount: 920 },
        '36-50 Years': { count: 13200, percentage: 27.2, highRiskCount: 1540 },
        '51-65 Years': { count: 8600, percentage: 17.7, highRiskCount: 2890 },
        '65+ Years': { count: 4000, percentage: 8.3, highRiskCount: 2540 },
      },
      genderBreakdown: {
        Male: { count: 24100, percentage: 49.7, avgRiskScore: 42.1 },
        Female: { count: 23900, percentage: 49.3, avgRiskScore: 39.8 },
        Other: { count: 500, percentage: 1.0, avgRiskScore: 40.5 },
      },
    };
  }

  async getRegionalReports() {
    return [
      { regionName: 'North Zone', stateCode: 'NZ-01', monitoredPopulation: 14200, activeCases: 412, hospitalizationRate: 0.038, riskLevel: 'MODERATE' },
      { regionName: 'South Belt', stateCode: 'SB-02', monitoredPopulation: 16800, activeCases: 290, hospitalizationRate: 0.024, riskLevel: 'LOW' },
      { regionName: 'East Coast', stateCode: 'EC-03', monitoredPopulation: 9500, activeCases: 680, hospitalizationRate: 0.065, riskLevel: 'HIGH' },
      { regionName: 'West Region', stateCode: 'WR-04', monitoredPopulation: 8000, activeCases: 190, hospitalizationRate: 0.021, riskLevel: 'LOW' },
    ];
  }

  async getPredictiveOutbreakAlerts() {
    return [
      {
        alertId: 'OUT-991',
        diseaseName: 'Dengue Virus Serotype 2',
        predictedRegion: 'North District Zone 4',
        outbreakProbability: 88.5,
        forecastedPeakDate: '2026-08-15',
        severity: 'HIGH',
        recommendedAction: 'Vector control spraying, emergency bed expansion in Z4 clinics, vector surveillance.',
      },
      {
        alertId: 'OUT-992',
        diseaseName: 'Seasonal Influenza A (H3N2)',
        predictedRegion: 'Eastern Coastal Belt',
        outbreakProbability: 74.2,
        forecastedPeakDate: '2026-08-28',
        severity: 'MODERATE',
        recommendedAction: 'Vaccination drive for seniors 65+, stock oseltamivir in regional pharmacies.',
      },
    ];
  }
}
