import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/university.dart';
import '../../models/department.dart';
import '../../models/room.dart';
import '../../providers/room_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedUni = ref.watch(selectedUniversityProvider);
    final selectedDept = ref.watch(selectedDepartmentProvider);

    final universities = ref.watch(universitiesProvider);
    final departments = ref.watch(departmentsProvider);
    final rooms = ref.watch(roomsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF1EFE8),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            margin: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ロゴ
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFF534AB7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.bolt,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Acadeck',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.5,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '大学・学部・学年を選んで部屋へ入る',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 28),

                  // 大学セレクト
                  _label('大学'),
                  universities.when(
                    data: (list) => _dropdown<University>(
                      items: list,
                      value: selectedUni,
                      hint: '大学を選択',
                      label: (u) => u.name,
                      onChanged: (u) {
                        ref.read(selectedUniversityProvider.notifier).state = u;
                        ref.read(selectedDepartmentProvider.notifier).state =
                            null;
                      },
                    ),
                    loading: () => _loadingField(),
                    error: (e, _) => _errorField('取得失敗'),
                  ),
                  const SizedBox(height: 16),

                  // 学部セレクト
                  _label('学部'),
                  departments.when(
                    data: (list) => _dropdown<Department>(
                      items: list,
                      value: selectedDept,
                      hint: selectedUni == null ? '大学を先に選択' : '学部を選択',
                      label: (d) => d.name,
                      enabled: selectedUni != null && list.isNotEmpty,
                      onChanged: (d) {
                        ref.read(selectedDepartmentProvider.notifier).state = d;
                      },
                    ),
                    loading: () => _loadingField(),
                    error: (e, _) => _errorField('取得失敗'),
                  ),
                  const SizedBox(height: 16),

                  // 学年セレクト（部屋選択）
                  _label('学年'),
                  rooms.when(
                    data: (list) => _dropdown<Room>(
                      items: list,
                      value: null,
                      hint: selectedDept == null ? '学部を先に選択' : '学年を選択',
                      label: (r) => r.name,
                      enabled: selectedDept != null && list.isNotEmpty,
                      onChanged: (r) {
                        if (r != null) context.go('/rooms/${r.id}');
                      },
                    ),
                    loading: () => _loadingField(),
                    error: (e, _) => _errorField('取得失敗'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
      );

  Widget _loadingField() => const LinearProgressIndicator();

  Widget _errorField(String msg) =>
      Text(msg, style: const TextStyle(color: Colors.red, fontSize: 13));

  Widget _dropdown<T>({
    required List<T> items,
    required T? value,
    required String hint,
    required String Function(T) label,
    required void Function(T?) onChanged,
    bool enabled = true,
  }) =>
      DropdownButtonFormField<T>(
        value: value,
        hint: Text(hint, style: const TextStyle(fontSize: 14)),
        isExpanded: true,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          filled: !enabled,
          fillColor: enabled ? null : Colors.grey.shade100,
        ),
        items: enabled
            ? items
                .map((e) => DropdownMenuItem<T>(
                      value: e,
                      child: Text(label(e),
                          style: const TextStyle(fontSize: 14)),
                    ))
                .toList()
            : [],
        onChanged: enabled ? onChanged : null,
      );
}