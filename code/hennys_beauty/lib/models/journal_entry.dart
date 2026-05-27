
// Represents a single daily skin journal entry.

class JournalEntry {
  // The unique identifier for the entry
  final String id;

  // The date this entry was created at
  final DateTime createdAt;

  // How the user's skin felt that day between 1 to 5
  final int skinFeeling;

  // Optional notes the user wrote about their skin that day
  final String notes;

  // The progress photo, null if no photo was taken
  final String? photo;


  // Creates a JournalEntry with all of its fields.
  // Parameters:
  //  - id: unique identifier for this entry
  //  - createdAt: the date this entry was created
  //  - skinFeeling: skin rating from 1 to 5
  //  - notes: optional notes about the user's skin
  //  - photo: the progress photo
  const JournalEntry({
    required this.id,
    required this.createdAt,
    required this.skinFeeling,
    this.notes = '',
    this.photo,
  });


  // Creates a JournalEntry from a JSON map loaded from SharedPreferences.
  // Parameters:
  //  - json: a map of key-value pairs previously saved by toJson()
  // Returns:
  //  - a JournalEntry reconstructed from the stored data
  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'] ?? '',
      createdAt: DateTime.parse(json['date']),
      skinFeeling: json['skinFeeling'] ?? 1,
      notes: json['notes'] ?? '',
      photo: json['photo'],
    );
  }


  // Converts this JournalEntry to a JSON map for SharedPreferences storage.
  // DateTime is encoded as an ISO 8601 string so it can be stored as text.
  // Returns:
  //  - a map of key-value pairs representing this entry
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': createdAt.toIso8601String(),
      'skinFeeling': skinFeeling,
      'notes': notes,
      'photo': photo,
    };
  }
}