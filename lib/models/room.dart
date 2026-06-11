class Room {
  final int id;
  final String name;
  final int grade;
  final int departmentId;

  const Room({
    required this.id,
    required this.name,
    required this.grade,
    required this.departmentId,
  });

  factory Room.fromJson(Map<String, dynamic> json) => Room(
        id: json['id'] as int,
        name: json['name'] as String,
        grade: json['grade'] as int,
        departmentId: json['department_id'] as int,
      );
}