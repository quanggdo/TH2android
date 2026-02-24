import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_note_app/models/note.dart';
import 'package:smart_note_app/services/note_service.dart';

void main() {
  group('NoteService Tests', () {
    setUp(() {
      // Set up mock SharedPreferences for testing
      SharedPreferences.setMockInitialValues({});
    });

    tearDown(() {
      // Clean up after each test
      final service = NoteService();
      service.reset();
    });

    test('initialize() sets isInitialized to true', () async {
      final service = NoteService();
      expect(service.isInitialized, equals(false));

      await service.initialize();
      expect(service.isInitialized, equals(true));
    });

    test('getAllNotes() returns empty list initially', () async {
      final service = NoteService();
      final notes = await service.getAllNotes();

      expect(notes, isEmpty);
    });

    test('saveNote() and getAllNotes() work together', () async {
      final service = NoteService();
      final note = Note(
        title: 'Test Note',
        content: 'Test Content',
      );

      await service.saveNote(note);
      final notes = await service.getAllNotes();

      expect(notes.length, equals(1));
      expect(notes.first.title, equals('Test Note'));
    });

    test('deleteNote() removes note from list', () async {
      final service = NoteService();
      final note = Note(id: 'test-id', title: 'To Delete', content: 'Content');

      await service.saveNote(note);
      expect(await service.getAllNotes(), hasLength(1));

      await service.deleteNote('test-id');
      expect(await service.getAllNotes(), isEmpty);
    });

    test('searchNotes() finds notes by title', () async {
      final service = NoteService();
      
      await service.saveNote(Note(title: 'Flutter Guide', content: 'Learn Flutter'));
      await service.saveNote(Note(title: 'Dart Tutorial', content: 'Learn Dart'));
      await service.saveNote(Note(title: 'React Guide', content: 'Learn React'));

      final results = await service.searchNotes('Guide');
      expect(results.length, equals(2));
    });

    test('searchNotes() finds notes by content', () async {
      final service = NoteService();
      
      await service.saveNote(Note(title: 'Title 1', content: 'Flutter is awesome'));
      await service.saveNote(Note(title: 'Title 2', content: 'Dart is powerful'));

      final results = await service.searchNotes('awesome');
      expect(results.length, equals(1));
      expect(results.first.title, equals('Title 1'));
    });

    test('searchNotes() is case-insensitive', () async {
      final service = NoteService();
      final note = Note(title: 'FLUTTER', content: 'Test');

      await service.saveNote(note);
      final results = await service.searchNotes('flutter');

      expect(results.length, equals(1));
    });

    test('getNotesCount() returns correct count', () async {
      final service = NoteService();
      
      expect(await service.getNotesCount(), equals(0));
      
      await service.saveNote(Note(title: 'Note 1', content: ''));
      expect(await service.getNotesCount(), equals(1));
      
      await service.saveNote(Note(title: 'Note 2', content: ''));
      expect(await service.getNotesCount(), equals(2));
    });

    test('getNoteById() returns correct note', () async {
      final service = NoteService();
      final note = Note(id: 'unique-id', title: 'Test', content: 'Content');

      await service.saveNote(note);
      final retrieved = await service.getNoteById('unique-id');

      expect(retrieved, isNotNull);
      expect(retrieved!.title, equals('Test'));
    });

    test('getNoteById() returns null for non-existent note', () async {
      final service = NoteService();
      final retrieved = await service.getNoteById('non-existent');

      expect(retrieved, isNull);
    });

    test('clearAll() removes all notes', () async {
      final service = NoteService();
      
      await service.saveNote(Note(title: 'Note 1', content: ''));
      await service.saveNote(Note(title: 'Note 2', content: ''));
      
      expect(await service.getAllNotes(), hasLength(2));
      
      await service.clearAll();
      expect(await service.getAllNotes(), isEmpty);
    });

    test('saveNote() maintains newest first order', () async {
      final service = NoteService();
      
      final note1 = Note(title: 'First Note', content: '');
      await Future.delayed(const Duration(milliseconds: 10));
      final note2 = Note(title: 'Second Note', content: '');
      
      await service.saveNote(note1);
      await service.saveNote(note2);
      
      final notes = await service.getAllNotes();
      expect(notes.first.title, equals('Second Note')); // Newest first
    });
  });
}
