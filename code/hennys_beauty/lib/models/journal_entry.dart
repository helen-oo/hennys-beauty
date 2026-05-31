import 'package:json_annotation/json_annotation.dart';

part 'journal_entry.g.dart';

// Represents a single daily makeup journal entry.

@JsonSerializable()
class JournalEntry {
  // The unique identifier for the entry
  @JsonKey(defaultValue: '')
  final String id;

  // The date this entry was created.
  @JsonKey(name: 'date')
  final DateTime createdAt;

  // How the user's makeup look turned out, rated between 1 and 5
  @JsonKey(defaultValue: 1)
  final int rating;

  // Optional notes the user wrote about their makeup look that day
  @JsonKey(defaultValue: '')
  final String notes;

  // The progress photo, null if no photo was taken
  final String? photo;

  // The names of products that the user wore that day
  @JsonKey(defaultValue: <String>[])
  final List<String> products;

  // Creates a JournalEntry with all of its fields.
  // Parameters:
  //  - id: unique identifier for this entry
  //  - createdAt: the date this entry was created
  //  - rating: look rating from 1 to 5
  //  - notes: optional notes about the user's makeup look
  //  - photo: the progress photo
  //  - products: names of the makeup products
  JournalEntry({
    required this.id,
    required this.createdAt,
    required this.rating,
    this.notes = '',
    this.photo,
    this.products = const [],
  });

  factory JournalEntry.fromJson(Map<String, dynamic> json) =>
      _$JournalEntryFromJson(json);

  Map<String, dynamic> toJson() => _$JournalEntryToJson(this);
}