import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import '../../api/file_api.dart';

const _allowedExtensions = ['pdf', 'docx', 'pptx', 'jpg', 'png'];

class UploadScreen extends ConsumerStatefulWidget {
  final int roomId;
  const UploadScreen({super.key, required this.roomId});

  @override
  ConsumerState<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends ConsumerState<UploadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subjectController = TextEditingController();
  final _commentController = TextEditingController();

  PlatformFile? _pickedFile;
  double? _progress;
  bool _isUploading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    _commentController.dispose();
    super.dispose();
  }

Future<void> _pickFile() async {
  final result = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: _allowedExtensions,
  );
  if (result != null) {
    setState(() => _pickedFile = result.files.first);
  }
}

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_pickedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('ファイルを選択してください')),
      );
      return;
    }

    setState(() {
      _isUploading = true;
      _progress = 0;
    });

    try {
      await ref.read(fileApiProvider).uploadFile(
        roomId: widget.roomId,
        title: _titleController.text.trim(),
        subject: _subjectController.text.trim(),
        comment: _commentController.text.trim(),
        file: _pickedFile!,
        onProgress: (p) => setState(() => _progress = p),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('アップロード完了しました'),
          backgroundColor: Color(0xFF1D9E75),
        ),
      );
      context.go('/rooms/${widget.roomId}');
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('エラー: $e')),
      );
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1EFE8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed:
              _isUploading ? null : () => context.go('/rooms/${widget.roomId}'),
        ),
        title: const Text(
          'ファイルを投稿する',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _card(children: [
                    _fieldLabel('タイトル', required: true),
                    TextFormField(
                      controller: _titleController,
                      decoration: _inputDecoration('例: 線形代数ノート第3回'),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'タイトルは必須です' : null,
                    ),
                    const SizedBox(height: 16),
                    _fieldLabel('科目名'),
                    TextFormField(
                      controller: _subjectController,
                      decoration: _inputDecoration('例: 線形代数学'),
                    ),
                    const SizedBox(height: 16),
                    _fieldLabel('一言コメント'),
                    TextFormField(
                      controller: _commentController,
                      decoration: _inputDecoration('例: 試験範囲まとめ'),
                      maxLines: 3,
                    ),
                  ]),
                  const SizedBox(height: 12),
                  _card(children: [
                    _fieldLabel('ファイル', required: true),
                    const SizedBox(height: 4),
                    Text(
                      '対応形式: ${_allowedExtensions.join(', ')} / 最大 50MB',
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black45),
                    ),
                    const SizedBox(height: 12),
                    _pickedFile == null
                        ? OutlinedButton.icon(
                            onPressed: _isUploading ? null : _pickFile,
                            icon: const Icon(Icons.attach_file, size: 18),
                            label: const Text('ファイルを選択'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF534AB7),
                              side: const BorderSide(color: Color(0xFF534AB7)),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 12),
                            ),
                          )
                        : _fileChip(),
                  ]),
                  const SizedBox(height: 20),
                  if (_progress != null) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('アップロード中...',
                            style: TextStyle(fontSize: 13)),
                        Text('${((_progress ?? 0) * 100).toInt()}%',
                            style: const TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: _progress,
                        minHeight: 6,
                        backgroundColor: const Color(0xFFEEEDFE),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF534AB7)),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                  FilledButton(
                    onPressed: _isUploading ? null : _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF534AB7),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: _isUploading
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('投稿する',
                            style: TextStyle(fontSize: 15)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _card({required List<Widget> children}) => Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      );

  Widget _fieldLabel(String text, {bool required = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(
          children: [
            Text(text,
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w500)),
            if (required)
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text('*',
                    style: TextStyle(color: Color(0xFFE24B4A), fontSize: 13)),
              ),
          ],
        ),
      );

  InputDecoration _inputDecoration(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 14, color: Colors.black38),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.black12),
        ),
      );

  Widget _fileChip() => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFEEEDFE),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.insert_drive_file,
                color: Color(0xFF534AB7), size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _pickedFile!.name,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w500,
                        color: Color(0xFF3C3489)),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    _formatSize(_pickedFile!.size),
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF534AB7)),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, size: 18, color: Color(0xFF534AB7)),
              onPressed: () => setState(() => _pickedFile = null),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      );

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}