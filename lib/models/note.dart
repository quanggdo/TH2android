import 'package:uuid/uuid.dart';

/// Note model representing a single note with JSON serialization support
class Note {
  /// Unique identifier (UUID v4)
  final String id;

  /// Note title (required)
  final String title;

  /// Note content (can be empty)
  final String content;

  /// Creation timestamp (immutable)
  final DateTime createdAt;

  /// Last modification timestamp (updatable)
  final DateTime updatedAt;

  /// Color tag for visual organization (optional)
  final String? colorTag;

  /// Archive status (default: false)
  final bool isArchived;

  /// Constructor with optional ID and timestamp parameters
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

  /// Convert Note to JSON format
  /// Returns a map suitable for JSON encoding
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

  /// Create a Note from JSON data
  /// Handles null values gracefully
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

  /// Create a copy of this Note with optional field overrides
  /// Useful for immutableity pattern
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
  String toString() => 'Note(id: $id, title: $title, createdAt: $createdAt)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Note &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          content == other.content &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      content.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;
}
