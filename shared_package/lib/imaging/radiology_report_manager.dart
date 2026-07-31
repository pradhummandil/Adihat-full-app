import 'package:flutter/foundation.dart';

class DetailedRadiologyReport {
  final String reportId;
  final String studyInstanceUid;
  final String patientId;
  final String radiologistId;
  final String radiologistName;
  final String findings;
  final String impression;
  final String recommendation;
  final String clinicalNotes;
  final String verificationStatus; // draft, preliminary, final, verified
  final bool isCriticalFindings;
  final String? radiologistSignatureHash;
  final int version;
  final DateTime reportDate;

  DetailedRadiologyReport({
    required this.reportId,
    required this.studyInstanceUid,
    required this.patientId,
    required this.radiologistId,
    required this.radiologistName,
    required this.findings,
    required this.impression,
    required this.recommendation,
    required this.clinicalNotes,
    this.verificationStatus = 'verified',
    this.isCriticalFindings = false,
    this.radiologistSignatureHash,
    this.version = 1,
    required this.reportDate,
  });

  Map<String, dynamic> toJson() => {
        'reportId': reportId,
        'studyInstanceUid': studyInstanceUid,
        'patientId': patientId,
        'radiologistId': radiologistId,
        'radiologistName': radiologistName,
        'findings': findings,
        'impression': impression,
        'recommendation': recommendation,
        'clinicalNotes': clinicalNotes,
        'verificationStatus': verificationStatus,
        'isCriticalFindings': isCriticalFindings,
        'radiologistSignatureHash': radiologistSignatureHash,
        'version': version,
        'reportDate': reportDate.toIso8601String(),
      };
}

class RadiologyReportManager {
  static final List<DetailedRadiologyReport> _reportVersions = [];

  static Future<DetailedRadiologyReport> saveRadiologyReport(DetailedRadiologyReport report) async {
    _reportVersions.add(report);
    debugPrint('RadiologyReportManager: Saved Radiology Report ${report.reportId} (v${report.version}) for Study ${report.studyInstanceUid}');
    return report;
  }

  static List<DetailedRadiologyReport> getReportVersionHistory(String studyInstanceUid) {
    return _reportVersions.where((r) => r.studyInstanceUid == studyInstanceUid).toList();
  }
}
