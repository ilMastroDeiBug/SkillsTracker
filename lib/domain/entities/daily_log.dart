import 'package:equatable/equatable.dart';

/// Represents a single day's core log entry.
///
/// This is the central entity around which all daily modules revolve.
/// Each [DailyLog] is unique per date and holds the mood score and
/// an optional free-text daily report.
class DailyLog extends Equatable {
  final String id;
  final DateTime date;
  final int? moodScore;
  final String? dailyReport;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const DailyLog({
    required this.id,
    required this.date,
    this.moodScore,
    this.dailyReport,
    this.createdAt,
    this.updatedAt,
  });

  /// Creates a copy with the given fields replaced.
  DailyLog copyWith({
    String? id,
    DateTime? date,
    int? moodScore,
    String? dailyReport,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DailyLog(
      id: id ?? this.id,
      date: date ?? this.date,
      moodScore: moodScore ?? this.moodScore,
      dailyReport: dailyReport ?? this.dailyReport,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Deserializes from a JSON map (used at the data layer boundary).
  factory DailyLog.fromMap(Map<String, dynamic> map) {
    return DailyLog(
      id: map['id'] as String,
      date: DateTime.parse(map['date'] as String),
      moodScore: map['mood_score'] as int?,
      dailyReport: map['daily_report'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }

  /// Serializes to a JSON map for persistence.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
      'mood_score': moodScore,
      'daily_report': dailyReport,
    };
  }

  @override
  List<Object?> get props => [id, date, moodScore, dailyReport];
}
