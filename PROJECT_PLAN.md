# 📝 SMART NOTE - Flutter App Development Plan

**Dự án:** Ứng dụng ghi chú offline với JSON Serialization & SharedPreferences  
**Ngôn ngữ:** Vietnamese (Tiếng Việt)  
**Ngày tạo:** 24/02/2026

---

## 1. 🎯 MỤC TIÊU BÀI HỌC

✅ Áp dụng kiến thức về **Model & JSON Serialization**
- Xây dựng Model cho Note (title, content, timestamp)
- Sử dụng `jsonEncode()` / `jsonDecode()` để serialization

✅ Làm chủ **SharedPreferences** (Offline Local Storage)
- Lưu trữ dữ liệu vĩnh viễn trên thiết bị
- Đảm bảo dữ liệu tồn tại sau khi kill app

✅ Xử lý **Navigation & State Management**
- Chuyển màn hình mượt mà
- Cập nhật State bất đồng bộ (async/await)
- Auto-refresh danh sách sau khi edit/create

---

## 2. 🔄 LUỒNG ỨNG DỤNG (APP FLOW)

```
Bước 1: App Launch
   ├─ Initiate SharedPreferences
   └─ Load existing notes from device storage
        ↓
Bước 2: Check Data Status
   ├─ Nếu rỗng → Show Empty State
   └─ Nếu có → Display Note List
        ↓
Bước 3: Home Screen - User Interactions
   ├─ Tap FAB (+) → Edit Screen (Create New Note)
   ├─ Tap Note Card → Edit Screen (Edit Existing)
   ├─ Swipe Note → Delete Confirmation Dialog
   ├─ Type Search Bar → Real-time Filter
   └─ Pull Refresh → Reload from Storage
        ↓
Bước 4: Edit Screen - Auto Save
   ├─ User types title & content
   ├─ On Back/Exit → Auto-save JSON to SharedPreferences
   └─ Update timestamp
        ↓
Bước 5: Return to Home Screen
   ├─ Auto-refresh list
   ├─ Display updated note
   └─ Show latest timestamp
```

---

## 3. 📐 KIẾN TRÚC ỨNG DỤNG (APP ARCHITECTURE)

### 3.1 Folder Structure
```
lib/
├── models/
│   └── note.dart                    # Note model with JSON serialization
├── screens/
│   ├── home_screen.dart             # Main note list screen
│   ├── edit_screen.dart             # Create/Edit note screen
│   └── widgets/
│       ├── note_card.dart           # Individual note card
│       ├── search_bar.dart          # Search functionality
│       ├── empty_state.dart         # Empty state UI
│       └── delete_dialog.dart       # Confirmation dialog
├── services/
│   └── note_service.dart            # SharedPreferences wrapper
├── utils/
│   └── constants.dart               # App constants, colors, strings
└── main.dart                        # App entry point
```

### 3.2 Data Flow Diagram
```
SharedPreferences (Device Storage)
        ↑↓
    NoteService
        ↑↓
   HomeScreen ←→ EditScreen
        ↑↓
   NoteList
        ↑↓
   NoteCard
```

---

## 4. 🏗️ THÀNH PHẦN CHỉ TIẾT (DETAILED COMPONENTS)

### 4.1 Model - Note.dart

**Đặc tả:**
- Properties: `id` (UUID), `title`, `content`, `createdAt`, `updatedAt`
- Methods: `toJson()`, `fromJson()`, `toMap()`, `fromMap()`
- Priority: Imprint toJson/fromJson for serialization

```dart
class Note {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  
  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });
  
  // JSON Serialization
  Map<String, dynamic> toJson() { ... }
  factory Note.fromJson(Map<String, dynamic> json) { ... }
  
  // CopyWith for immutability
  Note copyWith({ ... }) { ... }
}
```

### 4.2 Service - NoteService.dart

**Chức năng:**
- `loadAllNotes()` - Đọc tất cả notes từ SharedPreferences
- `saveNote(Note note)` - Lưu note (create/update)
- `deleteNote(String id)` - Xóa note theo ID
- `searchNotes(String query)` - Tìm kiếm theo title/content
- `clearAll()` - Xóa toàn bộ (dùng cho test)

**Caching Strategy:**
- Lưu vào memory cache khi load
- Sync với SharedPreferences độc lập
- Chỉ write/read khi cần thiết

### 4.3 Screens

#### A. **Home Screen (HomeScreen.dart)**
**Responsibilities:**
- Display note list / empty state
- Handle search filtering
- Manage note deletion
- Navigate to edit screen
- Auto-refresh on return

**State Management:**
```
State Variables:
- List<Note> allNotes          # Tất cả notes từ storage
- List<Note> filteredNotes     # Notes sau khi filter
- String searchQuery           # Từ khóa tìm kiếm hiện tại

Key Methods:
- _loadNotes()                 # Gọi NoteService.loadAllNotes()
- _filterNotes(String query)   # Real-time filter
- _deleteNote(String id)       # Bật dialog, confirmdelete
- _navigateToEdit()            # Navigator.push to EditScreen
```

