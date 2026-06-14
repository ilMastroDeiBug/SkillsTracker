import '../entities/gym_exercise.dart';
import '../entities/gym_set.dart';

/// Contract for gym data access.
///
/// Manages both [GymExercise] and [GymSet] entities,
/// as they are tightly coupled in the domain model.
abstract class GymRepository {
  // ── Exercises ──

  /// Retrieves all exercises for a given [dailyLogId].
  Future<List<GymExercise>> getExercisesByDailyLogId(String dailyLogId);

  /// Persists a [GymExercise]. Creates or updates (upsert).
  Future<GymExercise> saveExercise(GymExercise exercise);

  /// Deletes an exercise and all its associated sets (cascade).
  Future<void> deleteExercise(String exerciseId);

  // ── Sets ──

  /// Retrieves all sets for a given [exerciseId], ordered by set number.
  Future<List<GymSet>> getSetsByExerciseId(String exerciseId);

  /// Persists a [GymSet]. Creates or updates (upsert).
  Future<GymSet> saveSet(GymSet set);

  /// Deletes a specific set.
  Future<void> deleteSet(String setId);
}
