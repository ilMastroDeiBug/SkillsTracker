import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_theme.dart';
import '../controllers/daily_log_controller.dart';

/// Toggle chips for adding modular blocks to a day.
/// No emojis — uses Material Icons with desaturated module colors.
class ModuleChipBar extends StatelessWidget {
  final Set<ModuleType> activeModules;
  final ValueChanged<ModuleType> onToggle;

  const ModuleChipBar({
    super.key,
    required this.activeModules,
    required this.onToggle,
  });

  static const List<_ModuleChipData> _modules = [
    _ModuleChipData(
      type: ModuleType.mtb,
      icon: Icons.directions_bike_rounded,
      label: 'MTB',
      color: AppTheme.accentMtb,
    ),
    _ModuleChipData(
      type: ModuleType.gym,
      icon: Icons.fitness_center_rounded,
      label: 'Palestra',
      color: AppTheme.accentGym,
    ),
    _ModuleChipData(
      type: ModuleType.productivity,
      icon: Icons.terminal_rounded,
      label: 'Produttivita',
      color: AppTheme.accentProductivity,
    ),
    _ModuleChipData(
      type: ModuleType.lifestyle,
      icon: Icons.nightlife_rounded,
      label: 'Lifestyle',
      color: AppTheme.accentLifestyle,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: AppTheme.spacingSm),
          child: Text(
            'MODULI',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 2.0,
                  fontSize: 11,
                  color: AppTheme.textHint,
                ),
          ),
        ),
        Wrap(
          spacing: AppTheme.spacingSm,
          runSpacing: AppTheme.spacingSm,
          children: _modules.map((module) {
            final isActive = activeModules.contains(module.type);
            return GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                onToggle(module.type);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? module.color.withValues(alpha: 0.1)
                      : AppTheme.surface,
                  borderRadius:
                      BorderRadius.circular(AppTheme.radiusFull),
                  border: Border.all(
                    color: isActive
                        ? module.color.withValues(alpha: 0.35)
                        : AppTheme.borderSubtle,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      module.icon,
                      size: 16,
                      color: isActive
                          ? module.color
                          : AppTheme.textHint,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      module.label,
                      style: TextStyle(
                        color: isActive
                            ? module.color
                            : AppTheme.textSecondary,
                        fontSize: 13,
                        fontWeight: isActive
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                    if (isActive) ...[
                      const SizedBox(width: 4),
                      Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: module.color,
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ModuleChipData {
  final ModuleType type;
  final IconData icon;
  final String label;
  final Color color;

  const _ModuleChipData({
    required this.type,
    required this.icon,
    required this.label,
    required this.color,
  });
}
