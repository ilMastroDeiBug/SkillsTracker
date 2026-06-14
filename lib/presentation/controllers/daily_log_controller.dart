import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/daily_log.dart';
import '../../domain/use_cases/get_daily_log_use_case.dart';
import '../../domain/use_cases/get_daily_logs_range_use_case.dart';
import '../../domain/use_cases/save_daily_log_use_case.dart';

/// Manages the state for the main daily log page.
///
/// Responsibilities:
/// - Track the selected date from the calendar
/// - Load/save the [DailyLog] for the selected date
/// - Manage which modular blocks are active (MTB, Gym, etc.)
/// - Handle mood score and daily report changes
class DailyLogController extends ChangeNotifier {
  final GetDailyLogUseCase _getDailyLog;
  final SaveDailyLogUseCase _saveDailyLog;
  final GetDailyLogsRangeUseCase _getDailyLogsRange;

  DailyLogController(
    this._getDailyLog,
    this._saveDailyLog,
    this._getDailyLogsRange,
  );

  // ──── State ────
  DateTime _selectedDate = DateTime.now();
  DailyLog? _currentLog;
  bool _isLoading = false;
  String? _error;
  int? _moodScore;
  String _dailyReport = '';

  /// Tracks which modules are active for the current day.
  final Set<ModuleType> _activeModules = {};

  /// Dates that have data (used for calendar dot indicators).
  final Set<DateTime> _datesWithData = {};

  // ──── Getters ────
  DateTime get selectedDate => _selectedDate;
  DailyLog? get currentLog => _currentLog;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int? get moodScore => _moodScore;
  String get dailyReport => _dailyReport;
  Set<ModuleType> get activeModules => Set.unmodifiable(_activeModules);
  Set<DateTime> get datesWithData => Set.unmodifiable(_datesWithData);

  /// Whether any data has been entered for the current day.
  bool get hasUnsavedChanges =>
      _moodScore != null || _dailyReport.isNotEmpty || _activeModules.isNotEmpty;

  // ──── Actions ────

  /// Selects a date from the calendar and loads its data.
  Future<void> selectDate(DateTime date) async {
    _selectedDate = DateTime(date.year, date.month, date.day);
    await loadDailyLog();
  }

  /// Loads the [DailyLog] for the currently selected date.
  Future<void> loadDailyLog() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentLog = await _getDailyLog(_selectedDate);
      if (_currentLog != null) {
        _moodScore = _currentLog!.moodScore;
        _dailyReport = _currentLog!.dailyReport ?? '';
      } else {
        _moodScore = null;
        _dailyReport = '';
      }
      _activeModules.clear();
    } catch (e) {
      _error = 'Errore nel caricamento: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates the mood score without persisting.
  void setMoodScore(int score) {
    _moodScore = score;
    notifyListeners();
  }

  /// Updates the daily report text without persisting.
  void setDailyReport(String text) {
    _dailyReport = text;
    // No notifyListeners() here — the TextField manages its own state.
  }

  /// Toggles a module on/off for the current day.
  void toggleModule(ModuleType module) {
    if (_activeModules.contains(module)) {
      _activeModules.remove(module);
    } else {
      _activeModules.add(module);
    }
    notifyListeners();
  }

  /// Checks whether a specific module is active.
  bool isModuleActive(ModuleType module) => _activeModules.contains(module);

  /// Persists the current [DailyLog] to the database.
  Future<bool> saveDailyLog() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final log = DailyLog(
        id: _currentLog?.id ?? const Uuid().v4(),
        date: _selectedDate,
        moodScore: _moodScore,
        dailyReport: _dailyReport.isEmpty ? null : _dailyReport,
      );

      _currentLog = await _saveDailyLog(log);

      // Add this date to the set of dates with data.
      _datesWithData.add(
        DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day),
      );

      return true;
    } catch (e) {
      _error = 'Errore nel salvataggio: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Loads dates with data for a given month (for calendar indicators).
  Future<void> loadMonthData(int year, int month) async {
    try {
      final start = DateTime(year, month, 1);
      final end = DateTime(year, month + 1, 0); // Last day of month.

      final logs = await _getDailyLogsRange(start, end);
      for (final log in logs) {
        _datesWithData.add(
          DateTime(log.date.year, log.date.month, log.date.day),
        );
      }
      notifyListeners();
    } catch (_) {
      // Silently fail — calendar indicators are non-critical.
    }
  }
}

/// Types of modular blocks that can be added to a daily log.
enum ModuleType {
  mtb,
  gym,
  productivity,
  lifestyle,
}
