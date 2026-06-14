import '../entities/gym_exercise.dart';
import '../entities/gym_set.dart';
import '../repositories/gym_repository.dart';

/// Retrieves all exercises and their sets for a daily log.
class GetGymDataUseCase {
  final GymRepository _repository;

  const GetGymDataUseCase(this._repository);

  /// Returns a map of exercises to their sets for [dailyLogId].
  Future<Map<GymExercise, List<GymSet>>> call(String dailyLogId) async {
    final exercises = await _repository.getExercisesByDailyLogId(dailyLogId);
    final result = <GymExercise, List<GymSet>>{};

    for (final exercise in exercises) {
      final sets = await _repository.getSetsByExerciseId(exercise.id);
      result[exercise] = sets;
    }

    return result;
  }
}
