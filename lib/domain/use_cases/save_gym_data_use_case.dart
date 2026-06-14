import '../entities/gym_exercise.dart';
import '../entities/gym_set.dart';
import '../repositories/gym_repository.dart';

/// Persists gym exercise and set data.
class SaveGymDataUseCase {
  final GymRepository _repository;

  const SaveGymDataUseCase(this._repository);

  /// Saves an exercise.
  Future<GymExercise> saveExercise(GymExercise exercise) {
    return _repository.saveExercise(exercise);
  }

  /// Saves a set.
  Future<GymSet> saveSet(GymSet set) {
    return _repository.saveSet(set);
  }

  /// Deletes an exercise and its sets.
  Future<void> deleteExercise(String exerciseId) {
    return _repository.deleteExercise(exerciseId);
  }

  /// Deletes a single set.
  Future<void> deleteSet(String setId) {
    return _repository.deleteSet(setId);
  }
}
