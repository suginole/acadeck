class Department {
  final int id;
  final String name;
  final int universityId;

  const Department({
    required this.id,
    required this.name,
    required this.universityId,
  });

  factory Department.fromJson(Map<String, dynamic> json) => Department(
        id: json['id'] as int,
        name: json['name'] as String,
        universityId: json['university_id'] as int,
      );
}