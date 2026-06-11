import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/university.dart';
import '../models/department.dart';
import '../models/room.dart';

final roomApiProvider = Provider((ref) => RoomApi());

class RoomApi {
  // TODO: 本番では dio.get(...) に差し替え

  Future<List<University>> fetchUniversities() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      University(id: 1, name: '慶應義塾大学'),
      University(id: 2, name: '早稲田大学'),
      University(id: 3, name: '東京大学'),
    ];
  }

  Future<List<Department>> fetchDepartments(int universityId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    const data = {
      1: [
        {'id': 1, 'name': '情報学部', 'university_id': 1},
        {'id': 2, 'name': '経済学部', 'university_id': 1},
        {'id': 3, 'name': '理工学部', 'university_id': 1},
      ],
      2: [
        {'id': 4, 'name': '政治経済学部', 'university_id': 2},
        {'id': 5, 'name': '理工学部', 'university_id': 2},
      ],
      3: [
        {'id': 6, 'name': '工学部', 'university_id': 3},
        {'id': 7, 'name': '理学部', 'university_id': 3},
      ],
    };
    return (data[universityId] ?? [])
        .map((e) => Department.fromJson(e))
        .toList();
  }

  Future<List<Room>> fetchRooms(int departmentId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [1, 2, 3, 4]
        .map((grade) => Room(
              id: departmentId * 10 + grade,
              name: '$grade年生の部屋',
              grade: grade,
              departmentId: departmentId,
            ))
        .toList();
  }
}