**UI Components:**
- AppBar: "Smart Note - [Họ tên] - [Mã SV]"
- SearchBar: TextField với icon filter
- NoteList: GridView.builder (2 columns, masonry layout)
- EmptyState: Lottie animation + text nếu rỗng
- FAB: FloatingActionButton(+)
- DeleteDialog: Confirmation trước khi xóa

#### B. **Edit Screen (EditScreen.dart)**
**Responsibilities:**
- Create new note or edit existing
- Auto-save on back navigation
- Update timestamp
- Minimal UI (white paper style)

**State Management:**
```
State Variables:
- TextEditingController titleController
- TextEditingController contentController
- DateTime lastModified
- Note? existingNote              # null nếu tạo mới

Key Methods:
- _autoSave()                   # Gọi khi back/exit
- _updateTimestamp()            # Set DateTime.now()
- WillPopScope hook             # Capture back button
```

**UI Components:**
- AppBar: Back button + title
- TitleField: Single-line, no border
- ContentField: Multi-line, expandable
- Auto-save indicator (optional)
- Borderless TextFields

### 4.4 Widgets

#### **NoteCard.dart**
- Rounded corners, light shadow
- Title (bold, 1 line max, ellipsis)
- Content preview (3 lines max, ellipsis)
- Timestamp (dd/MM/yyyy HH:mm)
- Swipe to delete action
- OnTap → Edit screen

#### **SearchBar.dart**
- Rounded, underlined input
- Magnifying glass icon
- Real-time onChange callback
- Clear button (X icon)

#### **EmptyState.dart**
- Center image/illustration
- Text: "Bạn chưa có ghi chú nào, hãy tạo mới nhé!"
- Suggest FAB button

#### **DeleteDialog.dart**
- AlertDialog with title, content, actions
- "Bạn có chắc chắn muốn xóa ghi chú này không?"
- Cancel + Delete buttons

---

## 5. 🎨 YÊU CẦU GIAO DIỆN (UI/UX SPECIFICATIONS)

### 5.1 Home Screen Layout
```
┌─────────────────────────────────┐
│ Smart Note - [Tên] - [Mã SV]   │ ← AppBar
├─────────────────────────────────┤
│ 🔍 Tìm ghi chú...              │ ← Search Bar
├──────────────┬──────────────────┤
│              │                  │
│  Note Card   │   Note Card      │ ← 2-column grid
│  +Shadow     │   +Shadow        │   Masonry layout
├──────┬───────┴──────┬───────────┤
│ Card │              │   Card    │ ← Different heights
│ 1    │              │   2       │
└──────┴────────┬─────┴───────────┘
               │
         ⊕ FAB │  ← Floating Action Button
```

### 5.2 Note Card Design
```
┌─────────────────────────────┐
│ Tiêu đề (1 line, bold)...    │ ← Ellipsis if > width
│                             │
│ Nội dung tóm tắt (3 lines.. │ ← Lighter color
│ Tập trung vào ý chính      │
│ khi người dùng xem nhanh   │
│                             │
│          dd/MM/yyyy HH:mm ⌚ │ ← Right-aligned
└─────────────────────────────┘
```

### 5.3 Edit Screen Layout
```
┌─────────────────────────────┐
│ ← Quay lại│        (no title)│ ← AppBar (minimal)
├─────────────────────────────┤
│ Nhập tiêu đề ghi chú...      │ ← Title (no border)
│                             │
├─────────────────────────────┤
│                             │
│ Nhập nội dung...            │ ← Content (multi-line)
│                             │
│                             │
│                             │
│                             │
│                             │ ← Auto-expand height
│                             │
└─────────────────────────────┘
```

### 5.4 Delete Action - Swipe
```
┌─────────────────────────────────┐
│ ← Swipe direction             │
│                               │
├─────────────────────┬──────────┤
│    Note Content    │ 🗑️ RED │  ← Red background
│                     │ DELETE │  ← Trash icon
└─────────────────────┴──────────┘
     ↓ Tap delete
     OR release swipe
     ↓
   [DIALOG CONFIRMATION]
```

### 5.5 Empty State
```
┌─────────────────────────────┐
│                             │
│        📋 (Illustration)    │ ← Muted icon/image
│                             │
│   Bạn chưa có ghi chú nào,  │
│    hãy tạo mới nhé!        │
│                             │
│        [+ Thêm Mới]        │ ← Suggest FAB
│                             │
└─────────────────────────────┘
```

---

## 6. 💾 PERSISTENCE & DATA MANAGEMENT

### 6.1 SharedPreferences Storage
```
Key: "notes_list"
Value: JSON String
   [
     {
       "id": "uuid-1",
       "title": "Ghi chú 1",
       "content": "Nội dung...",
       "createdAt": "2026-02-24T10:30:00.000Z",
       "updatedAt": "2026-02-24T11:45:00.000Z"
     },
     {
       "id": "uuid-2",
       ...
     }
   ]
```

