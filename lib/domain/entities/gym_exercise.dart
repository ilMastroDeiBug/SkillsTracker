import 'package:equatable/equatable.dart';

/// Represents a single exercise performed during a gym session.
///
/// Linked to a [DailyLog] via [dailyLogId].
/// Each exercise contains multiple [GymSet] entries.
class GymExercise extends Equatable {
  final String id;
  final String dailyLogId;
  final String exerciseName;
  final DateTime? createdAt;

  const GymExercise({
    required this.id,
    required this.dailyLogId,
    required this.exerciseName,
    this.createdAt,
  });

  GymExercise copyWith({
    String? id,
    String? dailyLogId,
    String? exerciseName,
    DateTime? createdAt,
  }) {
    return GymExercise(
      id: id ?? this.id,
      dailyLogId: dailyLogId ?? this.dailyLogId,
      exerciseName: exerciseName ?? this.exerciseName,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory GymExercise.fromMap(Map<String, dynamic> map) {
    return GymExercise(
      id: map['id'] as String,
      dailyLogId: map['daily_log_id'] as String,
      exerciseName: map['exercise_name'] as String,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'daily_log_id': dailyLogId,
      'exercise_name': exerciseName,
    };
  }

  @override
  List<Object?> get props => [id, dailyLogId, exerciseName];
}
