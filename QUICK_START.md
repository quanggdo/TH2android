# 🚀 QUICK START GUIDE - Smart Note App

**A fast reference guide for developers starting the Smart Note project**

---

## ⚡ 5-Minute Overview

### What is Smart Note?
A Flutter offline note-taking app demonstrating:
- JSON serialization
- SharedPreferences storage
- State management
- Real-time search
- Swipe-to-delete

### Key Stats
- **Estimated Time:** 12-17 hours
- **Complexity:** Beginner → Intermediate
- **Package Count:** 6 dependencies
- **File Count:** ~15 core files

---

## 📂 Project Files Structure

```
lib/
├── main.dart                    ← Start here
├── models/
│   └── note.dart              ← Data model
├── services/
│   └── note_service.dart      ← Business logic
├── screens/
│   ├── home_screen.dart       ← Main list
│   ├── edit_screen.dart       ← Create/Edit
│   └── widgets/
│       ├── note_card.dart
│       ├── search_bar.dart
│       ├── empty_state_widget.dart
│       └── delete_confirmation.dart
└── utils/
    └── constants.dart         ← Colors & strings
```

---

## 🔧 Setup in 5 Steps

### 1. Create Project
```bash
flutter create smart_note_app
cd smart_note_app
```

### 2. Update pubspec.yaml
```yaml
dependencies:
  shared_preferences: ^2.0.15
  intl: ^0.19.0
  uuid: ^4.0.0
  flutter_slidable: ^3.0.0
  flutter_staggered_grid_view: ^0.7.0
```

### 3. Get Dependencies
```bash
flutter pub get
```

### 4. Create Folder Structure
```
lib/
├── models/
├── screens/widgets/
├── services/
└── utils/
```

### 5. Start Coding
```bash
flutter run
```

---

## 📝 Implementation Order

### Day 1: Foundation
1. **Note Model** → `lib/models/note.dart`
2. **NoteService** → `lib/services/note_service.dart`
3. **Constants** → `lib/utils/constants.dart`

### Day 2: Widgets
1. **NoteCard** → `lib/screens/widgets/note_card.dart`
2. **SearchBar** → `lib/screens/widgets/search_bar.dart`
3. **EmptyState** → `lib/screens/widgets/empty_state_widget.dart`
4. **DeleteDialog** → `lib/screens/widgets/delete_confirmation.dart`

### Day 3: Screens
1. **HomeScreen** → `lib/screens/home_screen.dart`
2. **EditScreen** → `lib/screens/edit_screen.dart`
3. **main.dart**

### Day 4: Testing
- Unit tests
- Manual testing
- Bug fixes

---

## 💡 Key Code Patterns

### Model - JSON Serialization
```dart
// Save
Note note = Note(...);
String json = jsonEncode(note.toJson());
prefs.setString('notes', json);

// Load
String json = prefs.getString('notes') ?? '[]';
List<Note> notes = jsonDecode(json)
    .map((j) => Note.fromJson(j))
    .toList();
```

### Service - CRUD
```dart
// Get all
List<Note> notes = await noteService.getAllNotes();

// Save
await noteService.saveNote(note);

// Delete
await noteService.deleteNote(noteId);

// Search
List<Note> results = await noteService.searchNotes(query);
```

### Screen - State Management
```dart
class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    _loadNotes();
  }
  
  Future<void> _loadNotes() async {
    setState(() => _isLoading = true);
    // Load data
    setState(() => _isLoading = false);
  }
}
```

### Auto-Save
```dart
@override
Widget build(BuildContext context) {
  return WillPopScope(
    onWillPop: () async {
      await _autoSave();
      return true;
    },
    child: Scaffold(...),
  );
}
```

---

## 🎨 UI Templates

### Note Card
```dart
Card(
  elevation: 2,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  child: Padding(
    padding: EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(note.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        SizedBox(height: 8),
        Text(note.content, maxLines: 3, overflow: TextOverflow.ellipsis),
        SizedBox(height: 12),
        Text(_formatDate(note.updatedAt), textAlign: TextAlign.right),
      ],
    ),
  ),
)
```

### Search Bar
```dart
TextField(
  onChanged: onChanged,
  decoration: InputDecoration(
    hintText: 'Tìm ghi chú...',
    prefixIcon: Icon(Icons.search),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
)
```

### Empty State
```dart
Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.note_outlined, size: 80),
      SizedBox(height: 16),
      Text('Bạn chưa có ghi chú nào'),
      SizedBox(height: 8),
      Text('Hãy tạo mới nhé!'),
    ],
  ),
)
```

---

## 🔑 Important Constants

```dart
// Storage key
const String NOTES_KEY = 'notes_list';

// UI sizing
const double CARD_RADIUS = 12;
const double CARD_ELEVATION = 2;
const double PADDING = 16;

// Grid layout
const int GRID_COLUMNS = 2;
```

---

## ✅ Testing Checklist - Quick

### Manual Tests
- [ ] Create note → appears in list
- [ ] Edit note → updates
- [ ] Delete note → removed & confirmed
- [ ] Search → filters (real-time)
- [ ] Empty state → displays correctly
- [ ] **Kill app → data persists** ✅ (CRITICAL)

### Device Testing
- [ ] Android emulator
- [ ] iOS simulator (optional)
- [ ] Physical device (optional)

---

## 🐛 Common Issues & Fixes

