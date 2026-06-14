import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/gym_exercise.dart';
import '../../domain/entities/gym_set.dart';
import '../../domain/use_cases/get_gym_data_use_case.dart';
import '../../domain/use_cases/save_gym_data_use_case.dart';

/// Manages gym module state — exercises and their sets.
class GymController extends ChangeNotifier {
  final GetGymDataUseCase _getGymData;
  final SaveGymDataUseCase _saveGymData;

  GymController(this._getGymData, this._saveGymData);

  // ──── State ────
  Map<GymExercise, List<GymSet>> _exerciseData = {};
  bool _isLoading = false;
  String? _error;

  // In-memory working copies for new/edited data.
  final List<ExerciseEntry> _entries = [];

  // ──── Getters ────
  Map<GymExercise, List<GymSet>> get exerciseData =>
      Map.unmodifiable(_exerciseData);
  List<ExerciseEntry> get entries => List.unmodifiable(_entries);
  bool get isLoading => _isLoading;
  String? get error => _error;

  // ──── Actions ────

  Future<void> loadGymData(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _exerciseData = await _getGymData(dailyLogId);
      _entries.clear();
      for (final entry in _exerciseData.entries) {
        _entries.add(ExerciseEntry(
          exercise: entry.key,
          sets: entry.value.toList(),
        ));
      }
    } catch (e) {
      _error = 'Errore caricamento palestra: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addExercise(String dailyLogId) {
    _entries.add(ExerciseEntry(
      exercise: GymExercise(
        id: const Uuid().v4(),
        dailyLogId: dailyLogId,
        exerciseName: '',
      ),
      sets: [],
    ));
    notifyListeners();
  }

  void updateExerciseName(int index, String name) {
    if (index < _entries.length) {
      _entries[index] = _entries[index].copyWithName(name);
    }
  }

  void addSet(int exerciseIndex) {
    if (exerciseIndex < _entries.length) {
      final entry = _entries[exerciseIndex];
      entry.sets.add(GymSet(
        id: const Uuid().v4(),
        exerciseId: entry.exercise.id,
        setNumber: entry.sets.length + 1,
      ));
      notifyListeners();
    }
  }

  void updateSet(int exerciseIndex, int setIndex,
      {int? reps, double? weight}) {
    if (exerciseIndex < _entries.length &&
        setIndex < _entries[exerciseIndex].sets.length) {
      final oldSet = _entries[exerciseIndex].sets[setIndex];
      _entries[exerciseIndex].sets[setIndex] = oldSet.copyWith(
        reps: reps ?? oldSet.reps,
        weight: weight ?? oldSet.weight,
      );
    }
  }

  void removeExercise(int index) {
    if (index < _entries.length) {
      _entries.removeAt(index);
      notifyListeners();
    }
  }

  void removeSet(int exerciseIndex, int setIndex) {
    if (exerciseIndex < _entries.length &&
        setIndex < _entries[exerciseIndex].sets.length) {
      _entries[exerciseIndex].sets.removeAt(setIndex);
      notifyListeners();
    }
  }

  Future<bool> saveAll(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      for (final entry in _entries) {
        if (entry.exercise.exerciseName.isNotEmpty) {
          final savedExercise = await _saveGymData.saveExercise(
            entry.exercise.copyWith(dailyLogId: dailyLogId),
          );
          for (final set in entry.sets) {
            await _saveGymData.saveSet(
              set.copyWith(exerciseId: savedExercise.id),
            );
          }
        }
      }
      return true;
    } catch (e) {
      _error = 'Errore salvataggio palestra: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _exerciseData = {};
    _entries.clear();
    notifyListeners();
  }
}

/// Holds exercise data with its associated sets for in-memory editing.
class ExerciseEntry {
  GymExercise exercise;
  final List<GymSet> sets;

  ExerciseEntry({required this.exercise, required this.sets});

  ExerciseEntry copyWithName(String name) {
    return ExerciseEntry(
      exercise: exercise.copyWith(exerciseName: name),
      sets: sets,
    );
  }
}

