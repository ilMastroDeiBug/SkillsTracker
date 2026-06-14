import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_theme.dart';

/// Mood selector with 5 icon-based levels — NO EMOJIS.
///
/// Uses desaturated color coding and scale animations.
/// Pure presentation: receives [value] and [onChanged].
class MoodSelector extends StatelessWidget {
  final int? value;
  final ValueChanged<int> onChanged;

  const MoodSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  static const List<_MoodOption> _moods = [
    _MoodOption(
      score: 1,
      icon: Icons.sentiment_very_dissatisfied_rounded,
      label: 'Pessimo',
      color: Color(0xFFEF4444),
    ),
    _MoodOption(
      score: 2,
      icon: Icons.sentiment_dissatisfied_rounded,
      label: 'Non granché',
      color: Color(0xFFF97316),
    ),
    _MoodOption(
      score: 3,
      icon: Icons.sentiment_neutral_rounded,
      label: 'Nella media',
      color: Color(0xFFF59E0B),
    ),
    _MoodOption(
      score: 4,
      icon: Icons.sentiment_satisfied_rounded,
      label: 'Bene',
      color: Color(0xFF22C55E),
    ),
    _MoodOption(
      score: 5,
      icon: Icons.local_fire_department_rounded,
      label: 'Al top',
      color: Color(0xFF10B981),
    ),
  ];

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
                Icons.favorite_border_rounded,
                color: AppTheme.textMuted,
                size: 18,
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Text(
                'Stato d\'animo',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                      color: AppTheme.textSecondary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: _moods.map((mood) {
              final isSelected = value == mood.score;
              return _MoodButton(
                mood: mood,
                isSelected: isSelected,
                onTap: () {
                  HapticFeedback.lightImpact();
                  onChanged(mood.score);
                },
              );
            }).toList(),
          ),
          if (value != null) ...[
            const SizedBox(height: AppTheme.spacingSm + 4),
            Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  _moods[value! - 1].label,
                  key: ValueKey(value),
                  style: TextStyle(
                    color: _moods[value! - 1].color.withValues(alpha: 0.8),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MoodOption {
  final int score;
  final IconData icon;
  final String label;
  final Color color;

  const _MoodOption({
    required this.score,
    required this.icon,
    required this.label,
    required this.color,
  });
}

class _MoodButton extends StatefulWidget {
  final _MoodOption mood;
  final bool isSelected;
  final VoidCallback onTap;

  const _MoodButton({
    required this.mood,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_MoodButton> createState() => _MoodButtonState();
}

class _MoodButtonState extends State<_MoodButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    if (widget.isSelected) _controller.forward();
  }

  @override
  void didUpdateWidget(_MoodButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _controller.forward();
    } else if (!widget.isSelected && oldWidget.isSelected) {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: widget.isSelected
                ? widget.mood.color.withValues(alpha: 0.12)
                : AppTheme.surfaceLight,
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            border: Border.all(
              color: widget.isSelected
                  ? widget.mood.color.withValues(alpha: 0.4)
                  : AppTheme.borderSubtle,
              width: widget.isSelected ? 1.5 : 1,
            ),
          ),
          child: Center(
            child: Icon(
              widget.mood.icon,
              size: 24,
              color: widget.isSelected
                  ? widget.mood.color
                  : AppTheme.textHint,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
