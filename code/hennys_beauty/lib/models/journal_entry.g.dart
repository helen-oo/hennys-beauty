// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JournalEntry _$JournalEntryFromJson(Map<String, dynamic> json) => JournalEntry(
  id: json['id'] as String? ?? '',
  createdAt: DateTime.parse(json['date'] as String),
  rating: (json['rating'] as num?)?.toInt() ?? 1,
  notes: json['notes'] as String? ?? '',
  photo: json['photo'] as String?,
  products:
      (json['products'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$JournalEntryToJson(JournalEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.createdAt.toIso8601String(),
      'rating': instance.rating,
      'notes': instance.notes,
      'photo': instance.photo,
      'products': instance.products,
    };