### 6.2 Lifecycle Flow
```
App Start:
  1. main() → runApp(MyApp)
  2. MyApp init → WidgetsBinding.instance.addObserver()
  3. HomeScreen.initState() → _loadNotes()
  4. _loadNotes() → NoteService.loadAllNotes()
  5. NoteService.loadAllNotes():
     - SharedPreferences.getInstance()
     - Get string from key "notes_list"
     - jsonDecode() → List<Map>
     - map to List<Note> via fromJson()
     - Return list

Create/Edit Note:
  1. User types in EditScreen
  2. Press back button / WillPopScope
  3. _autoSave() called
  4. Create Note object with timestamp
  5. NoteService.saveNote(note)
  6. note.toJson() → Map<String, dynamic>
  7. Add/Update in list
  8. jsonEncode() → String
  9. SharedPreferences.setString("notes_list", jsonString)
  10. Navigator.pop() → Return to HomeScreen
  11. HomeScreen.didPopNext() → setState(() => _loadNotes())

Delete Note:
  1. Swipe action triggered
  2. ShowConfirmDialog()
  3. User confirms
  4. NoteService.deleteNote(id)
  5. Remove from list
  6. jsonEncode() updated list
  7. SharedPreferences.setString("notes_list", jsonString)
  8. setState to refresh UI
```

---

## 7. 🧪 TESTING CHECKLIST (KỲ VỌNG KIỂM THỬ)

### 7.1 Functional Testing
- [ ] Create note → Saved in storage → Appears in list
- [ ] Edit note → Update timestamp → Changes persisted
- [ ] Delete note → Confirm dialog → Item removed → Storage updated
- [ ] Search bar → Filter works real-time → Results update instantly
- [ ] Back button → Auto-save works → Data not lost
- [ ] Empty state → Display correctly → FAB still visible

### 7.2 Persistence Testing (CRITICAL)
- [ ] Create note → Close app completely → Reopen → Data still there ✅
- [ ] Kill app from multitasking → Reopen → All notes intact ✅
- [ ] Restart device emulator → App data preserved ✅
- [ ] Multiple creations → All saved correctly ✅

### 7.3 UI/UX Testing
- [ ] 2-column grid layout displays correctly
- [ ] Note cards have proper shadow & border radius
- [ ] Text overflow handled with ellipsis
- [ ] Timestamp format correct (dd/MM/yyyy HH:mm)
- [ ] Search bar is visible & functional
- [ ] FAB is accessible
- [ ] Swipe delete action is smooth
- [ ] Navigation animations are smooth

### 7.4 Edge Cases
- [ ] Very long title → Ellipsis applied
- [ ] Empty content → Still saveable
- [ ] Rapid create/delete → No data corruption
- [ ] Large number of notes (50+) → Performance OK
- [ ] Special characters in content → Properly encoded/decoded

---

## 8. 🛠️ DEPENDENCIES & PACKAGES

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.0.0      # Local storage
  intl: ^0.19.0                   # Date formatting
  uuid: ^4.0.0                    # Generate unique IDs
  provider: ^6.0.0                # State management (optional)
  flutter_slidable: ^3.0.0        # Swipe to delete
  lottie: ^2.0.0                  # Animations (optional)

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_linter: ^3.0.0
```

---

## 9. 📋 IMPLEMENTATION ROADMAP

### Phase 1: Foundation (Day 1)
- [ ] Create Flutter project structure
- [ ] Design Note model with JSON serialization
- [ ] Implement NoteService with SharedPreferences
- [ ] Create basic screen layouts

### Phase 2: Core Features (Day 2)
- [ ] Implement HomeScreen with note list
- [ ] Implement EditScreen with auto-save
- [ ] Setup navigation & routing
- [ ] Test JSON encoding/decoding

### Phase 3: UI Polish (Day 3)
- [ ] Add search functionality
- [ ] Implement swipe-to-delete
- [ ] Design note cards & empty state
- [ ] Add animations & transitions

### Phase 4: Testing & Refinement (Day 4)
- [ ] Functional testing
- [ ] Persistence testing (kill app test)
- [ ] Edge case handling
- [ ] Performance optimization
- [ ] Final UI adjustments

---

## 10. 📱 KEY TECHNICAL DECISIONS

### 2.1 Why SharedPreferences?
✅ Simple key-value storage
✅ No database setup needed
✅ Perfect for offline app
✅ Built-in serialization support

### 2.2 Why JSON Serialization?
✅ Human-readable
✅ Language-agnostic
✅ Easy debugging
✅ Compatible with APIs (future enhancement)

### 2.3 State Management Approach
✅ Built-in setState() for simplicity
✅ Can upgrade to Provider/BLoC later
✅ Suitable for app size

---

## 11. 🎓 LEARNING OUTCOMES

Sau khi hoàn thành dự án này, học viên sẽ:
✅ Biết cách thiết kế Model và JSON serialization
✅ Thành thạo SharedPreferences cho offline storage
✅ Hiểu Navigation & routing trong Flutter
✅ Quản lý async operations (auto-save)
✅ Xây dựng responsive UI với custom widgets
✅ Tối ưu hóa performance cho large datasets
✅ Viết clean, maintainable code

---

**Version:** 1.0  
**Last Updated:** 24/02/2026  
**Status:** Ready for Implementation ✅
