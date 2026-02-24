import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';
import '../utils/constants.dart';

/// Service class for managing notes with SharedPreferences
/// Handles all CRUD operations and data persistence
class NoteService {
  static final NoteService _instance = NoteService._internal();
  late SharedPreferences _prefs;
  List<Note> _notesCache = [];
  bool _isInitialized = false;

  /// Factory constructor for singleton pattern
  factory NoteService() {
    return _instance;
  }

  /// Private constructor for singleton
  NoteService._internal();

  /// Initialize the service and load notes from storage
  /// Must be called before other methods
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      _prefs = await SharedPreferences.getInstance();
      await _loadFromStorage();
      _isInitialized = true;
      print('[NoteService] Initialized successfully');
    } catch (e) {
      print('[NoteService] Error during initialization: $e');
      _notesCache = [];
      _isInitialized = true;
    }
  }

  /// Load all notes from SharedPreferences
  /// Decodes JSON and creates Note objects
  Future<void> _loadFromStorage() async {
    try {
      final jsonString =
          _prefs.getString(AppConstants.notesStorageKey) ?? '[]';
      final jsonList = jsonDecode(jsonString) as List;
      _notesCache = jsonList
          .map((json) => Note.fromJson(json as Map<String, dynamic>))
          .toList();
      
      // Sort by updatedAt (newest first)
      _notesCache.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      
      print('[NoteService] Loaded ${_notesCache.length} notes from storage');
    } catch (e) {
      print('[NoteService] Error decoding notes: $e');
      _notesCache = [];
    }
  }

  /// Get all notes from cache
  /// Ensures service is initialized first
  Future<List<Note>> getAllNotes() async {
    if (!_isInitialized) {
      await initialize();
    }
    return List.from(_notesCache);
  }

  /// Get a single note by ID
  /// Returns null if note not found
  Future<Note?> getNoteById(String id) async {
    if (!_isInitialized) {
      await initialize();
    }
    try {
      return _notesCache.firstWhere((note) => note.id == id);
    } catch (e) {
      print('[NoteService] Note with id $id not found');
      return null;
    }
  }

  /// Save note (create new or update existing)
  /// Automatically handles timestamp updates
  Future<void> saveNote(Note note) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      // Remove existing note with same ID
      _notesCache.removeWhere((n) => n.id == note.id);

      // Insert at beginning (newest first)
      _notesCache.insert(0, note);

      // Persist to storage
      await _persistToStorage();
      print('[NoteService] Note saved: ${note.id}');
    } catch (e) {
      print('[NoteService] Error saving note: $e');
      rethrow;
    }
  }

  /// Delete note by ID
  /// Removes from cache and updates storage
  Future<void> deleteNote(String noteId) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      _notesCache.removeWhere((note) => note.id == noteId);
      await _persistToStorage();
      print('[NoteService] Note deleted: $noteId');
    } catch (e) {
      print('[NoteService] Error deleting note: $e');
      rethrow;
    }
  }

  /// Search notes by query string
  /// Searches in title and content (case-insensitive)
  Future<List<Note>> searchNotes(String query) async {
    if (!_isInitialized) {
      await initialize();
    }

    if (query.isEmpty) {
      return List.from(_notesCache);
    }

    final lowerQuery = query.toLowerCase();
    final results = _notesCache
        .where((note) =>
            note.title.toLowerCase().contains(lowerQuery) ||
            note.content.toLowerCase().contains(lowerQuery))
        .toList();
    
    print('[NoteService] Search for "$query" found ${results.length} results');
    return results;
  }

  /// Get total count of notes
  Future<int> getNotesCount() async {
    if (!_isInitialized) {
      await initialize();
    }
    return _notesCache.length;
  }

  /// Persist notes to SharedPreferences
  /// Encodes entire list to JSON string
  Future<void> _persistToStorage() async {
    try {
      final jsonList = _notesCache.map((note) => note.toJson()).toList();
      final jsonString = jsonEncode(jsonList);
      await _prefs.setString(AppConstants.notesStorageKey, jsonString);
      print('[NoteService] Notes persisted to storage');
    } catch (e) {
      print('[NoteService] Error persisting to storage: $e');
      rethrow;
    }
  }

  /// Clear all notes from storage
  /// Use with caution - mainly for testing
  Future<void> clearAll() async {
    try {
      await _prefs.remove(AppConstants.notesStorageKey);
      _notesCache = [];
      print('[NoteService] All notes cleared');
    } catch (e) {
      print('[NoteService] Error clearing notes: $e');
      rethrow;
    }
  }

  /// Reset service state
  /// Useful for app restart or testing
  void reset() {
    _notesCache = [];
    _isInitialized = false;
    print('[NoteService] Service reset');
  }

  /// Get notes count for analytics
  int get notesCount => _notesCache.length;

  /// Check if service is initialized
  bool get isInitialized => _isInitialized;

  /// Get cache for testing purposes
  List<Note> get cacheForTesting => List.from(_notesCache);
}
