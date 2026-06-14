import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/lifestyle_log.dart';
import '../../domain/use_cases/get_lifestyle_log_use_case.dart';
import '../../domain/use_cases/save_lifestyle_log_use_case.dart';

/// Manages lifestyle module state.
class LifestyleController extends ChangeNotifier {
  final GetLifestyleLogUseCase _getLifestyleLog;
  final SaveLifestyleLogUseCase _saveLifestyleLog;

  LifestyleController(this._getLifestyleLog, this._saveLifestyleLog);

  // ──── State ────
  LifestyleLog? _currentLog;
  bool _isLoading = false;
  String? _error;

  int? _intimacyRating;
  String _intimacyNotes = '';
  int? _drinksCount;
  int? _experienceRating;
  String _experienceNotes = '';

  // ──── Getters ────
  LifestyleLog? get currentLog => _currentLog;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int? get intimacyRating => _intimacyRating;
  String get intimacyNotes => _intimacyNotes;
  int? get drinksCount => _drinksCount;
  int? get experienceRating => _experienceRating;
  String get experienceNotes => _experienceNotes;

  // ──── Actions ────

  Future<void> loadLifestyleLog(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentLog = await _getLifestyleLog(dailyLogId);
      if (_currentLog != null) {
        _intimacyRating = _currentLog!.intimacyRating;
        _intimacyNotes = _currentLog!.intimacyNotes ?? '';
        _drinksCount = _currentLog!.drinksCount;
        _experienceRating = _currentLog!.experienceRating;
        _experienceNotes = _currentLog!.experienceNotes ?? '';
      } else {
        _clearFields();
      }
    } catch (e) {
      _error = 'Errore caricamento lifestyle: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setIntimacyRating(int? value) {
    _intimacyRating = value;
    notifyListeners();
  }

  void setIntimacyNotes(String value) => _intimacyNotes = value;

  void setDrinksCount(int? value) {
    _drinksCount = value;
    notifyListeners();
  }

  void setExperienceRating(int? value) {
    _experienceRating = value;
    notifyListeners();
  }

  void setExperienceNotes(String value) => _experienceNotes = value;

  Future<bool> saveLifestyleLog(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final log = LifestyleLog(
        id: _currentLog?.id ?? const Uuid().v4(),
        dailyLogId: dailyLogId,
        intimacyRating: _intimacyRating,
        intimacyNotes: _intimacyNotes.isEmpty ? null : _intimacyNotes,
        drinksCount: _drinksCount,
        experienceRating: _experienceRating,
        experienceNotes: _experienceNotes.isEmpty ? null : _experienceNotes,
      );
      _currentLog = await _saveLifestyleLog(log);
      return true;
    } catch (e) {
      _error = 'Errore salvataggio lifestyle: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _currentLog = null;
    _clearFields();
    notifyListeners();
  }

  void _clearFields() {
    _intimacyRating = null;
    _intimacyNotes = '';
    _drinksCount = null;
    _experienceRating = null;
    _experienceNotes = '';
  }
}
