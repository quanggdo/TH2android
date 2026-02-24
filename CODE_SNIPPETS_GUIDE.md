# 💻 SMART NOTE - Code Snippets & Implementation Guidelines

**Version:** 1.0  
**Date:** 24/02/2026  
**Status:** Ready for Development

---

## 📑 TABLE OF CONTENTS

1. [Setup & Configuration](#1-setup--configuration)
2. [Model Implementation](#2-model-implementation)
3. [Service Layer Implementation](#3-service-layer-implementation)
4. [UI Components Implementation](#4-ui-components-implementation)
5. [Navigation setup](#5-navigation-setup)
6. [Best Practices & Conventions](#6-best-practices--conventions)
7. [Testing Examples](#7-testing-examples)
8. [Troubleshooting Guide](#8-troubleshooting-guide)

---

## 1. SETUP & CONFIGURATION

### 1.1 pubspec.yaml Dependencies

```yaml
name: smart_note_app
description: A Flutter note-taking app with offline storage
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  
  # Local Storage
  shared_preferences: ^2.0.15
  
  # Date/Time Utilities
  intl: ^0.19.0
  
  # UUID Generation
  uuid: ^4.0.0
  
  # Swipe to Delete
  flutter_slidable: ^3.0.0
  
  # Grid Layout (Masonry)
  flutter_staggered_grid_view: ^0.7.0
  
  # Animations (Optional)
  lottie: ^2.4.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  
  flutter_linter: ^3.0.0

flutter:
  uses-material-design: true

  # Uncomment and add assets
  # assets:
  #   - assets/images/
  #   - assets/animations/
```

### 1.2 main.dart - App Entry Point

```dart
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Pre-initialize services if needed
  // await NoteService().initialize();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Note',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
```

### 1.3 constants.dart - App Configuration

```dart
class AppConstants {
  // SharedPreferences Keys
  static const String notesStorageKey = 'notes_list';
  
  // UI Constants
  static const double cardBorderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const double padding = 16.0;
  
  // Text Constants
  static const int maxTitleLength = 100;
  static const int maxContentLength = 10000;
  static const int previewContentLines = 3;
  
  // Animation Durations
  static const Duration navigationDuration = Duration(milliseconds: 300);
  static const Duration animationDuration = Duration(milliseconds: 500);
}

class AppStrings {
  static const String appTitle = 'Smart Note';
  static const String searchHint = 'Tìm ghi chú...';
  static const String emptyStateTitle = 'Bạn chưa có ghi chú nào';
  static const String emptyStateSubtitle = 'Hãy tạo mới nhé!';
  static const String deleteConfirmation = 'Bạn có chắc chắn muốn xóa ghi chú này không?';
  static const String cancelButton = 'Hủy';
  static const String deleteButton = 'Xóa';
  static const String noteDeletedMessage = 'Ghi chú đã được xóa';
  static const String errorMessage = 'Đã xảy ra lỗi';
}

class AppColors {
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color accent = Color(0xFFFF4081);
  static const Color background = Color(0xFFFAFAFA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFBDBDBD);
  static const Color error = Color(0xFFF44336);
  static const Color success = Color(0xFF4CAF50);
}
```

---

## 2. MODEL IMPLEMENTATION

### 2.1 Complete Note Model

```dart
import 'package:uuid/uuid.dart';

class Note {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? colorTag;
  final bool isArchived;

  Note({
    String? id,
    required this.title,
    required this.content,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.colorTag,
    this.isArchived = false,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  // JSON Serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'colorTag': colorTag,
      'isArchived': isArchived,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'] as String? ?? const Uuid().v4(),
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : DateTime.now(),
      colorTag: json['colorTag'] as String?,
      isArchived: json['isArchived'] as bool? ?? false,
    );
  }

  // CopyWith for immutability
  Note copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? colorTag,
    bool? isArchived,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      colorTag: colorTag ?? this.colorTag,
      isArchived: isArchived ?? this.isArchived,
    );
  }

  @override
  String toString() => 'Note(id: $id, title: $title)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Note &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
```

---

## 3. SERVICE LAYER IMPLEMENTATION

### 3.1 NoteService - Complete Implementation

```dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';
import '../utils/constants.dart';

class NoteService {
  static final NoteService _instance = NoteService._internal();
  late SharedPreferences _prefs;
  List<Note> _notesCache = [];
  bool _isInitialized = false;

  factory NoteService() {
    return _instance;
  }

  NoteService._internal();

  // Initialize service and load from storage
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      _prefs = await SharedPreferences.getInstance();
      await _loadFromStorage();
      _isInitialized = true;
    } catch (e) {
      print('Error initializing NoteService: $e');
      _notesCache = [];
      _isInitialized = true;
    }
  }

  // Load all notes from SharedPreferences
  Future<void> _loadFromStorage() async {
    final jsonString = _prefs.getString(AppConstants.notesStorageKey) ?? '[]';

    try {
      final jsonList = jsonDecode(jsonString) as List;
      _notesCache = jsonList
          .map((json) => Note.fromJson(json as Map<String, dynamic>))
          .toList();
      // Sort by updatedAt (newest first)
      _notesCache.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    } catch (e) {
      print('Error decoding notes: $e');
      _notesCache = [];
    }
  }

  // Get all notes
  Future<List<Note>> getAllNotes() async {
    if (!_isInitialized) {
      await initialize();
    }
    return List.from(_notesCache);
  }

  // Get single note by ID
  Future<Note?> getNoteById(String id) async {
    if (!_isInitialized) {
      await initialize();
    }
    try {
      return _notesCache.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  // Save note (create or update)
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
    } catch (e) {
      print('Error saving note: $e');
      rethrow;
    }
  }

  // Delete note by ID
  Future<void> deleteNote(String noteId) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      _notesCache.removeWhere((note) => note.id == noteId);
      await _persistToStorage();
    } catch (e) {
      print('Error deleting note: $e');
      rethrow;
    }
  }

  // Search notes
  Future<List<Note>> searchNotes(String query) async {
    if (!_isInitialized) {
      await initialize();
    }

    if (query.isEmpty) {
      return List.from(_notesCache);
    }

    final lowerQuery = query.toLowerCase();
    return _notesCache
        .where((note) =>
            note.title.toLowerCase().contains(lowerQuery) ||
            note.content.toLowerCase().contains(lowerQuery))
        .toList();
  }

  // Get count of notes
  Future<int> getNotesCount() async {
    if (!_isInitialized) {
      await initialize();
    }
    return _notesCache.length;
  }

  // Persist notes to SharedPreferences
  Future<void> _persistToStorage() async {
    try {
      final jsonList = _notesCache.map((note) => note.toJson()).toList();
      final jsonString = jsonEncode(jsonList);
      await _prefs.setString(AppConstants.notesStorageKey, jsonString);
    } catch (e) {
      print('Error persisting to storage: $e');
      rethrow;
    }
  }

  // Clear all notes (for testing)
  Future<void> clearAll() async {
    try {
      await _prefs.remove(AppConstants.notesStorageKey);
      _notesCache = [];
    } catch (e) {
      print('Error clearing notes: $e');
      rethrow;
    }
  }

  // Reset service (useful for app restart/testing)
  void reset() {
    _notesCache = [];
    _isInitialized = false;
  }

  // Get notes count for analytics
  int get notesCount => _notesCache.length;

  // Check if service is initialized
  bool get isInitialized => _isInitialized;
}
```

---

## 4. UI COMPONENTS IMPLEMENTATION

### 4.1 NoteCard Widget

```dart
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import '../models/note.dart';
import '../utils/constants.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NoteCard({
    Key? key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(note.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => onDelete(),
            backgroundColor: AppColors.error,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Xóa',
          ),
        ],
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          elevation: AppConstants.cardElevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
          ),
          margin: const EdgeInsets.symmetric(vertical: 4),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                Text(
                  note.title.isEmpty ? 'Ghi chú không tiêu đề' : note.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                
                // Content Preview
                Text(
                  note.content,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: 12),
                
                // Timestamp
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Spacer(),
                    Text(
                      _formatDate(note.updatedAt),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }
}
```

### 4.2 SearchBar Widget

```dart
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SearchBar extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;

  const SearchBar({
    Key? key,
    required this.onChanged,
    this.onClear,
  }) : super(key: key);

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    widget.onChanged(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.padding,
        vertical: 8.0,
      ),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          hintText: AppStrings.searchHint,
          prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear, color: AppColors.textSecondary),
                  onPressed: () {
                    _controller.clear();
                    widget.onClear?.call();
                  },
                )
              : null,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}
```

### 4.3 EmptyStateWidget

```dart
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class EmptyStateWidget extends StatelessWidget {
  final VoidCallback onFabPressed;

  const EmptyStateWidget({
    Key? key,
    required this.onFabPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.note_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            AppStrings.emptyStateTitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.emptyStateSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: onFabPressed,
            icon: const Icon(Icons.add),
            label: const Text('Tạo ghi chú mới'),
          ),
        ],
      ),
    );
  }
}
```

### 4.4 Delete Confirmation Dialog

```dart
import 'package:flutter/material.dart';
import '../utils/constants.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final String noteTitle;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const DeleteConfirmationDialog({
    Key? key,
    required this.noteTitle,
    required this.onConfirm,
    required this.onCancel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Xóa ghi chú'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.deleteConfirmation),
          const SizedBox(height: 8),
          Text(
            'Ghi chú: "$noteTitle"',
            style: const TextStyle(
              fontStyle: FontStyle.italic,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: const Text(AppStrings.cancelButton),
        ),
        TextButton(
          onPressed: onConfirm,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.error,
          ),
          child: const Text(AppStrings.deleteButton),
        ),
      ],
    );
  }
}
```

---

## 5. NAVIGATION SETUP

### 5.1 Navigation Helper Functions

```dart
import 'package:flutter/material.dart';

class NavigationHelper {
  static Future<bool?> navigateToEditScreen(
    BuildContext context, {
    Note? note,
  }) async {
    return Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => EditScreen(note: note),
        settings: RouteSettings(name: '/edit'),
      ),
    );
  }

  static void navigateBack(BuildContext context, [bool result = false]) {
    Navigator.pop(context, result);
  }

  static void navigateToHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
      (route) => false,
    );
  }
}
```

---

## 6. BEST PRACTICES & CONVENTIONS

### 6.1 Naming Conventions

```dart
// Classes: PascalCase
class NoteService { }
class HomeScreen { }

// Variables & Methods: camelCase
String userName;
void getUserData() { }

// Constants: camelCase or UPPER_CASE
const String apiKey = 'xyz';
const int maxRetries = 3;

// Private members: Leading underscore
String _privateVariable;
void _privateMethod() { }

// File names: snake_case
note_service.dart
home_screen.dart
```

### 6.2 Code Organization

**Within a class:**
```dart
class MyWidget extends StatefulWidget {
  // Constructor
  const MyWidget();

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  // Fields
  late String _field;
  
  // Lifecycle methods
  @override
  void initState() { }
  
  @override
  void dispose() { }
  
  // Private methods
  void _privateMethod() { }
  
  // Build method
  @override
  Widget build(BuildContext context) => Scaffold();
}
```

### 6.3 Error Handling

```dart
// Always use try-catch for storage operations
Future<void> saveNote(Note note) async {
  try {
    await _noteService.saveNote(note);
    _showSuccessMessage('Đã lưu thành công');
  } on Exception catch (e) {
    print('Error: $e');
    _showErrorMessage('Lỗi khi lưu');
  }
}

// Use guard clauses
if (notes.isEmpty) {
  return EmptyStateWidget();
}
```

### 6.4 Null Safety

```dart
// Use non-nullable by default
String title = '';

// Use nullable when needed
String? optionalTitle;

// Use late when initialized later
late String lazyTitle;

// Use null coalescing
String title = json['title'] ?? 'Untitled';
```

---

## 7. TESTING EXAMPLES

### 7.1 Unit Test - Note Model

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_note_app/models/note.dart';

void main() {
  group('Note Model Tests', () {
    test('Note.toJson() returns valid structure', () {
      final note = Note(
        title: 'Test',
        content: 'Content',
      );

      final json = note.toJson();

      expect(json['title'], equals('Test'));
      expect(json['content'], equals('Content'));
      expect(json['id'], isNotEmpty);
    });

    test('Note.fromJson() reconstructs object', () {
      final original = Note(
        id: 'test-id',
        title: 'Test',
        content: 'Content',
      );

      final json = original.toJson();
      final restored = Note.fromJson(json);

      expect(restored.id, equals(original.id));
      expect(restored.title, equals(original.title));
    });
  });
}
```

### 7.2 Widget Test

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NoteCard Widget Tests', () {
    testWidgets('NoteCard displays title and content', (WidgetTester tester) async {
      final note = Note(
        title: 'Test Note',
        content: 'This is a test',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: NoteCard(
              note: note,
              onTap: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      expect(find.text('Test Note'), findsOneWidget);
      expect(find.text('This is a test'), findsOneWidget);
    });
  });
}
```

---

## 8. TROUBLESHOOTING GUIDE

### 8.1 Common Issues

| Problem | Cause | Solution |
|---------|-------|----------|
| Data not persisting | SharedPrefs not initialized | Call `initialize()` in main |
| JSON decode error | Corrupted data in storage | Add try-catch, clear storage |
| UI not updating | Missing `setState()` | Ensure state update triggers rebuild |
| Navigation issues | Route not found | Define routes in MaterialApp |
| Performance lag | Too many widgets building | Use `const` constructors, GridView.builder |

### 8.2 Debug Checklist

```dart
// 1. Check SharedPreferences initialization
print('Initialized: ${_noteService.isInitialized}');

// 2. Verify note count
print('Notes count: ${_noteService.notesCount}');

// 3. Print note details
for (var note in notes) {
  print('Note: ${note.toJson()}');
}

// 4. Check storage directly
final prefs = await SharedPreferences.getInstance();
final json = prefs.getString('notes_list');
print('Storage data: $json');
```

### 8.3 Performance Optimization

```dart
// Use const constructors
const Padding padding = Padding(padding: EdgeInsets.all(16));

// Use const for static values
const borderRadius = BorderRadius.all(Radius.circular(12));

// Use ListView/GridView.builder for long lists
GridView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ...,
)

// Avoid rebuilding entire tree
if (!_isLoading) {
  _filteredNotes = ...
} else {
  return LoadingWidget();
}
```

---

**End of Code Snippets & Guidelines**

**Next Steps for Implementation:**
1. Create project structure
2. Add dependencies to pubspec.yaml
3. Implement models first
4. Implement services
5. Build UI screens
6. Connect everything together
7. Test thoroughly
8. Deploy!

---

**Version:** 1.0  
**Status:** Ready for Use ✅
