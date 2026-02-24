# 🏗️ SMART NOTE - Architecture & Implementation Guide

**Version:** 1.0  
**Status:** Ready for Development  
**Last Updated:** 24/02/2026

---

## 📑 TABLE OF CONTENTS

1. [Architecture Overview](#1-architecture-overview)
2. [Project Structure](#2-project-structure)
3. [Data Model Specifications](#3-data-model-specifications)
4. [Service Layer Design](#4-service-layer-design)
5. [Screen Components Design](#5-screen-components-design)
6. [State Management Flow](#6-state-management-flow)
7. [Error Handling & Edge Cases](#7-error-handling--edge-cases)
8. [Performance Considerations](#8-performance-considerations)
9. [Testing Strategy](#9-testing-strategy)

---

## 1. ARCHITECTURE OVERVIEW

### 1.1 Layered Architecture

```
┌─────────────────────────────────────┐
│  Presentation Layer (UI)            │
├─────────────────────────────────────┤
│  ├── Screens (HomeScreen, EditScreen)
│  ├── Widgets (NoteCard, SearchBar, etc)
│  └── Dialogs (DeleteConfirmation)
├─────────────────────────────────────┤
│  Business Logic Layer               │
├─────────────────────────────────────┤
│  ├── State Management (setState)
│  └── Navigation Logic
├─────────────────────────────────────┤
│  Repository/Service Layer           │
├─────────────────────────────────────┤
│  └── NoteService (CRUD operations)
├─────────────────────────────────────┤
│  Data Layer                         │
├─────────────────────────────────────┤
│  ├── SharedPreferences
│  └── JSON Serialization
└─────────────────────────────────────┘
```

### 1.2 Data Flow Pattern

```
User Interaction (UI)
        ↓
        V
┌─────────────────────────────┐
│  Screen State Management    │ ← setState() triggers
│  (BLoC equivalent)          │
└─────────────────────────────┘
        ↓
        V
┌─────────────────────────────┐
│   NoteService              │ ← Business logic
│   (CRUD + Search)          │
└─────────────────────────────┘
        ↓
        V
┌─────────────────────────────┐
│   SharedPreferences         │ ← Persistence
│   (JSON encode/decode)      │
└─────────────────────────────┘
        ↓
        V
┌─────────────────────────────┐
│   Device Storage            │ ← Local file system
└─────────────────────────────┘
```

---

## 2. PROJECT STRUCTURE

### 2.1 Complete Folder Hierarchy

```
smart_note_app/
│
├── lib/
│   ├── main.dart                           # App entry point
│   │
│   ├── models/
│   │   ├── note.dart                       # Note model + JSON serialization
│   │   └── note_entity.dart                # (optional) Separate entity
│   │
│   ├── screens/
│   │   ├── home_screen.dart                # Home/List screen
│   │   ├── edit_screen.dart                # Create/Edit screen
│   │   └── widgets/
│   │       ├── note_card.dart              # Individual note card
│   │       ├── search_bar.dart             # Search input widget
│   │       ├── empty_state_widget.dart     # Empty state view
│   │       └── delete_confirmation.dart    # Delete dialog
│   │
│   ├── services/
│   │   ├── note_service.dart               # CRUD operations
│   │   └── storage_service.dart            # SharedPreferences wrapper (optional)
│   │
│   ├── utils/
│   │   ├── constants.dart                  # App-wide constants
│   │   ├── colors.dart                     # Color palette
│   │   ├── strings.dart                    # Localized strings
│   │   ├── date_formatter.dart             # Date formatting utilities
│   │   └── extensions.dart                 # String/List extensions
│   │
│   └── config/
│       └── app_config.dart                 # App configuration (optional)
│
├── assets/
│   ├── images/
│   │   ├── empty_state.png                 # Empty state illustration
│   │   └── splash_screen.png               # (optional)
│   │
│   ├── animations/
│   │   └── empty_state.json                # Lottie animation (optional)
│   │
│   └── fonts/
│       └── Roboto-Regular.ttf              # (optional) Custom fonts
│
├── test/
│   ├── models/
│   │   └── note_test.dart                  # Model unit tests
│   ├── services/
│   │   └── note_service_test.dart          # Service tests
│   └── widgets/
│       └── note_card_test.dart             # Widget tests
│
├── android/
├── ios/
├── web/
│
├── pubspec.yaml                            # Dependencies
├── README.md                               # Project documentation
├── analysis_options.yaml                   # Lint rules
└── .gitignore                              # Git ignore patterns
```

### 2.2 File Responsibilities

| File | Purpose | Complexity |
|------|---------|-----------|
| `note.dart` | Core data model | ⭐⭐ |
| `note_service.dart` | Business logic layer | ⭐⭐⭐ |
| `home_screen.dart` | Main UI coordination | ⭐⭐⭐ |
| `edit_screen.dart` | Edit form + auto-save | ⭐⭐⭐ |
| `note_card.dart` | Reusable card widget | ⭐⭐ |
| `constants.dart` | Config & strings | ⭐ |

---

## 3. DATA MODEL SPECIFICATIONS

### 3.1 Note Model Structure

```dart
class Note {
  /// Unique identifier (UUID v4)
  final String id;
  
  /// Note title (required, non-empty)
  final String title;
  
  /// Note content (can be empty)
  final String content;
  
  /// Creation timestamp (immutable)
  final DateTime createdAt;
  
  /// Last modification timestamp (updatable)
  final DateTime updatedAt;
  
  /// Color tag (optional enhancement)
  final String? colorTag;
  
  /// Is archived (optional enhancement)
  final bool isArchived;
}
```

### 3.2 JSON Serialization Specification

**Encoding (Dart → JSON String):**
```dart
Note → toJson() → Map<String, dynamic>
     → jsonEncode() → JSON String
     → SharedPreferences.setString()
```

**Decoding (JSON String → Dart):**
```dart
SharedPreferences.getString() → JSON String
     → jsonDecode() → Map<String, dynamic>
     → fromJson() → Note
```

**JSON Format:**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "title": "Ghi chú quan trọng",
  "content": "Nội dung của ghi chú...",
  "createdAt": "2026-02-24T10:30:00.000Z",
  "updatedAt": "2026-02-24T14:45:30.000Z",
  "colorTag": "blue",
  "isArchived": false
}
```

### 3.3 Model Methods

**toJson():**
```dart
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
```

**fromJson():**
```dart
factory Note.fromJson(Map<String, dynamic> json) {
  return Note(
    id: json['id'] as String,
    title: json['title'] as String,
    content: json['content'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
    colorTag: json['colorTag'] as String?,
    isArchived: json['isArchived'] as bool? ?? false,
  );
}
```

**copyWith():**
```dart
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
```

---

## 4. SERVICE LAYER DESIGN

### 4.1 NoteService Class Specification

**Singleton Pattern:**
```dart
class NoteService {
  static final NoteService _instance = NoteService._internal();
  
  factory NoteService() {
    return _instance;
  }
  
  NoteService._internal();
  
  // Cache to reduce file I/O
  List<Note> _notesCache = [];
  bool _isInitialized = false;
}
```

### 4.2 Core Methods

**Initialize (Load from Storage):**
```dart
Future<void> initialize() async {
  if (_isInitialized) return;
  
  final prefs = await SharedPreferences.getInstance();
  final jsonString = prefs.getString('notes_list') ?? '[]';
  
  try {
    final jsonList = jsonDecode(jsonString) as List;
    _notesCache = jsonList
        .map((json) => Note.fromJson(json as Map<String, dynamic>))
        .toList();
    _isInitialized = true;
  } catch (e) {
    print('Error initializing notes: $e');
    _notesCache = [];
  }
}
```

**Get All Notes:**
```dart
Future<List<Note>> getAllNotes() async {
  if (!_isInitialized) {
    await initialize();
  }
  return List.from(_notesCache);
}
```

**Save Note (Create/Update):**
```dart
Future<void> saveNote(Note note) async {
  if (!_isInitialized) {
    await initialize();
  }
  
  // Remove if exists and add new version
  _notesCache.removeWhere((n) => n.id == note.id);
  _notesCache.insert(0, note); // Insert at beginning (newest first)
  
  await _persistToStorage();
}
```

**Delete Note:**
```dart
Future<void> deleteNote(String noteId) async {
  if (!_isInitialized) {
    await initialize();
  }
  
  _notesCache.removeWhere((n) => n.id == noteId);
  await _persistToStorage();
}
```

**Search Notes:**
```dart
Future<List<Note>> searchNotes(String query) async {
  if (!_isInitialized) {
    await initialize();
  }
  
  final lowerQuery = query.toLowerCase();
  return _notesCache
      .where((note) =>
          note.title.toLowerCase().contains(lowerQuery) ||
          note.content.toLowerCase().contains(lowerQuery))
      .toList();
}
```

**Persist to Storage (Private):**
```dart
Future<void> _persistToStorage() async {
  final prefs = await SharedPreferences.getInstance();
  final jsonList = _notesCache.map((note) => note.toJson()).toList();
  final jsonString = jsonEncode(jsonList);
  
  await prefs.setString('notes_list', jsonString);
}
```

**Clear All (Test/Debug):**
```dart
Future<void> clearAll() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('notes_list');
  _notesCache = [];
  _isInitialized = true;
}
```

### 4.3 Error Handling in Service

```dart
Future<List<Note>> getAllNotes() async {
  try {
    if (!_isInitialized) {
      await initialize();
    }
    return List.from(_notesCache);
  } catch (e) {
    print('Error getting notes: $e');
    return [];
  }
}
```

---

## 5. SCREEN COMPONENTS DESIGN

### 5.1 HomeScreen Structure

**State Variables:**
```dart
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NoteService _noteService = NoteService();
  List<Note> _allNotes = [];
  List<Note> _filteredNotes = [];
  String _searchQuery = '';
  bool _isLoading = true;
}
```

**Key Lifecycle Methods:**
```dart
@override
void initState() {
  super.initState();
  _loadNotes();
}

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
    _showErrorSnackBar('Lỗi khi tải ghi chú');
  }
}

void _onSearchChanged(String query) {
  setState(() {
    _searchQuery = query;
    _filteredNotes = _allNotes
        .where((note) =>
            note.title.toLowerCase().contains(query.toLowerCase()) ||
            note.content.toLowerCase().contains(query.toLowerCase()))
        .toList();
  });
}

Future<void> _deleteNote(String noteId) async {
  try {
    await _noteService.deleteNote(noteId);
    await _loadNotes();
    _showSuccessSnackBar('Ghi chú đã được xóa');
  } catch (e) {
    _showErrorSnackBar('Lỗi khi xóa ghi chú');
  }
}
```

**Navigation Methods:**
```dart
Future<void> _navigateToEditScreen({Note? note}) async {
  final result = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => EditScreen(note: note),
    ),
  );
  
  // Refresh list if changes were made
  if (result == true) {
    await _loadNotes();
  }
}
```

**Widget Build Methods:**
```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: _buildAppBar(),
    body: _buildBody(),
    floatingActionButton: _buildFAB(),
  );
}

PreferredSizeWidget _buildAppBar() {
  return AppBar(
    title: Text('Smart Note - [Họ tên] - [Mã SV]'),
    elevation: 0,
  );
}

Widget _buildBody() {
  if (_isLoading) {
    return Center(child: CircularProgressIndicator());
  }
  
  return Column(
    children: [
      _buildSearchBar(),
      Expanded(
        child: _buildNoteList(),
      ),
    ],
  );
}

Widget _buildSearchBar() {
  return Padding(
    padding: EdgeInsets.all(16),
    child: TextField(
      onChanged: _onSearchChanged,
      decoration: InputDecoration(
        hintText: 'Tìm ghi chú...',
        prefixIcon: Icon(Icons.search),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.clear),
                onPressed: () => _onSearchChanged(''),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}

Widget _buildNoteList() {
  if (_filteredNotes.isEmpty) {
    return EmptyStateWidget(
      onFabPressed: () => _navigateToEditScreen(),
    );
  }
  
  return GridView.builder(
    padding: EdgeInsets.all(12),
    gridDelegate: SliverStaggeredGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      staggeredTileBuilder: (index) => StaggeredTile.fit(1),
    ),
    itemCount: _filteredNotes.length,
    itemBuilder: (context, index) {
      final note = _filteredNotes[index];
      return NoteCard(
        note: note,
        onTap: () => _navigateToEditScreen(note: note),
        onDelete: () => _showDeleteDialog(note.id),
      );
    },
  );
}

Widget _buildFAB() {
  return FloatingActionButton(
    onPressed: () => _navigateToEditScreen(),
    child: Icon(Icons.add),
  );
}
```

### 5.2 EditScreen Structure

**State Variables:**
```dart
class EditScreen extends StatefulWidget {
  final Note? note;
  
  const EditScreen({this.note});
  
  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  final NoteService _noteService = NoteService();
  late Note _currentNote;
}
```

**Initialization:**
```dart
@override
void initState() {
  super.initState();
  _initializeControllers();
}

void _initializeControllers() {
  if (widget.note != null) {
    // Edit existing note
    _currentNote = widget.note!;
    _titleController = TextEditingController(text: _currentNote.title);
    _contentController = TextEditingController(text: _currentNote.content);
  } else {
    // Create new note
    _currentNote = Note(
      id: Uuid().v4(),
      title: '',
      content: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _titleController = TextEditingController();
    _contentController = TextEditingController();
  }
}

@override
void dispose() {
  _titleController.dispose();
  _contentController.dispose();
  super.dispose();
}
```

**Auto-save Logic:**
```dart
Future<void> _autoSave() async {
  final updatedNote = _currentNote.copyWith(
    title: _titleController.text.trim(),
    content: _contentController.text.trim(),
    updatedAt: DateTime.now(),
  );
  
  // Don't save if both title and content are empty
  if (updatedNote.title.isEmpty && updatedNote.content.isEmpty) {
    Navigator.pop(context, false);
    return;
  }
  
  try {
    await _noteService.saveNote(updatedNote);
    Navigator.pop(context, true); // Signal that changes were made
  } catch (e) {
    _showErrorSnackBar('Lỗi khi lưu ghi chú');
  }
}
```

**WillPopScope (Back Navigation Intercept):**
```dart
@override
Widget build(BuildContext context) {
  return WillPopScope(
    onWillPop: () async {
      await _autoSave();
      return true;
    },
    child: Scaffold(
      appBar: AppBar(title: Text('')),
      body: _buildBody(),
    ),
  );
}
```

**Form UI:**
```dart
Widget _buildBody() {
  return SingleChildScrollView(
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          _buildTitleField(),
          SizedBox(height: 16),
          _buildContentField(),
        ],
      ),
    ),
  );
}

