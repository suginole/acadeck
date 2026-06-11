import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/file.dart';

final fileApiProvider = Provider((ref) => FileApi());

class FileApi {
  // TODO: 本番では dio.get('/rooms/$roomId/files/') に差し替え
  Future<List<FileModel>> fetchFiles(int roomId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      FileModel(
        id: 1,
        title: '線形代数ノート第3回',
        subject: '線形代数学',
        comment: '試験範囲まとめ。行列の固有値あたりが重要です',
        fileName: 'linear_algebra_03.pdf',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      FileModel(
        id: 2,
        title: '統計学レポート',
        subject: '統計学',
        comment: '',
        fileName: 'stats_report.docx',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      FileModel(
        id: 3,
        title: 'プログラミング課題2',
        subject: 'プログラミング基礎',
        comment: 'Pythonでのソート実装。コメント多めにしました',
        fileName: 'prog_hw2.zip',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      FileModel(
        id: 4,
        title: '微積の過去問2023',
        subject: '微分積分学',
        comment: '去年の期末。解答付き',
        fileName: 'calculus_2023.pdf',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }
}
