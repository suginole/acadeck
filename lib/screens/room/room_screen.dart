import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/file_provider.dart';
import '../widgets/file_card.dart';

class RoomScreen extends ConsumerWidget {
  final int roomId;
  const RoomScreen({super.key, required this.roomId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final files = ref.watch(filesProvider(roomId));

    return Scaffold(
      backgroundColor: const Color(0xFFF1EFE8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.go('/'),
        ),
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFF534AB7),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.bolt, color: Colors.white, size: 16),
            ),
            const SizedBox(width: 8),
            const Text(
              'Acadeck',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              label: Text(
                'ルーム #$roomId',
                style: const TextStyle(fontSize: 12),
              ),
              backgroundColor: const Color(0xFFEEEDFE),
              labelStyle: const TextStyle(color: Color(0xFF3C3489)),
              side: BorderSide.none,
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
      body: files.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('読み込みに失敗しました: $e'),
        ),
        data: (list) => list.isEmpty
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.folder_open, size: 48, color: Colors.black26),
                    SizedBox(height: 12),
                    Text('まだファイルがありません',
                        style: TextStyle(color: Colors.black45)),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (context, index) => FileCard(
                  file: list[index],
                  onDownload: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${list[index].fileName} をダウンロード'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  onReport: () {
                    // Step 5で報告ダイアログを実装
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('報告ダイアログ（Step 5で実装）'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/rooms/$roomId/upload'),
        backgroundColor: const Color(0xFF534AB7),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.upload_file),
        label: const Text('ファイルを投稿する'),
      ),
    );
  }
}