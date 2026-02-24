# ✅ SMART NOTE - Implementation Checklist

**Version:** 1.0  
**Date:** 24/02/2026  
**Status:** Ready for Development

---

## 📋 PROJECT SETUP PHASE

- [ ] **Clone repository / Create new Flutter project**
  - [ ] Initialize Flutter project: `flutter create smart_note_app`
  - [ ] Navigate to project: `cd smart_note_app`
  - [ ] Remove example tests
  
- [ ] **Configure dependencies**
  - [ ] Update `pubspec.yaml` with required packages
  - [ ] Run `flutter pub get`
  - [ ] Verify all packages installed

- [ ] **Setup project structure**
  - [ ] Create folder hierarchy (lib/models, lib/screens, etc.)
  - [ ] Create placeholder files
  - [ ] Setup assets folder

- [ ] **Configure IDE**
  - [ ] Setup Flutter extension (VS Code / Android Studio)
  - [ ] Configure formatters & linters
  - [ ] Setup emulator / physical device

---

## 🏗️ FOUNDATION LAYER - MODELS & SERVICES

### Phase 1A: Data Model

- [ ] **Create Note Model** (`lib/models/note.dart`)
  - [ ] Define Note class with all required fields
  - [ ] Implement constructor
  - [ ] Implement `toJson()` method
  - [ ] Implement `fromJson()` factory constructor
  - [ ] Implement `copyWith()` method
  - [ ] Add operator overrides (`==`, `hashCode`)
  - [ ] Add `toString()` method
  - [ ] ✅ Test JSON serialization/deserialization

- [ ] **Verify Model Works**
  - [ ] Test manual JSON encoding
  - [ ] Test JSON decoding
  - [ ] Verify all fields preserved

### Phase 1B: Service Layer

- [ ] **Create NoteService** (`lib/services/note_service.dart`)
  - [ ] Implement singleton pattern
  - [ ] Implement `initialize()` method
  - [ ] Implement `getAllNotes()` method
  - [ ] Implement `saveNote()` method
  - [ ] Implement `deleteNote()` method
  - [ ] Implement `searchNotes()` method
  - [ ] Implement `_persistToStorage()` private method
  - [ ] Implement error handling & try-catch
  - [ ] Add caching strategy

- [ ] **Test NoteService**
  - [ ] Create test note
  - [ ] Save and retrieve
  - [ ] Verify data in SharedPreferences
  - [ ] Test delete operation
  - [ ] Test search functionality
  - [ ] Test persistence after app restart

---

## 🎨 PRESENTATION LAYER - UI & WIDGETS

### Phase 2A: Configuration & Constants

- [ ] **Create Constants** (`lib/utils/constants.dart`)
  - [ ] Define `AppConstants` class
  - [ ] Define `AppStrings` (Vietnamese strings)
  - [ ] Define `AppColors` palette
  - [ ] Document all constants

- [ ] **Create Extensions** (`lib/utils/extensions.dart`)
  - [ ] Add date formatting helper
  - [ ] Add string extensions if needed

### Phase 2B: Base Widgets

- [ ] **Create NoteCard Widget** (`lib/screens/widgets/note_card.dart`)
  - [ ] Design card layout
  - [ ] Implement title display (bold, max 1 line, ellipsis)
  - [ ] Implement content preview (max 3 lines, ellipsis)
  - [ ] Show timestamp (dd/MM/yyyy HH:mm format)
  - [ ] Integrate Slidable for swipe action
  - [ ] Implement onTap callback
  - [ ] Style with shadow & border radius

- [ ] **Create SearchBar Widget** (`lib/screens/widgets/search_bar.dart`)
  - [ ] Design search input field
  - [ ] Add magnifying glass icon
  - [ ] Add clear button (X icon)
  - [ ] Implement real-time onChanged callback
  - [ ] Style with rounded corners

- [ ] **Create EmptyStateWidget** (`lib/screens/widgets/empty_state_widget.dart`)
  - [ ] Design empty state layout
  - [ ] Add illustration/icon
  - [ ] Add text message ("Bạn chưa có ghi chú nào...")
  - [ ] Add "Tạo mới" button

- [ ] **Create DeleteConfirmationDialog** (`lib/screens/widgets/delete_confirmation.dart`)
  - [ ] Design dialog with title & message
  - [ ] Show note title to be deleted
  - [ ] Implement Cancel & Delete buttons
  - [ ] Implement confirmCallback

---

## 📱 SCREENS IMPLEMENTATION

### Phase 3A: HomeScreen