Widget _buildTitleField() {
  return TextField(
    controller: _titleController,
    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    decoration: InputDecoration(
      hintText: 'Tiêu đề ghi chú',
      border: InputBorder.none,
    ),
    maxLines: 1,
  );
}

Widget _buildContentField() {
  return TextField(
    controller: _contentController,
    style: TextStyle(fontSize: 16),
    decoration: InputDecoration(
      hintText: 'Nội dung...',
      border: InputBorder.none,
      alignLabelWithHint: true,
    ),
    maxLines: null,
    minLines: 15,
  );
}
```

---

## 6. STATE MANAGEMENT FLOW

### 6.1 Complete User Journey State Flow

```
App Launch
├─ main() → MyApp
├─ MyApp.build() → HomeScreen
├─ HomeScreen.initState()
│  ├─ _loadNotes()
│  ├─ setState() → _isLoading = true
│  ├─ NoteService.getAllNotes()
│  │  ├─ SharedPreferences.getInstance()
│  │  ├─ getString('notes_list')
│  │  ├─ jsonDecode()
│  │  └─ return List<Note>
│  └─ setState() → _filteredNotes, _isLoading = false
│
└─ User sees note list
   │
   ├─ Action: Tap FAB
   │  └─ _navigateToEditScreen(note: null)
   │     └─ Navigator.push() → EditScreen
   │        └─ EditScreen.initState()
   │           └─ Initialize empty Note with UUID
   │
   ├─ Action: Type in EditScreen
   │  └─ TextField.onChanged() → setState() [Optional]
   │
   └─ Action: Press Back Button
      └─ WillPopScope.onWillPop()
         ├─ _autoSave()
         │  ├─ Create updated Note
         │  ├─ NoteService.saveNote(updatedNote)
         │  │  ├─ Update cache
         │  │  ├─ _persistToStorage()
         │  │  │  ├─ jsonEncode()
         │  │  │  └─ SharedPreferences.setString()
         │  │  └─ return void
         │  └─ Navigator.pop(context, true)
         │
         └─ HomeScreen.build() [didPopNext lifecycle]
            └─ _loadNotes() [Optional: Can be automatic]
               └─ Display updated list
