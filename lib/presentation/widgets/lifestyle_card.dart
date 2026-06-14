import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

/// Lifestyle module card — tracks intimacy, drinks, and experiences.
/// Uses pink accent. All fields are optional with glassmorphism styling.
class LifestyleCard extends StatelessWidget {
  final int? intimacyRating;
  final String intimacyNotes;
  final int? drinksCount;
  final int? experienceRating;
  final String experienceNotes;
  final ValueChanged<int?> onIntimacyRatingChanged;
  final ValueChanged<String> onIntimacyNotesChanged;
  final ValueChanged<int?> onDrinksCountChanged;
  final ValueChanged<int?> onExperienceRatingChanged;
  final ValueChanged<String> onExperienceNotesChanged;

  const LifestyleCard({
    super.key,
    this.intimacyRating,
    this.intimacyNotes = '',
    this.drinksCount,
    this.experienceRating,
    this.experienceNotes = '',
    required this.onIntimacyRatingChanged,
    required this.onIntimacyNotesChanged,
    required this.onDrinksCountChanged,
    required this.onExperienceRatingChanged,
    required this.onExperienceNotesChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppTheme.glassContainer(
      padding: const EdgeInsets.all(AppTheme.spacingMd + 4),
      decoration:
          AppTheme.accentCardDecoration(AppTheme.accentLifestyle).copyWith(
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
                  color: AppTheme.accentLifestyle.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.nightlife_rounded,
                  color: AppTheme.accentLifestyle,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm + 4),
              Text(
                'Lifestyle',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.accentLifestyle,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),

          // Intimacy section
          _SectionLabel(label: 'Intimita', icon: Icons.favorite_rounded),
          const SizedBox(height: AppTheme.spacingSm),
          _RatingRow(
            value: intimacyRating,
            maxValue: 5,
            accentColor: AppTheme.accentLifestyle,
            onChanged: onIntimacyRatingChanged,
          ),
          const SizedBox(height: AppTheme.spacingSm),
          _NotesField(
            value: intimacyNotes,
            hint: 'Note...',
            onChanged: onIntimacyNotesChanged,
          ),

          const SizedBox(height: AppTheme.spacingMd),
          Divider(color: AppTheme.borderSubtle, height: 1),
          const SizedBox(height: AppTheme.spacingMd),

          // Drinks section
          _SectionLabel(label: 'Bevute', icon: Icons.local_bar_rounded),
          const SizedBox(height: AppTheme.spacingSm),
          _CounterRow(
            value: drinksCount,
            onChanged: onDrinksCountChanged,
            accentColor: AppTheme.accentLifestyle,
          ),

          const SizedBox(height: AppTheme.spacingMd),
          Divider(color: AppTheme.borderSubtle, height: 1),
          const SizedBox(height: AppTheme.spacingMd),

          // Experience section
          _SectionLabel(
              label: 'Esperienza del giorno', icon: Icons.auto_awesome_rounded),
          const SizedBox(height: AppTheme.spacingSm),
          _RatingRow(
            value: experienceRating,
            maxValue: 5,
            accentColor: AppTheme.accentLifestyle,
            onChanged: onExperienceRatingChanged,
          ),
          const SizedBox(height: AppTheme.spacingSm),
          _NotesField(
            value: experienceNotes,
            hint: 'Cos\'hai fatto di speciale oggi?',
            onChanged: onExperienceNotesChanged,
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  final IconData icon;

  const _SectionLabel({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppTheme.textMuted),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _RatingRow extends StatelessWidget {
  final int? value;
  final int maxValue;
  final Color accentColor;
  final ValueChanged<int?> onChanged;

  const _RatingRow({
    required this.value,
    required this.maxValue,
    required this.accentColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(maxValue, (index) {
        final isSelected = value != null && index < value!;
        return GestureDetector(
          onTap: () => onChanged(index + 1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            margin: const EdgeInsets.only(right: 6),
            decoration: BoxDecoration(
              color: isSelected
                  ? accentColor.withValues(alpha: 0.15)
                  : AppTheme.surfaceLight,
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              border: Border.all(
                color: isSelected
                    ? accentColor.withValues(alpha: 0.4)
                    : AppTheme.borderSubtle,
              ),
            ),
            child: Center(
              child: Icon(
                isSelected
                    ? Icons.star_rounded
                    : Icons.star_outline_rounded,
                size: 18,
                color: isSelected ? accentColor : AppTheme.textHint,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _CounterRow extends StatelessWidget {
  final int? value;
  final ValueChanged<int?> onChanged;
  final Color accentColor;

  const _CounterRow({
    required this.value,
    required this.onChanged,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            final current = value ?? 0;
            if (current > 0) onChanged(current - 1);
          },
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.surfaceLight,
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              border: Border.all(color: AppTheme.borderSubtle),
            ),
            child: const Center(
              child: Icon(Icons.remove_rounded,
                  size: 18, color: AppTheme.textSecondary),
            ),
          ),
        ),
        const SizedBox(width: AppTheme.spacingSm + 4),
        Text(
          '${value ?? 0}',
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: AppTheme.spacingSm + 4),
        GestureDetector(
          onTap: () => onChanged((value ?? 0) + 1),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              border: Border.all(
                color: accentColor.withValues(alpha: 0.3),
              ),
            ),
            child: Center(
              child: Icon(Icons.add_rounded,
                  size: 18, color: accentColor),
            ),
          ),
        ),
      ],
    );
  }
}

class _NotesField extends StatelessWidget {
  final String value;
  final String hint;
  final ValueChanged<String> onChanged;

  const _NotesField({
    required this.value,
    required this.hint,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: 2,
      minLines: 1,
      controller: TextEditingController.fromValue(
        TextEditingValue(
          text: value,
          selection: TextSelection.collapsed(offset: value.length),
        ),
      ),
      onChanged: onChanged,
      style: const TextStyle(
        color: AppTheme.textPrimary,
        fontSize: 13,
        height: 1.5,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: AppTheme.textHint.withValues(alpha: 0.4),
          fontSize: 13,
        ),
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        filled: true,
        fillColor: AppTheme.surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          borderSide: const BorderSide(color: AppTheme.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          borderSide: const BorderSide(color: AppTheme.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          borderSide: const BorderSide(
              color: AppTheme.accentLifestyle, width: 1),
        ),
      ),
    );
  }
}
