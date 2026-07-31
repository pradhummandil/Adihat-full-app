class DicomInstanceModel {
  final String sopInstanceUid;
  final String seriesInstanceUid;
  final int instanceNumber;
  final String imageUrl; // DICOM WADO-RS / PNG preview URL
  final Map<String, dynamic> dicomHeaderTags;

  DicomInstanceModel({
    required this.sopInstanceUid,
    required this.seriesInstanceUid,
    required this.instanceNumber,
    required this.imageUrl,
    this.dicomHeaderTags = const {},
  });

  Map<String, dynamic> toJson() => {
        'sopInstanceUid': sopInstanceUid,
        'seriesInstanceUid': seriesInstanceUid,
        'instanceNumber': instanceNumber,
        'imageUrl': imageUrl,
        'dicomHeaderTags': dicomHeaderTags,
      };
}