- [ ] **Create HomeScreen** (`lib/screens/home_screen.dart`)
  - [ ] Define StatefulWidget class
  - [ ] Declare state variables:
    - [ ] `_noteService`
    - [ ] `_allNotes` list
    - [ ] `_filteredNotes` list
    - [ ] `_searchQuery` string
    - [ ] `_isLoading` boolean
  
  - [ ] Implement `initState()` lifecycle
    - [ ] Call `_loadNotes()`
  
  - [ ] Implement `_loadNotes()` method
    - [ ] Show loading indicator
    - [ ] Call `NoteService.getAllNotes()`
    - [ ] Update state with fetched notes
    - [ ] Handle errors with snackbar
  
  - [ ] Implement `_onSearchChanged()` method
    - [ ] Filter notes by query
    - [ ] Update `_filteredNotes`
    - [ ] Trigger rebuild
  
  - [ ] Implement `_deleteNote()` method
    - [ ] Show confirmation dialog
    - [ ] Call service to delete
    - [ ] Refresh list
    - [ ] Show success message
  
  - [ ] Implement navigation methods
    - [ ] `_navigateToEditScreen()`
    - [ ] Handle navigation result
    - [ ] Refresh list after edit
  
  - [ ] Build UI layout
    - [ ] AppBar with title
    - [ ] SearchBar widget
    - [ ] GridView with 2 columns (Staggered)
    - [ ] NoteCard items with callbacks
    - [ ] EmptyState when list is empty
    - [ ] FAB button for new note
  
  - [ ] ✅ Test and verify:
    - [ ] Display notes correctly
    - [ ] Search filters in real-time
    - [ ] Navigate to edit screen
    - [ ] Refresh after edit

### Phase 3B: EditScreen

- [ ] **Create EditScreen** (`lib/screens/edit_screen.dart`)
  - [ ] Define StatefulWidget with optional `Note` parameter
  - [ ] Declare state variables:
    - [ ] `_titleController`
    - [ ] `_contentController`
    - [ ] `_currentNote`
    - [ ] `_noteService`
  
  - [ ] Implement `initState()` lifecycle
    - [ ] Initialize controllers based on note parameter
    - [ ] Set up for create or edit mode
  
  - [ ] Implement `dispose()` lifecycle
    - [ ] Dispose controllers
  
  - [ ] Implement `_autoSave()` method
    - [ ] Create updated Note object
    - [ ] Update timestamp
    - [ ] Validate (not both empty)
    - [ ] Call `NoteService.saveNote()`
    - [ ] Handle errors
    - [ ] Return result to previous screen
  
  - [ ] Implement WillPopScope
    - [ ] Intercept back button
    - [ ] Trigger `_autoSave()`
  
  - [ ] Build UI layout
    - [ ] Minimal AppBar (no title)
    - [ ] Back button to trigger auto-save
    - [ ] Title TextField (no border, bold)
    - [ ] Content TextField (multiline, expanding)
    - [ ] Clean white paper style
  
  - [ ] ✅ Test and verify:
    - [ ] Create new note
    - [ ] Edit existing note
    - [ ] Auto-save on back
    - [ ] Timestamp updates
    - [ ] Keyboard handling

---

## 🔧 CONFIGURATION & SETUP

### Phase 4A: App Configuration

- [ ] **Create main.dart** 
  - [ ] Import MaterialApp
  - [ ] Setup theme (colors, typography)
  - [ ] Define routes (if needed)
  - [ ] Initialize services
  - [ ] Run app

- [ ] **Create pubspec.yaml**
  - [ ] Add all required dependencies
  - [ ] Configure assets path
  - [ ] Set up app metadata

---

## 🧪 TESTING & VERIFICATION

### Phase 5A: Unit Tests

- [ ] **Model Tests** (`test/models/note_test.dart`)
  - [ ] Test `toJson()` method
  - [ ] Test `fromJson()` method
  - [ ] Test data preservation
  - [ ] Test edge cases (empty strings, special characters)

- [ ] **Service Tests** (`test/services/note_service_test.dart`)
  - [ ] Test initialize()
  - [ ] Test save note
  - [ ] Test retrieve notes
  - [ ] Test delete note
  - [ ] Test search functionality
  - [ ] Test persistence

### Phase 5B: Manual Testing

- [ ] **Functional Testing**
  - [ ] [ ] Create a note → View in list
  - [ ] [ ] Edit a note → See changes
  - [ ] [ ] Delete a note → Confirmation works
  - [ ] [ ] Search notes → Real-time filtering
  - [ ] [ ] Empty state → Display correct UI

