import 'package:flutter_test/flutter_test.dart';
import 'package:smart_note_app/models/note.dart';

void main() {
  group('Note Model Tests', () {
    test('Note.toJson() returns valid structure', () {
      final note = Note(
        title: 'Test Note',
        content: 'This is test content',
      );

      final json = note.toJson();

      expect(json['title'], equals('Test Note'));
      expect(json['content'], equals('This is test content'));
      expect(json['id'], isNotEmpty);
      expect(json['createdAt'], isNotNull);
      expect(json['updatedAt'], isNotNull);
    });

    test('Note.fromJson() reconstructs object correctly', () {
      final original = Note(
        id: 'test-id-123',
        title: 'Test Title',
        content: 'Test Content',
      );

      final json = original.toJson();
      final restored = Note.fromJson(json);

      expect(restored.id, equals(original.id));
      expect(restored.title, equals(original.title));
      expect(restored.content, equals(original.content));
    });

    test('Note.copyWith() creates independent copy', () {
      final original = Note(
        title: 'Original',
        content: 'Original content',
      );

      final updated = original.copyWith(title: 'Updated');

      expect(original.title, equals('Original'));
      expect(updated.title, equals('Updated'));
      expect(original.id, equals(updated.id)); // ID should remain same
    });

    test('Empty title and content handled in fromJson', () {
      final json = {
        'id': 'test-id',
        'title': '',
        'content': '',
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      };

      final note = Note.fromJson(json);

      expect(note.title, equals(''));
      expect(note.content, equals(''));
    });

    test('Note equality works correctly', () {
      final note1 = Note(id: 'same-id', title: 'Title', content: 'Content');
      final note2 = Note(id: 'same-id', title: 'Different', content: 'Different');

      expect(note1 == note2, equals(false)); // Different content/title
    });

    test('Note with null colorTag handled correctly', () {
      const json = {
        'id': 'test-id',
        'title': 'Title',
        'content': 'Content',
        'colorTag': null,
      };

      final note = Note.fromJson(json);
      expect(note.colorTag, isNull);
    });

    test('Note isArchived defaults to false', () {
      const json = {
        'id': 'test-id',
        'title': 'Title',
        'content': 'Content',
      };

      final note = Note.fromJson(json);
      expect(note.isArchived, equals(false));
    });
  });
}
