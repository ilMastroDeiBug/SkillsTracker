import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

/// Gym exercise card — dynamically add exercises and sets.
///
/// Supports multiple exercises, each with multiple sets (reps + weight).
/// Uses the orange accent color for the gym module.
class GymExerciseCard extends StatelessWidget {
  final List<GymExerciseData> exercises;
  final VoidCallback onAddExercise;
  final void Function(int exerciseIndex) onRemoveExercise;
  final void Function(int exerciseIndex, String name) onExerciseNameChanged;
  final void Function(int exerciseIndex) onAddSet;
  final void Function(int exerciseIndex, int setIndex) onRemoveSet;
  final void Function(int exerciseIndex, int setIndex,
      {int? reps, double? weight}) onSetChanged;

  const GymExerciseCard({
    super.key,
    required this.exercises,
    required this.onAddExercise,
    required this.onRemoveExercise,
    required this.onExerciseNameChanged,
    required this.onAddSet,
    required this.onRemoveSet,
    required this.onSetChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppTheme.glassContainer(
      padding: const EdgeInsets.all(AppTheme.spacingMd + 4),
      decoration: AppTheme.accentCardDecoration(AppTheme.accentGym).copyWith(
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
      ),
      blurAmount: 16.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.accentGym.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.fitness_center_rounded,
                  color: AppTheme.accentGym,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm + 4),
              Text(
                'Palestra',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.accentGym,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onAddExercise,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.accentGym.withValues(alpha: 0.12),
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusFull),
                    border: Border.all(
                      color: AppTheme.accentGym.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_rounded,
                          size: 14, color: AppTheme.accentGym),
                      const SizedBox(width: 4),
                      Text(
                        'Esercizio',
                        style: TextStyle(
                          color: AppTheme.accentGym,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          if (exercises.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingLg),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.fitness_center_rounded,
                        size: 32,
                        color: AppTheme.textHint.withValues(alpha: 0.3)),
                    const SizedBox(height: AppTheme.spacingSm),
                    Text(
                      'Aggiungi il primo esercizio',
                      style: TextStyle(
                        color: AppTheme.textHint,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ...exercises.asMap().entries.map((entry) {
            final index = entry.key;
            final exercise = entry.value;
            return _ExerciseBlock(
              index: index,
              exercise: exercise,
              onNameChanged: (name) => onExerciseNameChanged(index, name),
              onAddSet: () => onAddSet(index),
              onRemoveExercise: () => onRemoveExercise(index),
              onRemoveSet: (setIndex) => onRemoveSet(index, setIndex),
              onSetChanged: (setIndex, {int? reps, double? weight}) =>
                  onSetChanged(index, setIndex,
                      reps: reps, weight: weight),
            );
          }),
        ],
      ),
    );
  }
}

class _ExerciseBlock extends StatelessWidget {
  final int index;
  final GymExerciseData exercise;
  final ValueChanged<String> onNameChanged;
  final VoidCallback onAddSet;
  final VoidCallback onRemoveExercise;
  final void Function(int setIndex) onRemoveSet;
  final void Function(int setIndex, {int? reps, double? weight}) onSetChanged;

  const _ExerciseBlock({
    required this.index,
    required this.exercise,
    required this.onNameChanged,
    required this.onAddSet,
    required this.onRemoveExercise,
    required this.onRemoveSet,
    required this.onSetChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: AppTheme.spacingMd),
      padding: const EdgeInsets.all(AppTheme.spacingSm + 4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.borderSubtle, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Exercise name + remove
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller:
                      TextEditingController(text: exercise.name),
                  onChanged: onNameChanged,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Nome esercizio',
                    hintStyle: TextStyle(
                      color: AppTheme.textHint.withValues(alpha: 0.5),
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onRemoveExercise,
                child: Icon(Icons.close_rounded,
                    size: 18, color: AppTheme.textHint),
              ),
            ],
          ),

          // Sets table header
          if (exercise.sets.isNotEmpty) ...[
            const SizedBox(height: AppTheme.spacingSm),
            const Row(
              children: [
                SizedBox(
                    width: 40,
                    child: Text('Set',
                        style: TextStyle(
                            color: AppTheme.textHint,
                            fontSize: 11,
                            fontWeight: FontWeight.w600))),
                Expanded(
                    child: Text('Reps',
                        style: TextStyle(
                            color: AppTheme.textHint,
                            fontSize: 11,
                            fontWeight: FontWeight.w600))),
                Expanded(
                    child: Text('Peso (kg)',
                        style: TextStyle(
                            color: AppTheme.textHint,
                            fontSize: 11,
                            fontWeight: FontWeight.w600))),
                SizedBox(width: 24),
              ],
            ),
            const Divider(color: AppTheme.divider, height: 12),
          ],

          // Sets rows
          ...exercise.sets.asMap().entries.map((setEntry) {
            final setIndex = setEntry.key;
            final set = setEntry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 40,
                    child: Text(
                      '${setIndex + 1}',
                      style: const TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: TextEditingController(
                            text: set.reps?.toString() ?? ''),
                        onChanged: (v) => onSetChanged(setIndex,
                            reps: int.tryParse(v)),
                        style: const TextStyle(
                            color: AppTheme.textPrimary, fontSize: 14),
                        decoration: _setFieldDecoration('0'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: TextField(
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        controller: TextEditingController(
                            text: set.weight?.toStringAsFixed(1) ?? ''),
                        onChanged: (v) => onSetChanged(setIndex,
                            weight: double.tryParse(v)),
                        style: const TextStyle(
                            color: AppTheme.textPrimary, fontSize: 14),
                        decoration: _setFieldDecoration('0'),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 24,
                    child: GestureDetector(
                      onTap: () => onRemoveSet(setIndex),
                      child: const Icon(Icons.remove_circle_outline_rounded,
                          size: 16, color: AppTheme.textHint),
                    ),
                  ),
                ],
              ),
            );
          }),

          // Add set button
          const SizedBox(height: AppTheme.spacingSm),
          GestureDetector(
            onTap: onAddSet,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_rounded,
                    size: 14,
                    color: AppTheme.accentGym.withValues(alpha: 0.6)),
                const SizedBox(width: 4),
                Text(
                  'Aggiungi set',
                  style: TextStyle(
                    color: AppTheme.accentGym.withValues(alpha: 0.6),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _setFieldDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle:
          TextStyle(color: AppTheme.textHint.withValues(alpha: 0.3)),
      isDense: true,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: AppTheme.borderSubtle),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: AppTheme.borderSubtle),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide:
            const BorderSide(color: AppTheme.accentGym, width: 1),
      ),
    );
  }
}

/// Simplified data class for gym exercise widget communication.
class GymExerciseData {
  final String name;
  final List<GymSetData> sets;

  const GymExerciseData({required this.name, required this.sets});
}

class GymSetData {
  final int? reps;
  final double? weight;

  const GymSetData({this.reps, this.weight});
}
