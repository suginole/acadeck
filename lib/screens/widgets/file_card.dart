import 'package:flutter/material.dart';
import '../../models/file.dart';

class FileCard extends StatelessWidget {
  final FileModel file;
  final VoidCallback? onDownload;
  final VoidCallback? onReport;

  const FileCard({
    super.key,
    required this.file,
    this.onDownload,
    this.onReport,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _fileIcon(file.fileName),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        file.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        file.subject,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF534AB7),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                _dateLabel(file.createdAt),
              ],
            ),
            if (file.comment.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                file.comment,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
            ],
            const SizedBox(height: 12),
            const Divider(height: 1, thickness: 0.5),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  file.fileName,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black38,
                    fontFamily: 'monospace',
                  ),
                ),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: onDownload,
                      icon: const Icon(Icons.download, size: 16),
                      label: const Text('DL', style: TextStyle(fontSize: 12)),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF534AB7),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                    const SizedBox(width: 4),
                    TextButton.icon(
                      onPressed: onReport,
                      icon: const Icon(Icons.flag_outlined, size: 16),
                      label:
                          const Text('報告', style: TextStyle(fontSize: 12)),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.black38,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _fileIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    final (icon, color) = switch (ext) {
      'pdf' => (Icons.picture_as_pdf, const Color(0xFFE24B4A)),
      'docx' || 'doc' => (Icons.description, const Color(0xFF185FA5)),
      'pptx' || 'ppt' => (Icons.slideshow, const Color(0xFFD85A30)),
      'jpg' || 'png' => (Icons.image, const Color(0xFF1D9E75)),
      _ => (Icons.insert_drive_file, Colors.black38),
    };
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _dateLabel(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    final label = switch (diff) {
      Duration d when d.inHours < 24 => '${d.inHours}時間前',
      Duration d when d.inDays < 7 => '${d.inDays}日前',
      _ => '${dt.month}/${dt.day}',
    };
    return Text(
      label,
      style: const TextStyle(fontSize: 12, color: Colors.black38),
    );
  }
}