import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/mtb_log.dart';
import '../../domain/use_cases/get_mtb_log_use_case.dart';
import '../../domain/use_cases/save_mtb_log_use_case.dart';

/// Manages the state for the MTB (mountain bike) module.
///
/// Responsibilities:
/// - Load/save [MtbLog] data for a specific daily log
/// - Track individual field values before persisting
class MtbLogController extends ChangeNotifier {
  final GetMtbLogUseCase _getMtbLog;
  final SaveMtbLogUseCase _saveMtbLog;

  MtbLogController(this._getMtbLog, this._saveMtbLog);

  // ──── State ────
  MtbLog? _currentLog;
  bool _isLoading = false;
  String? _error;

  double? _maxKmh;
  double? _avgKmh;
  double? _elevationGain;
  double? _totalKm;

  // ──── Getters ────
  MtbLog? get currentLog => _currentLog;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double? get maxKmh => _maxKmh;
  double? get avgKmh => _avgKmh;
  double? get elevationGain => _elevationGain;
  double? get totalKm => _totalKm;

  // ──── Actions ────

  /// Loads MTB data for a specific daily log.
  Future<void> loadMtbLog(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentLog = await _getMtbLog(dailyLogId);
      if (_currentLog != null) {
        _maxKmh = _currentLog!.maxKmh;
        _avgKmh = _currentLog!.avgKmh;
        _elevationGain = _currentLog!.elevationGain;
        _totalKm = _currentLog!.totalKm;
      } else {
        _clearFields();
      }
    } catch (e) {
      _error = 'Errore nel caricamento MTB: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates a single field value.
  void setMaxKmh(double? value) => _maxKmh = value;
  void setAvgKmh(double? value) => _avgKmh = value;
  void setElevationGain(double? value) => _elevationGain = value;
  void setTotalKm(double? value) => _totalKm = value;

  /// Persists the MTB log data.
  Future<bool> saveMtbLog(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final log = MtbLog(
        id: _currentLog?.id ?? const Uuid().v4(),
        dailyLogId: dailyLogId,
        maxKmh: _maxKmh,
        avgKmh: _avgKmh,
        elevationGain: _elevationGain,
        totalKm: _totalKm,
      );

      _currentLog = await _saveMtbLog(log);
      return true;
    } catch (e) {
      _error = 'Errore nel salvataggio MTB: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Resets the controller for a new day.
  void reset() {
    _currentLog = null;
    _clearFields();
    notifyListeners();
  }

  void _clearFields() {
    _maxKmh = null;
    _avgKmh = null;
    _elevationGain = null;
    _totalKm = null;
  }
}
