import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/note_service.dart';
import '../utils/constants.dart';
import '../utils/date_formatter.dart';

/// Screen for creating or editing a note
/// Features: auto-save on back, multiline content, no visible save button
class EditScreen extends StatefulWidget {
  final Note? note;

  const EditScreen({Key? key, this.note}) : super(key: key);

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  final NoteService _noteService = NoteService();
  late Note _currentNote;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  /// Initialize controllers based on create or edit mode
  void _initializeControllers() {
    if (widget.note != null) {
      // Edit existing note
      _currentNote = widget.note!;
      _titleController = TextEditingController(text: _currentNote.title);
      _contentController = TextEditingController(text: _currentNote.content);
      print('[EditScreen] Edit mode for note: ${_currentNote.id}');
    } else {
      // Create new note
      _currentNote = Note(
        title: '',
        content: '',
      );
      _titleController = TextEditingController();
      _contentController = TextEditingController();
      print('[EditScreen] Create mode - new note');
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  /// Auto-save note when exiting screen
  Future<void> _autoSave() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    // Don't save if both title and content are empty
    if (title.isEmpty && content.isEmpty) {
      print('[EditScreen] Not saving - both title and content empty');
      Navigator.pop(context, false);
      return;
    }

    setState(() => _isSaving = true);

    try {
      final updatedNote = _currentNote.copyWith(
        title: title,
        content: content,
        updatedAt: DateTime.now(),
      );

      await _noteService.saveNote(updatedNote);
      print('[EditScreen] Note saved successfully: ${updatedNote.id}');
      
      setState(() => _isSaving = false);
      Navigator.pop(context, true); // Signal that changes were made
    } catch (e) {
      setState(() => _isSaving = false);
      _showErrorSnackBar(AppStrings.errorSaving);
      print('[EditScreen] Error saving note: $e');
    }
  }

  /// Show error message
  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await _autoSave();
        return true;
      },
      child: Scaffold(
        appBar: _buildAppBar(),
        body: _buildBody(),
        backgroundColor: AppColors.white,
      ),
    );
  }

  /// Build app bar with back button
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () async {
          await _autoSave();
        },
      ),
      title: Text(
        widget.note == null ? 'Ghi chú mới' : 'Chỉnh sửa',
        style: const TextStyle(fontSize: 16),
      ),
      elevation: 0,
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.textPrimary,
      actions: [
        if (_isSaving)
          const Padding(
            padding: EdgeInsets.all(16),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor:
                    AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
          ),
      ],
    );
  }

  /// Build body with title and content fields
  Widget _buildBody() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleField(),
            const SizedBox(height: AppConstants.padding),
            _buildContentField(),
            const SizedBox(height: 24),
            _buildMetadata(),
          ],
        ),
      ),
    );
  }

  /// Build title input field
  Widget _buildTitleField() {
    return TextField(
      controller: _titleController,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      decoration: const InputDecoration(
        hintText: 'Ghi chú...',
        border: InputBorder.none,
        hintStyle: TextStyle(
          color: AppColors.textHint,
          fontSize: 24,
        ),
      ),
      maxLines: 1,
      textInputAction: TextInputAction.next,
    );
  }

  /// Build content input field
  Widget _buildContentField() {
    return TextField(
      controller: _contentController,
      style: const TextStyle(
        fontSize: 16,
        color: AppColors.textPrimary,
        height: 1.6,
      ),
      decoration: const InputDecoration(
        hintText: 'Nội dung...',
        border: InputBorder.none,
        hintStyle: TextStyle(
          color: AppColors.textHint,
          fontSize: 16,
        ),
      ),
      maxLines: null,
      minLines: 15,
      keyboardType: TextInputType.multiline,
    );
  }

  /// Build metadata display (timestamps)
  Widget _buildMetadata() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMetadataRow(
                label: 'Tạo:',
                value: DateFormatter.formatDateTime(_currentNote.createdAt),
              ),
              const SizedBox(height: 8),
              _buildMetadataRow(
                label: 'Sửa:',
                value: DateFormatter.formatDateTime(_currentNote.updatedAt),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Build metadata row
  Widget _buildMetadataRow({required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
