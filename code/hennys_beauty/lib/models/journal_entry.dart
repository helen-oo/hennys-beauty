
// Represents a single daily makeup journal entry.

class JournalEntry {
  // The unique identifier for the entry
  final String id;

  // The date this entry was created at
  final DateTime createdAt;

  // How the user's makeup look turned out, rated between 1 to 5
  final int rating;

  // Optional notes the user wrote about their makeup look that day
  final String notes;

  // The progress photo, null if no photo was taken
  final String? photo;


  // Creates a JournalEntry with all of its fields.
  // Parameters:
  //  - id: unique identifier for this entry
  //  - createdAt: the date this entry was created
  //  - rating: look rating from 1 to 5
  //  - notes: optional notes about the user's makeup look
  //  - photo: the progress photo
  JournalEntry({
    required this.id,
    required this.createdAt,
    required this.rating,
    this.notes = '',
    this.photo,
  });


  // Creates a JournalEntry from a JSON map loaded from a local JSON file.
  // Parameters:
  //  - json: a map of key-value pairs previously saved by toJson()
  // Returns:
  //  - a JournalEntry reconstructed from the stored data
  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'] ?? '',
      createdAt: DateTime.parse(json['date']),
      rating: json['rating'] ?? 1,
      notes: json['notes'] ?? '',
      photo: json['photo'],
    );
  }


  // Converts this JournalEntry to a JSON map for local file storage.
  // Returns:
  //  - a map of key-value pairs representing this entry
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': createdAt.toIso8601String(),
      'rating': rating,
      'notes': notes,
      'photo': photo,
    };
  }
}