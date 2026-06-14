import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/productivity_log.dart';
import '../../domain/entities/project.dart';
import '../../domain/use_cases/get_productivity_logs_use_case.dart';
import '../../domain/use_cases/get_projects_use_case.dart';
import '../../domain/use_cases/save_productivity_log_use_case.dart';
import '../../domain/use_cases/save_project_use_case.dart';

/// Manages productivity module state — projects and logs.
class ProductivityController extends ChangeNotifier {
  final GetProductivityLogsUseCase _getProductivityLogs;
  final SaveProductivityLogUseCase _saveProductivityLog;
  final GetProjectsUseCase _getProjects;
  final SaveProjectUseCase _saveProject;

  ProductivityController(
    this._getProductivityLogs,
    this._saveProductivityLog,
    this._getProjects,
    this._saveProject,
  );

  // ──── State ────
  List<Project> _projects = [];
  List<ProductivityLogEntry> _entries = [];
  bool _isLoading = false;
  String? _error;

  // ──── Getters ────
  List<Project> get projects => List.unmodifiable(_projects);
  List<ProductivityLogEntry> get entries => List.unmodifiable(_entries);
  bool get isLoading => _isLoading;
  String? get error => _error;

  // ──── Actions ────

  Future<void> loadData(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _projects = await _getProjects();
      final logs = await _getProductivityLogs(dailyLogId);
      _entries = logs
          .map((log) => ProductivityLogEntry(
                log: log,
                hoursDedicated: log.hoursDedicated,
                learnedNotes: log.learnedNotes ?? '',
                improvementsNotes: log.improvementsNotes ?? '',
              ))
          .toList();
    } catch (e) {
      _error = 'Errore caricamento produttivita: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadProjects() async {
    try {
      _projects = await _getProjects();
      notifyListeners();
    } catch (_) {}
  }

  void addEntry(String dailyLogId, String projectId) {
    _entries.add(ProductivityLogEntry(
      log: ProductivityLog(
        id: const Uuid().v4(),
        dailyLogId: dailyLogId,
        projectId: projectId,
      ),
      hoursDedicated: null,
      learnedNotes: '',
      improvementsNotes: '',
    ));
    notifyListeners();
  }

  void updateEntry(int index,
      {double? hours, String? learned, String? improvements}) {
    if (index < _entries.length) {
      _entries[index] = _entries[index].copyWith(
        hoursDedicated: hours,
        learnedNotes: learned,
        improvementsNotes: improvements,
      );
    }
  }

  void removeEntry(int index) {
    if (index < _entries.length) {
      _entries.removeAt(index);
      notifyListeners();
    }
  }

  Future<Project> createProject(String name) async {
    final project = await _saveProject(Project(
      id: const Uuid().v4(),
      name: name,
      status: 'active',
    ));
    _projects.add(project);
    notifyListeners();
    return project;
  }

  Future<bool> saveAll(String dailyLogId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      for (final entry in _entries) {
        await _saveProductivityLog(ProductivityLog(
          id: entry.log.id,
          dailyLogId: dailyLogId,
          projectId: entry.log.projectId,
          hoursDedicated: entry.hoursDedicated,
          learnedNotes:
              entry.learnedNotes.isEmpty ? null : entry.learnedNotes,
          improvementsNotes: entry.improvementsNotes.isEmpty
              ? null
              : entry.improvementsNotes,
        ));
      }
      return true;
    } catch (e) {
      _error = 'Errore salvataggio produttivita: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _entries = [];
    notifyListeners();
  }
}

class ProductivityLogEntry {
  final ProductivityLog log;
  final double? hoursDedicated;
  final String learnedNotes;
  final String improvementsNotes;

  const ProductivityLogEntry({
    required this.log,
    this.hoursDedicated,
    this.learnedNotes = '',
    this.improvementsNotes = '',
  });

  ProductivityLogEntry copyWith({
    double? hoursDedicated,
    String? learnedNotes,
    String? improvementsNotes,
  }) {
    return ProductivityLogEntry(
      log: log,
      hoursDedicated: hoursDedicated ?? this.hoursDedicated,
      learnedNotes: learnedNotes ?? this.learnedNotes,
      improvementsNotes: improvementsNotes ?? this.improvementsNotes,
    );
  }
}
