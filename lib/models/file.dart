class FileModel {
  final int id;
  final String title;
  final String subject;
  final String comment;
  final String fileName;
  final DateTime createdAt;

  const FileModel({
    required this.id,
    required this.title,
    required this.subject,
    required this.comment,
    required this.fileName,
    required this.createdAt,
  });

  factory FileModel.fromJson(Map<String, dynamic> json) => FileModel(
        id: json['id'] as int,
        title: json['title'] as String,
        subject: json['subject'] as String,
        comment: json['comment'] as String? ?? '',
        fileName: json['file_name'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
      );
}