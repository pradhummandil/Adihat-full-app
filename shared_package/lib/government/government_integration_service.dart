import 'package:flutter/foundation.dart';
import 'government_models.dart';

/// Government Healthcare Platform Integration Core Service (ABDM, ABHA, PM-JAY, CoWIN Vaccination)
class GovernmentIntegrationPlatformService {
  static Future<AbhaHealthProfile> getAbhaProfile(String patientId) async {
    return AbhaHealthProfile(
      abhaNumber: '14-9920-4581-3012',
      abhaAddress: 'robert.chen@abdm',
      patientId: patientId,
      fullName: 'Robert Chen',
      gender: 'MALE',
      dateOfBirth: '14/08/1981',
      mobileNumber: '+91 98765 43210',
      verificationStatus: AbhaVerificationStatus.verified,
      pmjayEligibility: true,
      pmjayCardNumber: 'PMJAY-9900-1122-3344',
      linkedAt: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  static Future<List<VaccinationRecord>> getPatientVaccinations(String patientId) async {
    return [
      VaccinationRecord(
        vaccineRecordId: 'VAC-1001',
        patientId: patientId,
        vaccineName: 'COVID-19 Spikevax mRNA Booster',
        doseNumber: 3,
        totalDoses: 3,
        manufacturer: 'Universal Immunization Programme',
        batchNumber: 'COV-8812B',
        administeredBy: 'Dr. Sarah Jenkins',
        hospitalName: 'ADIHAT Central Hospital',
        certificateQrUrl: 'https://storage.adihat.health/certificates/VAC-1001.pdf',
        administeredAt: DateTime.now().subtract(const Duration(days: 120)),
      ),
      VaccinationRecord(
        vaccineRecordId: 'VAC-1002',
        patientId: patientId,
        vaccineName: 'Influenza Quadrivalent Annual Vaccine',
        doseNumber: 1,
        totalDoses: 1,
        manufacturer: 'Sanofi Pasteur',
        batchNumber: 'INF-4401',
        administeredBy: 'Dr. John Doe',
        hospitalName: 'ADIHAT Central Hospital',
        certificateQrUrl: 'https://storage.adihat.health/certificates/VAC-1002.pdf',
        administeredAt: DateTime.now().subtract(const Duration(days: 210)),
      ),
    ];
  }

  static Future<PublicHealthReport> submitPublicHealthReport({
    required String diseaseName,
    required int caseCount,
    required String regionCode,
  }) async {
    final report = PublicHealthReport(
      reportId: 'PUB-${DateTime.now().millisecondsSinceEpoch}',
      diseaseName: diseaseName,
      caseCount: caseCount,
      regionCode: regionCode,
      severityLevel: 'SURVEILLANCE_ALERT',
      reporterHospital: 'ADIHAT Central Hospital',
      reportedAt: DateTime.now(),
    );

    debugPrint('GovernmentIntegrationPlatformService: Submitted disease report ${report.reportId}');
    return report;
  }

  static Future<AbdmFhirBundle> generateAbdmFhirBundle(String patientId) async {
    return AbdmFhirBundle(
      bundleId: 'ABDM-BUNDLE-${DateTime.now().millisecondsSinceEpoch}',
      patientId: patientId,
      fhirType: 'FHIR R4 Bundle Document',
      resourceCount: 4,
      jsonPayload: '''{
  "resourceType": "Bundle",
  "type": "document",
  "entry": [
    { "resourceType": "Patient", "id": "$patientId", "name": "Robert Chen" },
    { "resourceType": "Immunization", "id": "VAC-1001", "status": "completed" }
  ]
}''',
      exportedAt: DateTime.now(),
    );
  }
}
