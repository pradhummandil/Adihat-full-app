/// ABHA Verification Status Enum
enum AbhaVerificationStatus {
  unverified,
  verified,
  active,
}

/// ABHA Digital Health Profile Model
class AbhaHealthProfile {
  final String abhaNumber; // 14-digit ABHA Number e.g. 14-9920-4581-3012
  final String abhaAddress; // e.g. robert.chen@abdm
  final String patientId;
  final String fullName;
  final String gender;
  final String dateOfBirth;
  final String mobileNumber;
  final AbhaVerificationStatus verificationStatus;
  final bool pmjayEligibility;
  final String pmjayCardNumber;
  final DateTime linkedAt;

  AbhaHealthProfile({
    required this.abhaNumber,
    required this.abhaAddress,
    required this.patientId,
    required this.fullName,
    required this.gender,
    required this.dateOfBirth,
    required this.mobileNumber,
    required this.verificationStatus,
    required this.pmjayEligibility,
    required this.pmjayCardNumber,
    required this.linkedAt,
  });

  Map<String, dynamic> toJson() => {
        'abhaNumber': abhaNumber,
        'abhaAddress': abhaAddress,
        'patientId': patientId,
        'fullName': fullName,
        'gender': gender,
        'dateOfBirth': dateOfBirth,
        'mobileNumber': mobileNumber,
        'verificationStatus': verificationStatus.name,
        'pmjayEligibility': pmjayEligibility,
        'pmjayCardNumber': pmjayCardNumber,
        'linkedAt': linkedAt.toIso8601String(),
      };
}

/// Universal Immunization Vaccination Record Model
class VaccinationRecord {
  final String vaccineRecordId;
  final String patientId;
  final String vaccineName;
  final int doseNumber;
  final int totalDoses;
  final String manufacturer;
  final String batchNumber;
  final String administeredBy;
  final String hospitalName;
  final String certificateQrUrl;
  final DateTime administeredAt;

  VaccinationRecord({
    required this.vaccineRecordId,
    required this.patientId,
    required this.vaccineName,
    required this.doseNumber,
    required this.totalDoses,
    required this.manufacturer,
    required this.batchNumber,
    required this.administeredBy,
    required this.hospitalName,
    required this.certificateQrUrl,
    required this.administeredAt,
  });

  Map<String, dynamic> toJson() => {
        'vaccineRecordId': vaccineRecordId,
        'patientId': patientId,
        'vaccineName': vaccineName,
        'doseNumber': doseNumber,
        'totalDoses': totalDoses,
        'manufacturer': manufacturer,
        'batchNumber': batchNumber,
        'administeredBy': administeredBy,
        'hospitalName': hospitalName,
        'certificateQrUrl': certificateQrUrl,
        'administeredAt': administeredAt.toIso8601String(),
      };
}

/// Public Health Surveillance Disease Report Model
class PublicHealthReport {
  final String reportId;
  final String diseaseName;
  final int caseCount;
  final String regionCode;
  final String severityLevel;
  final String reporterHospital;
  final DateTime reportedAt;

  PublicHealthReport({
    required this.reportId,
    required this.diseaseName,
    required this.caseCount,
    required this.regionCode,
    required this.severityLevel,
    required this.reporterHospital,
    required this.reportedAt,
  });

  Map<String, dynamic> toJson() => {
        'reportId': reportId,
        'diseaseName': diseaseName,
        'caseCount': caseCount,
        'regionCode': regionCode,
        'severityLevel': severityLevel,
        'reporterHospital': reporterHospital,
        'reportedAt': reportedAt.toIso8601String(),
      };
}

/// ABDM FHIR R4 Bundle Exchange Model
class AbdmFhirBundle {
  final String bundleId;
  final String patientId;
  final String fhirType;
  final int resourceCount;
  final String jsonPayload;
  final DateTime exportedAt;

  AbdmFhirBundle({
    required this.bundleId,
    required this.patientId,
    required this.fhirType,
    required this.resourceCount,
    required this.jsonPayload,
    required this.exportedAt,
  });

  Map<String, dynamic> toJson() => {
        'bundleId': bundleId,
        'patientId': patientId,
        'fhirType': fhirType,
        'resourceCount': resourceCount,
        'jsonPayload': jsonPayload,
        'exportedAt': exportedAt.toIso8601String(),
      };
}
