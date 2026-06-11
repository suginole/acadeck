import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api/room_api.dart';
import '../models/university.dart';
import '../models/department.dart';
import '../models/room.dart';

final universitiesProvider = FutureProvider<List<University>>((ref) {
  return ref.watch(roomApiProvider).fetchUniversities();
});

final selectedUniversityProvider =
    NotifierProvider<SelectedUniversityNotifier, University?>(
        SelectedUniversityNotifier.new);

class SelectedUniversityNotifier extends Notifier<University?> {
  @override
  University? build() => null;

  void select(University? university) {
    state = university;
  }
}

final selectedDepartmentProvider =
    NotifierProvider<SelectedDepartmentNotifier, Department?>(
        SelectedDepartmentNotifier.new);

class SelectedDepartmentNotifier extends Notifier<Department?> {
  @override
  Department? build() => null;

  void select(Department? department) {
    state = department;
  }
}

final departmentsProvider = FutureProvider<List<Department>>((ref) {
  final uni = ref.watch(selectedUniversityProvider);
  if (uni == null) return Future.value([]);
  return ref.watch(roomApiProvider).fetchDepartments(uni.id);
});

final roomsProvider = FutureProvider<List<Room>>((ref) {
  final dept = ref.watch(selectedDepartmentProvider);
  if (dept == null) return Future.value([]);
  return ref.watch(roomApiProvider).fetchRooms(dept.id);
});