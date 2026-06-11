class University {
  final int id;
  final String name;

  const University({required this.id, required this.name});

  factory University.fromJson(Map<String, dynamic> json) =>
      University(id: json['id'] as int, name: json['name'] as String);
}