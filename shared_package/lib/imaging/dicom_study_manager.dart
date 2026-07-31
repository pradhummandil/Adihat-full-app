import 'package:flutter/foundation.dart';
import 'study_model.dart';
import 'series_model.dart';
import 'instance_model.dart';

class DicomStudyMetadata {
  final String studyInstanceUid;
  final String seriesInstanceUid;
  final String sopInstanceUid;
  final String patientId; // Patient UID
  final String modality;
  final DateTime studyDate;
  final String institutionName;
  final String radiologistName;
  final String bodyPartExamined;

  DicomStudyMetadata({
    required this.studyInstanceUid,
    required this.seriesInstanceUid,
    required this.sopInstanceUid,
    required this.patientId,
    required this.modality,
    required this.studyDate,
    required this.institutionName,
    required this.radiologistName,
    required this.bodyPartExamined,
  });

  Map<String, dynamic> toJson() => {
        'studyInstanceUid': studyInstanceUid,
        'seriesInstanceUid': seriesInstanceUid,
        'sopInstanceUid': sopInstanceUid,
        'patientId': patientId,
        'modality': modality,
        'studyDate': studyDate.toIso8601String(),
        'institutionName': institutionName,
        'radiologistName': radiologistName,
        'bodyPartExamined': bodyPartExamined,
      };
}

class DicomStudyManager {
  static Future<DicomStudyModel> parseAndRegisterDicomStudy({
    required String studyInstanceUid,
    required String patientId,
    required String modality,
    required String bodyPart,
    required String institution,
    required String radiologist,
  }) async {
    debugPrint('DicomStudyManager: Registering DICOM Study Metadata $studyInstanceUid for $patientId');

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final seriesId = '1.2.840.113619.2.55.3.SERIES_$nowMs';
    final instanceId = '1.2.840.113619.2.55.3.SOP_$nowMs';

    final instance = DicomInstanceModel(
      sopInstanceUid: instanceId,
      seriesInstanceUid: seriesId,
      instanceNumber: 1,
      imageUrl: 'https://pacs.adihat.health/wado/instance/$instanceId',
    );

    final series = DicomSeriesModel(
      seriesInstanceUid: seriesId,
      studyInstanceUid: studyInstanceUid,
      seriesDescription: '$modality $bodyPart Axial Scan',
      modality: modality,
      numberOfInstances: 1,
      instances: [instance],
    );

    return DicomStudyModel(
      studyInstanceUid: studyInstanceUid,
      patientId: patientId,
      accessionNumber: 'ACC-$nowMs',
      studyDescription: '$modality $bodyPart Study ($institution)',
      modality: modality,
      referringPhysician: radiologist,
      studyDate: DateTime.now(),
      series: [series],
    );
  }
}
