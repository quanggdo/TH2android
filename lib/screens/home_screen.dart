import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_service.dart';
import '../utils/constants.dart';
import 'edit_screen.dart';
import 'widgets/empty_state_widget.dart';
import 'widgets/note_card.dart';
import 'widgets/search_bar.dart' as custom_search;

/// Main home screen showing list of notes
/// Features: search, grid display, delete with swipe, create new note
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NoteService _noteService = NoteService();
  List<Note> _allNotes = [];
  List<Note> _filteredNotes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  /// Load notes from service
  Future<void> _loadNotes() async {
    setState(() => _isLoading = true);

    try {
      final notes = await _noteService.getAllNotes();
      setState(() {
        _allNotes = notes;
        _filteredNotes = notes;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showErrorSnackBar(AppStrings.errorLoading);
    }
  }

  /// Filter notes based on search query
  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredNotes = _allNotes;
      } else {
        final lowerQuery = query.toLowerCase();
        _filteredNotes = _allNotes
            .where((note) =>
                note.title.toLowerCase().contains(lowerQuery) ||
                note.content.toLowerCase().contains(lowerQuery))
            .toList();
      }
    });
  }

  /// Delete note
  Future<void> _deleteNote(String noteId) async {
    try {
      await _noteService.deleteNote(noteId);

      setState(() {
        _allNotes.removeWhere((n) => n.id == noteId);
        _filteredNotes.removeWhere((n) => n.id == noteId);
      });

      _showSuccessSnackBar(AppStrings.noteDeletedMessage);
    } catch (e) {
      _showErrorSnackBar(AppStrings.errorDeleting);
    }
  }

  /// Navigate to edit screen
  Future<void> _navigateToEditScreen({Note? note}) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EditScreen(note: note),
      ),
    );

    if (result == true) {
      await _loadNotes();
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: _buildAppBar(),
        body: _buildBody(),
        floatingActionButton: _buildFAB(),
        backgroundColor: AppColors.background,
      );

  PreferredSizeWidget _buildAppBar() => AppBar(
        title: const Text(
          '${AppStrings.appTitle} - ${AppStrings.studentNameHint} - ${AppStrings.studentIdHint}',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        elevation: 0,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      );

  Widget _buildBody() => Column(
        children: [
          custom_search.SearchBar(
            onChanged: _onSearchChanged,
            onClear: () => _onSearchChanged(''),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _buildNoteList(),
          ),
        ],
      );

  Widget _buildNoteList() {
    if (_filteredNotes.isEmpty) {
      return EmptyStateWidget(
        onFabPressed: _navigateToEditScreen,
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 0.5,
        crossAxisSpacing: 0,
        childAspectRatio: 0.5,
      ),
      itemCount: _filteredNotes.length,
      itemBuilder: (context, index) {
        final note = _filteredNotes[index];

        return NoteCard(
          note: note,
          onTap: () => _navigateToEditScreen(note: note),
          onDelete: () => _deleteNote(note.id), // ✅ FIXED
        );
      },
    );
  }

  Widget _buildFAB() => FloatingActionButton(
        onPressed: _navigateToEditScreen,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded),
      );
}