```

### 6.2 Search Real-time Flow

```
User types in SearchBar
├─ TextField.onChanged('new query')
│  └─ _onSearchChanged('new query')
│     ├─ setState()
│     ├─ _searchQuery = 'new query'
│     ├─ _filteredNotes = _allNotes.where(...)
│     └─ build() refreshed
│
└─ UI shows filtered results
   └─ Continues updating as user types
```

### 6.3 Delete Flow

```
User performs swipe action on NoteCard
├─ Swipe detected (flutter_slidable)
├─ Show delete action (red background + icon)
│
└─ User taps delete
   ├─ _showDeleteDialog(noteId)
   │  └─ AlertDialog shown
   │
   └─ User confirms in dialog
      └─ _deleteNote(noteId)
         ├─ NoteService.deleteNote(noteId)
         │  ├─ Remove from cache
         │  ├─ _persistToStorage()
         │  │  ├─ jsonEncode()
         │  │  └─ SharedPreferences.setString()
         │  └─ return void
         │
         └─ _loadNotes() [Refresh]
            └─ setState() → UI updated without deleted note
```

---

## 7. ERROR HANDLING & EDGE CASES

### 7.1 Error Scenarios

| Scenario | Handling |
|----------|----------|
| localStorage not available | Return empty list, show snackbar |
| JSON decode error | Log error, use fallback empty list |
| File corrupted | Clear storage, restart fresh |
| Network error | N/A (offline app) |
| Memory issues | Pagination for 100+ notes |

### 7.2 Edge Case Handling

**Empty/Blank Note:**
```dart
// Allow saving empty content, but require title
if (_titleController.text.trim().isEmpty && 
    _contentController.text.trim().isEmpty) {
  Navigator.pop(context, false);
  return;
}
```

**Very Long Title:**
```dart
// TextOverflow.ellipsis on NoteCard
Text(
  note.title,
  maxLines: 1,
  overflow: TextOverflow.ellipsis,
)
```

**Rapid Create/Delete:**
```dart
// Debounce or queue operations
Future<void> _deleteNote(String noteId) async {
  // Check if note still exists during operation
  final noteExists = _allNotes.any((n) => n.id == noteId);
  if (!noteExists) return;
  
  await _noteService.deleteNote(noteId);
}
```

**Large Number of Notes:**
```dart
// Consider pagination for 50+ notes
// Initial implementation: Load all (reasonable for < 100 notes)
// Future enhancement: Lazy loading with pagination
```

---

## 8. PERFORMANCE CONSIDERATIONS

### 8.1 Optimization Strategies

**Memory Caching:**
```dart
// Keep notes in memory after first load
// Reduces SharedPreferences read operations
```

**Search Optimization:**
```dart
// Local in-memory filter (no file I/O during search)
// Case-insensitive comparison
```

**Lazy Widget Building:**
```dart
// Use GridView.builder (not builder creates all at once)
// Only render visible items
```

**Image/Asset Optimization:**
```dart
// Use PNG for icons/illustrations (smaller size)
// Consider WebP for mobile optimization
```

### 8.2 Scalability Limits

| Metric | Limit | Action |
|--------|-------|--------|
| Max notes | 1000s | Implement pagination |
| Note size | No limit | Validate input length |
| Storage size | Device dependent | Show warning at 50MB |
| Load time | < 1 second | Optimize if needed |

---

## 9. TESTING STRATEGY

### 9.1 Unit Tests (Model & Service)

**Test Structure:**
```dart
// test/models/note_test.dart
void main() {
  group('Note Model', () {
    test('toJson() produces valid structure', () {
      // Arrange
      final note = Note(...);
      
      // Act
      final json = note.toJson();
      
      // Assert
      expect(json['id'], isNotEmpty);
      expect(json['title'], equals('Test'));
    });
    
    test('fromJson() reconstructs object', () {
      // Arrange
      final json = {...};
      
      // Act
      final note = Note.fromJson(json);
      
      // Assert
      expect(note.title, equals(json['title']));
    });
  });
}
```

### 9.2 Integration Tests

**SharedPreferences Flow:**
```dart
// Test CRUD operations
test('Save and retrieve note', () async {
  // Arrange
  final service = NoteService();
  final note = Note(...);
  
  // Act
  await service.saveNote(note);
  final retrieved = await service.getAllNotes();
  
  // Assert
  expect(retrieved.length, equals(1));
  expect(retrieved.first.id, equals(note.id));
});
```

### 9.3 Manual Testing Checklist

- [ ] Create note → Verify saved
- [ ] Edit note → Verify update
- [ ] Delete note → Verify removed
- [ ] Search notes → Verify filter works
- [ ] Kill app → Verify data persists
- [ ] Large dataset → Verify performance
- [ ] Special characters → Verify encoding

---

**Next Steps:**
1. Review and approve architecture
2. Create project from scratch
3. Implement Model layer
4. Implement Service layer
5. Build Screens
6. Integration testing
7. Final refinements

---

**Document Version:** 1.0  
**Prepared for:** Flutter Development Team  
**Status:** Ready for Implementation ✅
