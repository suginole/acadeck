import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api/file_api.dart';
import '../models/file.dart';

final filesProvider =
    FutureProvider.family<List<FileModel>, int>((ref, roomId) {
  return ref.watch(fileApiProvider).fetchFiles(roomId);
});
