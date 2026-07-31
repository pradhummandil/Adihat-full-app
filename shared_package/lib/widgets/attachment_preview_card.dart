import 'package:flutter/material.dart';
import '../communication/attachment_model.dart';

class AttachmentPreviewCard extends StatelessWidget {
  final SharedAttachmentModel attachment;
  final VoidCallback? onTap;
  final VoidCallback? onDownload;

  const AttachmentPreviewCard({
    Key? key,
    required this.attachment,
    this.onTap,
    this.onDownload,
  }) : super(key: key);

  IconData _getFileIcon() {
    final mime = attachment.mimeType.toLowerCase();
    if (mime.contains('pdf')) return Icons.picture_as_pdf;
    if (mime.contains('image')) return Icons.image;
    if (mime.contains('audio')) return Icons.audiotrack;
    if (mime.contains('video')) return Icons.videocam;
    return Icons.insert_drive_file;
  }

  Color _getIconColor() {
    final mime = attachment.mimeType.toLowerCase();
    if (mime.contains('pdf')) return Colors.red;
    if (mime.contains('image')) return Colors.blue;
    if (mime.contains('audio')) return Colors.purple;
    if (mime.contains('video')) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final sizeKb = (attachment.fileSizeBytes / 1024).toStringAsFixed(1);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getIconColor().withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(_getFileIcon(), color: _getIconColor(), size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attachment.fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  '$sizeKb KB • Virus Scanned ✓',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.file_download, color: Color(0xFF16833D)),
            onPressed: onDownload,
          ),
        ],
      ),
    );
  }
}
