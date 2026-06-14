import 'package:equatable/equatable.dart';

/// Represents lifestyle tracking data for a specific day.
///
/// Linked to a [DailyLog] via [dailyLogId].
/// Tracks intimacy, drinks, and general experiences with ratings and notes.
class LifestyleLog extends Equatable {
  final String id;
  final String dailyLogId;
  final int? intimacyRating;
  final String? intimacyNotes;
  final int? drinksCount;
  final int? experienceRating;
  final String? experienceNotes;
  final DateTime? createdAt;

  const LifestyleLog({
    required this.id,
    required this.dailyLogId,
    this.intimacyRating,
    this.intimacyNotes,
    this.drinksCount,
    this.experienceRating,
    this.experienceNotes,
    this.createdAt,
  });

  LifestyleLog copyWith({
    String? id,
    String? dailyLogId,
    int? intimacyRating,
    String? intimacyNotes,
    int? drinksCount,
    int? experienceRating,
    String? experienceNotes,
    DateTime? createdAt,
  }) {
    return LifestyleLog(
      id: id ?? this.id,
      dailyLogId: dailyLogId ?? this.dailyLogId,
      intimacyRating: intimacyRating ?? this.intimacyRating,
      intimacyNotes: intimacyNotes ?? this.intimacyNotes,
      drinksCount: drinksCount ?? this.drinksCount,
      experienceRating: experienceRating ?? this.experienceRating,
      experienceNotes: experienceNotes ?? this.experienceNotes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory LifestyleLog.fromMap(Map<String, dynamic> map) {
    return LifestyleLog(
      id: map['id'] as String,
      dailyLogId: map['daily_log_id'] as String,
      intimacyRating: map['intimacy_rating'] as int?,
      intimacyNotes: map['intimacy_notes'] as String?,
      drinksCount: map['drinks_count'] as int?,
      experienceRating: map['experience_rating'] as int?,
      experienceNotes: map['experience_notes'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'daily_log_id': dailyLogId,
      'intimacy_rating': intimacyRating,
      'intimacy_notes': intimacyNotes,
      'drinks_count': drinksCount,
      'experience_rating': experienceRating,
      'experience_notes': experienceNotes,
    };
  }

  @override
  List<Object?> get props => [
        id,
        dailyLogId,
        intimacyRating,
        intimacyNotes,
        drinksCount,
        experienceRating,
        experienceNotes,
      ];
}
