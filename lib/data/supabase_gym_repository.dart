import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants.dart';
import '../domain/entities/gym_exercise.dart';
import '../domain/entities/gym_set.dart';
import '../domain/repositories/gym_repository.dart';

/// Supabase implementation of [GymRepository].
class SupabaseGymRepositoryImpl implements GymRepository {
  final SupabaseClient _client;

  const SupabaseGymRepositoryImpl(this._client);

  // ── Exercises ──

  @override
  Future<List<GymExercise>> getExercisesByDailyLogId(String dailyLogId) async {
    final response = await _client
        .from(AppConstants.gymExercisesTable)
        .select()
        .eq('daily_log_id', dailyLogId)
        .order('created_at');

    return response
        .map<GymExercise>((row) => GymExercise.fromMap(row))
        .toList();
  }

  @override
  Future<GymExercise> saveExercise(GymExercise exercise) async {
    final response = await _client
        .from(AppConstants.gymExercisesTable)
        .upsert(exercise.toMap())
        .select()
        .single();

    return GymExercise.fromMap(response);
  }

  @override
  Future<void> deleteExercise(String exerciseId) async {
    // Sets are deleted by cascade in the DB.
    await _client
        .from(AppConstants.gymExercisesTable)
        .delete()
        .eq('id', exerciseId);
  }

  // ── Sets ──

  @override
  Future<List<GymSet>> getSetsByExerciseId(String exerciseId) async {
    final response = await _client
        .from(AppConstants.gymSetsTable)
        .select()
        .eq('exercise_id', exerciseId)
        .order('set_number');

    return response.map<GymSet>((row) => GymSet.fromMap(row)).toList();
  }

  @override
  Future<GymSet> saveSet(GymSet set) async {
    final response = await _client
        .from(AppConstants.gymSetsTable)
        .upsert(set.toMap())
        .select()
        .single();

    return GymSet.fromMap(response);
  }

  @override
  Future<void> deleteSet(String setId) async {
    await _client
        .from(AppConstants.gymSetsTable)
        .delete()
        .eq('id', setId);
  }
}
