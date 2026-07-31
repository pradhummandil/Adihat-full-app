class SharedAttachmentModel {
  final String attachmentId;
  final String fileName;
  final String fileUrl;
  final String mimeType;
  final int fileSizeBytes;

  SharedAttachmentModel({
    required this.attachmentId,
    required this.fileName,
    required this.fileUrl,
    required this.mimeType,
    required this.fileSizeBytes,
  });

  Map<String, dynamic> toJson() => {
        'attachmentId': attachmentId,
        'fileName': fileName,
        'fileUrl': fileUrl,
        'mimeType': mimeType,
        'fileSizeBytes': fileSizeBytes,
      };

  factory SharedAttachmentModel.fromJson(Map<String, dynamic> json) => SharedAttachmentModel(
        attachmentId: json['attachmentId'] ?? '',
        fileName: json['fileName'] ?? '',
        fileUrl: json['fileUrl'] ?? '',
        mimeType: json['mimeType'] ?? 'application/octet-stream',
        fileSizeBytes: json['fileSizeBytes'] ?? 0,
      );
}
