import 'instance_model.dart';

class DicomSeriesModel {
  final String seriesInstanceUid;
  final String studyInstanceUid;
  final String seriesDescription;
  final String modality; // CT, MRI, CR, US, PET
  final int numberOfInstances;
  final List<DicomInstanceModel> instances;

  DicomSeriesModel({
    required this.seriesInstanceUid,
    required this.studyInstanceUid,
    required this.seriesDescription,
    required this.modality,
    required this.numberOfInstances,
    this.instances = const [],
  });

  Map<String, dynamic> toJson() => {
        'seriesInstanceUid': seriesInstanceUid,
        'studyInstanceUid': studyInstanceUid,
        'seriesDescription': seriesDescription,
        'modality': modality,
        'numberOfInstances': numberOfInstances,
        'instances': instances.map((e) => e.toJson()).toList(),
      };
}
