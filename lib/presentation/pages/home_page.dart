import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

import '../../core/app_theme.dart';
import '../controllers/daily_log_controller.dart';
import '../controllers/gym_controller.dart';
import '../controllers/lifestyle_controller.dart';
import '../controllers/mtb_log_controller.dart';
import '../controllers/productivity_controller.dart';
import '../widgets/calendar_strip.dart';
import '../widgets/daily_report_field.dart';
import '../widgets/gym_exercise_card.dart';
import '../widgets/lifestyle_card.dart';
import '../widgets/module_chip_bar.dart';
import '../widgets/mood_selector.dart';
import '../widgets/mtb_stats_card.dart';
import '../widgets/productivity_card.dart';

/// Main page — assembles all modular widgets.
///
/// Layout:
/// 1. App header (asymmetric — left aligned, no center)
/// 2. CalendarStrip
/// 3. MoodSelector (glassmorphism)
/// 4. DailyReportField (glassmorphism)
/// 5. ModuleChipBar (flat, label-above)
/// 6. Conditional module cards (MTB, Gym, Productivity, Lifestyle)
/// 7. Save FAB
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final DailyLogController _dailyLogCtrl;
  late final MtbLogController _mtbLogCtrl;
  late final GymController _gymCtrl;
  late final ProductivityController _productivityCtrl;
  late final LifestyleController _lifestyleCtrl;

  late final AnimationController _fabAnimCtrl;
  late final Animation<double> _fabScale;

  @override
  void initState() {
    super.initState();
    _dailyLogCtrl = GetIt.instance<DailyLogController>();
    _mtbLogCtrl = GetIt.instance<MtbLogController>();
    _gymCtrl = GetIt.instance<GymController>();
    _productivityCtrl = GetIt.instance<ProductivityController>();
    _lifestyleCtrl = GetIt.instance<LifestyleController>();

    _fabAnimCtrl = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fabScale = CurvedAnimation(
      parent: _fabAnimCtrl,
      curve: Curves.elasticOut,
    );

    _dailyLogCtrl.addListener(_onStateChanged);

    // Load initial data.
    _dailyLogCtrl.loadDailyLog();
    _dailyLogCtrl.loadMonthData(
      DateTime.now().year,
      DateTime.now().month,
    );
    _productivityCtrl.loadProjects();
  }

  void _onStateChanged() {
    if (!mounted) return;
    setState(() {});
    if (_dailyLogCtrl.hasUnsavedChanges ||
        _dailyLogCtrl.moodScore != null) {
      _fabAnimCtrl.forward();
    } else {
      _fabAnimCtrl.reverse();
    }
  }

  Future<void> _handleSave() async {
    // Save daily log first.
    final success = await _dailyLogCtrl.saveDailyLog();
    if (!success) {
      _showError(_dailyLogCtrl.error ?? 'Errore nel salvataggio');
      return;
    }

    final dailyLogId = _dailyLogCtrl.currentLog!.id;

    // Save active modules.
    if (_dailyLogCtrl.isModuleActive(ModuleType.mtb)) {
      await _mtbLogCtrl.saveMtbLog(dailyLogId);
    }
    if (_dailyLogCtrl.isModuleActive(ModuleType.gym)) {
      await _gymCtrl.saveAll(dailyLogId);
    }
    if (_dailyLogCtrl.isModuleActive(ModuleType.productivity)) {
      await _productivityCtrl.saveAll(dailyLogId);
    }
    if (_dailyLogCtrl.isModuleActive(ModuleType.lifestyle)) {
      await _lifestyleCtrl.saveLifestyleLog(dailyLogId);
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded,
                  color: AppTheme.primary, size: 18),
              const SizedBox(width: 8),
              const Text('Giornata salvata'),
            ],
          ),
          backgroundColor: AppTheme.surfaceLight,
        ),
      );
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline_rounded,
                color: AppTheme.error, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppTheme.surfaceLight,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateLabel = DateFormat('EEEE d MMMM', 'it_IT')
        .format(_dailyLogCtrl.selectedDate);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: _dailyLogCtrl.isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppTheme.primary,
                  strokeWidth: 2,
                ),
              )
            : CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // ── App Header (left-aligned, asymmetric) ──
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppTheme.spacingLg,
                        AppTheme.spacingLg,
                        AppTheme.spacingMd,
                        AppTheme.spacingSm,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left — title block
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Life Engine',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                        fontSize: 26,
                                        letterSpacing: -0.8,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  dateLabel,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: AppTheme.textMuted,
                                        fontSize: 14,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          // Right — status chip
                          if (_dailyLogCtrl.currentLog != null)
                            Container(
                              margin: const EdgeInsets.only(top: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.primary
                                    .withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(
                                    AppTheme.radiusFull),
                                border: Border.all(
                                  color: AppTheme.primary
                                      .withValues(alpha: 0.2),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.cloud_done_outlined,
                                    color: AppTheme.primary,
                                    size: 13,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Salvato',
                                    style: TextStyle(
                                      color: AppTheme.primary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // ── Calendar ──
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          bottom: AppTheme.spacingMd),
                      child: CalendarStrip(
                        selectedDate: _dailyLogCtrl.selectedDate,
                        datesWithData: _dailyLogCtrl.datesWithData,
                        onDateSelected: (date) =>
                            _dailyLogCtrl.selectDate(date),
                        onMonthChanged: (month) =>
                            _dailyLogCtrl.loadMonthData(
                                month.year, month.month),
                      ),
                    ),
                  ),

                  // ── Content ──
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacingMd),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Mood
                        MoodSelector(
                          value: _dailyLogCtrl.moodScore,
                          onChanged: (s) =>
                              _dailyLogCtrl.setMoodScore(s),
                        ),
                        const SizedBox(height: AppTheme.spacingMd),

                        // Daily Report
                        DailyReportField(
                          value: _dailyLogCtrl.dailyReport,
                          onChanged: (t) =>
                              _dailyLogCtrl.setDailyReport(t),
                        ),
                        const SizedBox(height: AppTheme.spacingLg),

                        // Module Chips
                        ModuleChipBar(
                          activeModules: _dailyLogCtrl.activeModules,
                          onToggle: (m) =>
                              _dailyLogCtrl.toggleModule(m),
                        ),
                        const SizedBox(height: AppTheme.spacingMd),

                        // ── Conditional Module Cards ──

                        // MTB
                        if (_dailyLogCtrl
                            .isModuleActive(ModuleType.mtb)) ...[
                          MtbStatsCard(
                            maxKmh: _mtbLogCtrl.maxKmh,
                            avgKmh: _mtbLogCtrl.avgKmh,
                            elevationGain:
                                _mtbLogCtrl.elevationGain,
                            totalKm: _mtbLogCtrl.totalKm,
                            onMaxKmhChanged: _mtbLogCtrl.setMaxKmh,
                            onAvgKmhChanged: _mtbLogCtrl.setAvgKmh,
                            onElevationGainChanged:
                                _mtbLogCtrl.setElevationGain,
                            onTotalKmChanged:
                                _mtbLogCtrl.setTotalKm,
                          ),
                          const SizedBox(height: AppTheme.spacingMd),
                        ],

                        // Gym
                        if (_dailyLogCtrl
                            .isModuleActive(ModuleType.gym)) ...[
                          GymExerciseCard(
                            exercises: _gymCtrl.entries
                                .map((e) => GymExerciseData(
                                      name: e.exercise.exerciseName,
                                      sets: e.sets
                                          .map((s) => GymSetData(
                                              reps: s.reps,
                                              weight: s.weight))
                                          .toList(),
                                    ))
                                .toList(),
                            onAddExercise: () {
                              final logId =
                                  _dailyLogCtrl.currentLog?.id ?? '';
                              _gymCtrl.addExercise(logId);
                            },
                            onRemoveExercise: _gymCtrl.removeExercise,
                            onExerciseNameChanged:
                                _gymCtrl.updateExerciseName,
                            onAddSet: _gymCtrl.addSet,
                            onRemoveSet: _gymCtrl.removeSet,
                            onSetChanged: (eIdx, sIdx,
                                {int? reps, double? weight}) {
                              _gymCtrl.updateSet(eIdx, sIdx,
                                  reps: reps, weight: weight);
                            },
                          ),
                          const SizedBox(height: AppTheme.spacingMd),
                        ],

                        // Productivity
                        if (_dailyLogCtrl.isModuleActive(
                            ModuleType.productivity)) ...[
                          ProductivityCard(
                            entries: _productivityCtrl.entries
                                .map((e) {
                              final project =
                                  _productivityCtrl.projects
                                      .where(
                                          (p) => p.id == e.log.projectId)
                                      .firstOrNull;
                              return ProductivityEntryData(
                                projectName:
                                    project?.name ?? 'Progetto',
                                hours: e.hoursDedicated,
                                learned: e.learnedNotes,
                                improvements: e.improvementsNotes,
                              );
                            }).toList(),
                            projects: _productivityCtrl.projects,
                            onAddEntry: (projectId) {
                              final logId =
                                  _dailyLogCtrl.currentLog?.id ?? '';
                              _productivityCtrl.addEntry(
                                  logId, projectId);
                            },
                            onRemoveEntry:
                                _productivityCtrl.removeEntry,
                            onEntryChanged: (index,
                                {double? hours,
                                String? learned,
                                String? improvements}) {
                              _productivityCtrl.updateEntry(index,
                                  hours: hours,
                                  learned: learned,
                                  improvements: improvements);
                            },
                            onCreateProject: (name) async {
                              final project =
                                  await _productivityCtrl
                                      .createProject(name);
                              final logId =
                                  _dailyLogCtrl.currentLog?.id ?? '';
                              _productivityCtrl.addEntry(
                                  logId, project.id);
                            },
                          ),
                          const SizedBox(height: AppTheme.spacingMd),
                        ],

                        // Lifestyle
                        if (_dailyLogCtrl.isModuleActive(
                            ModuleType.lifestyle)) ...[
                          LifestyleCard(
                            intimacyRating:
                                _lifestyleCtrl.intimacyRating,
                            intimacyNotes:
                                _lifestyleCtrl.intimacyNotes,
                            drinksCount:
                                _lifestyleCtrl.drinksCount,
                            experienceRating:
                                _lifestyleCtrl.experienceRating,
                            experienceNotes:
                                _lifestyleCtrl.experienceNotes,
                            onIntimacyRatingChanged:
                                _lifestyleCtrl.setIntimacyRating,
                            onIntimacyNotesChanged:
                                _lifestyleCtrl.setIntimacyNotes,
                            onDrinksCountChanged:
                                _lifestyleCtrl.setDrinksCount,
                            onExperienceRatingChanged:
                                _lifestyleCtrl.setExperienceRating,
                            onExperienceNotesChanged:
                                _lifestyleCtrl.setExperienceNotes,
                          ),
                          const SizedBox(height: AppTheme.spacingMd),
                        ],

                        // Bottom padding for FAB clearance
                        const SizedBox(height: 100),
                      ]),
                    ),
                  ),
                ],
              ),
      ),

      // ── Save FAB ──
      floatingActionButton: ScaleTransition(
        scale: _fabScale,
        child: FloatingActionButton.extended(
          onPressed:
              _dailyLogCtrl.isLoading ? null : _handleSave,
          backgroundColor: AppTheme.primary,
          foregroundColor: AppTheme.background,
          elevation: 0,
          icon: _dailyLogCtrl.isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    color: AppTheme.background,
                    strokeWidth: 2,
                  ),
                )
              : const Icon(Icons.save_rounded, size: 20),
          label: Text(
            _dailyLogCtrl.isLoading
                ? 'Salvataggio...'
                : 'Salva giornata',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat,
    );
  }

  @override
  void dispose() {
    _dailyLogCtrl.removeListener(_onStateChanged);
    _fabAnimCtrl.dispose();
    super.dispose();
  }
}