| Issue | Fix |
|-------|-----|
| "Unhandled Exception" | Add try-catch in service methods |
| Data not saving | Check SharedPreferences.getInstance() called |
| JSON error | Verify model toJson/fromJson methods |
| UI not updating | Check setState() in right place |
| Swipe not working | Verify flutter_slidable dependency |
| Search not working | Check filter logic in _onSearchChanged |

---

## 📚 Document Map

| Document | Purpose |
|----------|---------|
| **README.md** | Project overview |
| **PROJECT_PLAN.md** | Detailed specifications |
| **ARCHITECTURE_GUIDE.md** | Technical architecture |
| **CODE_SNIPPETS_GUIDE.md** | Code examples |
| **IMPLEMENTATION_CHECKLIST.md** | Step-by-step tasks |
| **QUICK_START.md** | This file |

**Recommended Reading Order:**
1. README.md (overview)
2. PROJECT_PLAN.md (understand requirements)
3. ARCHITECTURE_GUIDE.md (understand structure)
4. QUICK_START.md (this file - quick reference)
5. CODE_SNIPPETS_GUIDE.md (coding patterns)
6. IMPLEMENTATION_CHECKLIST.md (start building)

---

## 🎯 Success Criteria

### Must Have ✅
- [ ] Notes persist after app kill
- [ ] 2-column grid layout
- [ ] Real-time search
- [ ] Swipe-to-delete with confirmation
- [ ] Auto-save on back button

### Should Have
- [ ] Empty state design
- [ ] Proper date formatting
- [ ] Card shadows & rounded corners
- [ ] Clear error messages
- [ ] Smooth animations

### Nice to Have
- [ ] Rich text editor
- [ ] Note categories
- [ ] Color-coded notes
- [ ] Backup functionality
- [ ] Dark mode

---

## 📞 Quick Commands

```bash
# Create project
flutter create smart_note_app

# Get dependencies
flutter pub get

# Run app
flutter run

# Run tests
flutter test

# Clean build
flutter clean

# Build APK
flutter build apk --debug

# Analyze code
flutter analyze

# Format code
dart format lib
```

---

## 🎓 Learning Path

```
Beginner          Intermediate        Advanced
────────          ────────────        ────────
Model Design      State Mgmt    →    Performance
JSON Basics  →    UI Building  →    Architecture
Data Storage      Navigation    →    Testing
```

---

## 💾 Database Schema (JSON)

```json
{
  "notes_list": [
    {
      "id": "uuid-1",
      "title": "Note Title",
      "content": "Note content...",
      "createdAt": "2026-02-24T10:30:00Z",
      "updatedAt": "2026-02-24T14:45:00Z",
      "colorTag": "blue",
      "isArchived": false
    }
  ]
}
```

---

## 🚀 Performance Tips

1. **Use GridView.builder** (not List)
   - Only builds visible items
   - Memory efficient

2. **Cache notes in memory**
   - Reduce SharedPreferences reads
   - Faster search

3. **Lazy loading**
   - Consider for 100+ notes
   - Pagination support

4. **Const constructors**
   - Reduces widget rebuilds
   - Better performance

---

## 📱 Screen Layouts

### Home Screen
```
┌──────────────────────────┐
│ Smart Note - Name - ID   │  ← AppBar
├──────────────────────────┤
│ 🔍 Tìm ghi chú...       │  ← Search
├────────────┬─────────────┤
│ Card 1     │ Card 2      │  ← 2 columns
├────────────┼─────────────┤
│ Card 3     │ Card 4      │  ← Staggered
└────────────┴─────────────┘
            ⊕ FAB
```

### Edit Screen
```
┌──────────────────────────┐
│ ← │                      │  ← AppBar (minimal)
├──────────────────────────┤
│ Tiêu đề ghi chú...      │  ← Title field
├──────────────────────────┤
│                          │
│ Nội dung tóm tắt...     │  ← Content field
│                          │  (multiline)
│                          │
└──────────────────────────┘
```

---

## 🎯 Next Steps

1. ✅ Read this document (5 min)
2. 📖 Read PROJECT_PLAN.md (15 min)
3. 🏗️ Read ARCHITECTURE_GUIDE.md (20 min)
4. 💻 Follow IMPLEMENTATION_CHECKLIST.md (12-17 hours)
5. 🧪 Test thoroughly
6. 🚀 Deploy!

---

## 📊 Progress Tracker

```
Phase 1 (Setup):      ████░░░░░░ 40%  [Current]
Phase 2 (Core):       ░░░░░░░░░░  0%
Phase 3 (UI):         ░░░░░░░░░░  0%
Phase 4 (Integration):░░░░░░░░░░  0%
Phase 5 (Testing):    ░░░░░░░░░░  0%

Total:                ████░░░░░░  8%  📍
```

---

## ✨ Tips for Success

1. **Start simple** - Get the model working first
2. **Test as you build** - Don't wait until the end
3. **Follow the checklist** - Don't skip steps
4. **Read error messages** - They tell you what's wrong
5. **Keep it organized** - Good folder structure helps
6. **Document your code** - Future you will thank current you
7. **Test the critical path** - App kill & restart !

---

**Status:** 🟢 Ready to Begin  
**Last Updated:** 24/02/2026  
**Version:** 1.0

**→ Next: Start with IMPLEMENTATION_CHECKLIST.md**
