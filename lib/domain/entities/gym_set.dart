import 'package:equatable/equatable.dart';

/// Represents a single set within a gym exercise.
///
/// Linked to a [GymExercise] via [exerciseId].
/// Tracks set number, repetitions, and weight lifted.
class GymSet extends Equatable {
  final String id;
  final String exerciseId;
  final int setNumber;
  final int? reps;
  final double? weight;
  final DateTime? createdAt;

  const GymSet({
    required this.id,
    required this.exerciseId,
    required this.setNumber,
    this.reps,
    this.weight,
    this.createdAt,
  });

  GymSet copyWith({
    String? id,
    String? exerciseId,
    int? setNumber,
    int? reps,
    double? weight,
    DateTime? createdAt,
  }) {
    return GymSet(
      id: id ?? this.id,
      exerciseId: exerciseId ?? this.exerciseId,
      setNumber: setNumber ?? this.setNumber,
      reps: reps ?? this.reps,
      weight: weight ?? this.weight,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory GymSet.fromMap(Map<String, dynamic> map) {
    return GymSet(
      id: map['id'] as String,
      exerciseId: map['exercise_id'] as String,
      setNumber: map['set_number'] as int,
      reps: map['reps'] as int?,
      weight: (map['weight'] as num?)?.toDouble(),
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'exercise_id': exerciseId,
      'set_number': setNumber,
      'reps': reps,
      'weight': weight,
    };
  }

  @override
  List<Object?> get props => [id, exerciseId, setNumber, reps, weight];
}
