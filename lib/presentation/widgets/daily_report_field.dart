import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

/// Daily report text field with glassmorphism.
class DailyReportField extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  final int maxLength;

  const DailyReportField({
    super.key,
    required this.value,
    required this.onChanged,
    this.maxLength = 1000,
  });

  @override
  Widget build(BuildContext context) {
    return AppTheme.glassContainer(
      padding: const EdgeInsets.all(AppTheme.spacingMd + 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.edit_note_rounded,
                color: AppTheme.textMuted,
                size: 20,
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Text(
                'Note del giorno',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                      color: AppTheme.textSecondary,
                    ),
              ),
              const Spacer(),
              Text(
                '${value.length}',
                style: TextStyle(
                  color: value.length > maxLength * 0.9
                      ? AppTheme.error
                      : AppTheme.textHint,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingSm + 4),
          TextField(
            maxLines: 4,
            minLines: 3,
            maxLength: maxLength,
            controller: TextEditingController.fromValue(
              TextEditingValue(
                text: value,
                selection:
                    TextSelection.collapsed(offset: value.length),
              ),
            ),
            onChanged: onChanged,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.5,
                ),
            decoration: InputDecoration(
              hintText:
                  'Come è andata la giornata? Cosa hai imparato?',
              hintStyle: TextStyle(
                color: AppTheme.textHint.withValues(alpha: 0.5),
                height: 1.5,
              ),
              counterText: '',
              filled: true,
              fillColor: AppTheme.surfaceLight,
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(AppTheme.radiusMd),
                borderSide:
                    const BorderSide(color: AppTheme.borderSubtle),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(AppTheme.radiusMd),
                borderSide:
                    const BorderSide(color: AppTheme.borderSubtle),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(AppTheme.radiusMd),
                borderSide: const BorderSide(
                    color: AppTheme.primary, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