- [ ] **Persistence Testing (CRITICAL)**
  - [ ] [ ] Create note → Close app → Reopen → Data exists
  - [ ] [ ] Kill app from multitasking → Data persists
  - [ ] [ ] Create multiple notes → All recovered
  - [ ] [ ] Edit note → Changes persisted
  - [ ] [ ] Delete note → Deletion persisted

- [ ] **UI/UX Testing**
  - [ ] [ ] 2-column grid layout displays
  - [ ] [ ] Cards have proper styling
  - [ ] [ ] Text overflow with ellipsis works
  - [ ] [ ] Timestamp formatted correctly
  - [ ] [ ] Search bar visible & responsive
  - [ ] [ ] FAB accessible
  - [ ] [ ] Swipe delete smooth
  - [ ] [ ] Navigation transitions smooth

- [ ] **Edge Case Testing**
  - [ ] [ ] Very long title → Ellipsis applied
  - [ ] [ ] Empty content → Still saves
  - [ ] [ ] Special characters → Encode/decode OK
  - [ ] [ ] Rapid create/delete → No bugs
  - [ ] [ ] Many notes (50+) → Performance OK

- [ ] **Browser/Device Testing**
  - [ ] [ ] Test on Android emulator
  - [ ] [ ] Test on iOS simulator (if available)
  - [ ] [ ] Test on physical device (if available)
  - [ ] [ ] Test with different screen sizes

---

## 📦 DEPLOYMENT & FINALIZATION

- [ ] **Code Cleanup**
  - [ ] Remove debug print statements
  - [ ] Remove unused imports
  - [ ] Apply code formatting
  - [ ] Run analyzer: `flutter analyze`

- [ ] **Documentation**
  - [ ] Update README.md with setup instructions
  - [ ] Add API documentation comments
  - [ ] Document configuration options

- [ ] **Final Build**
  - [ ] Run `flutter pub get`
  - [ ] Run `flutter clean`
  - [ ] Run tests: `flutter test`
  - [ ] Build debug APK: `flutter build apk --debug`
  - [ ] Verify no build errors

- [ ] **Commit & Push**
  - [ ] Commit code to repository
  - [ ] Push to remote
  - [ ] Tag release version

---

## 📊 PROGRESS TRACKING

### Completion Status
```
Phase 1 (Foundation):     ░░░░░░░░░░ 0%
Phase 2 (UI Components):  ░░░░░░░░░░ 0%
Phase 3 (Screens):        ░░░░░░░░░░ 0%
Phase 4 (Configuration):  ░░░░░░░░░░ 0%
Phase 5 (Testing):        ░░░░░░░░░░ 0%

OVERALL:                  ░░░░░░░░░░ 0%
```

### Estimated Timeline
- **Phase 1:** 2-3 hours
- **Phase 2:** 3-4 hours
- **Phase 3:** 4-5 hours
- **Phase 4:** 1-2 hours
- **Phase 5:** 2-3 hours

**Total Estimated Time:** 12-17 hours

---

## 🎯 SUCCESS CRITERIA

### Code Quality
- [ ] No compilation errors
- [ ] All warnings resolved
- [ ] Code formatted consistently
- [ ] Comments where needed

### Functionality
- [ ] All features working as specified
- [ ] No data loss on app exit
- [ ] Search accurate and real-time
- [ ] Swipe delete with confirmation

### Performance
- [ ] App launches < 2s
- [ ] List loads instantly
- [ ] Search results appear immediately
- [ ] No jank/lag

### User Experience
- [ ] Intuitive navigation
- [ ] Clear visual hierarchy
- [ ] Helpful error messages
- [ ] Smooth animations

---

## 🆘 TROUBLESHOOTING QUICK REFERENCE

| Issue | Solution |
|-------|----------|
| Data not saving | Check SharedPrefs initialization |
| JSON decode error | Verify JSON format & error handling |
| UI not updating | Check setState() calls |
| App crashes on launch | Check dependencies & imports |
| Swipe not working | Ensure flutter_slidable installed |
| Grid not 2-column | Check staggered grid delegate |

---

## 📝 NOTES & COMMENTS

### Important Reminders
- Always initialize NoteService before use
- JSON serialization is critical for persistence
- Test with app killed (cold start)
- Validate all user inputs
- Handle null values gracefully

### Potential Enhancements (Future)
- Rich text editor (bold, italic, etc.)
- Note categories/tags
- Color-coded notes
- Backup to cloud
- Share note functionality
- Note reminders/notifications
- Dark mode support

---

**Document Status:** ✅ Ready for Use  
**Last Updated:** 24/02/2026  
**Version:** 1.0
