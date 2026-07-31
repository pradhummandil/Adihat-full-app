import 'series_model.dart';

class DicomStudyModel {
  final String studyInstanceUid;
  final String patientId; // PADHxxxxxx
  final String accessionNumber;
  final String studyDescription;
  final String modality;
  final String referringPhysician;
  final DateTime studyDate;
  final List<DicomSeriesModel> series;

  DicomStudyModel({
    required this.studyInstanceUid,
    required this.patientId,
    required this.accessionNumber,
    required this.studyDescription,
    required this.modality,
    required this.referringPhysician,
    required this.studyDate,
    this.series = const [],
  });

  Map<String, dynamic> toJson() => {
        'studyInstanceUid': studyInstanceUid,
        'patientId': patientId,
        'accessionNumber': accessionNumber,
        'studyDescription': studyDescription,
        'modality': modality,
        'referringPhysician': referringPhysician,
        'studyDate': studyDate.toIso8601String(),
        'series': series.map((e) => e.toJson()).toList(),
      };
}
