import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

/// MTB stats card with glassmorphism — 2x2 grid of numeric inputs.
class MtbStatsCard extends StatelessWidget {
  final double? maxKmh;
  final double? avgKmh;
  final double? elevationGain;
  final double? totalKm;
  final ValueChanged<double?> onMaxKmhChanged;
  final ValueChanged<double?> onAvgKmhChanged;
  final ValueChanged<double?> onElevationGainChanged;
  final ValueChanged<double?> onTotalKmChanged;

  const MtbStatsCard({
    super.key,
    this.maxKmh,
    this.avgKmh,
    this.elevationGain,
    this.totalKm,
    required this.onMaxKmhChanged,
    required this.onAvgKmhChanged,
    required this.onElevationGainChanged,
    required this.onTotalKmChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppTheme.glassContainer(
      padding: const EdgeInsets.all(AppTheme.spacingMd + 4),
      decoration: AppTheme.accentCardDecoration(AppTheme.accentMtb).copyWith(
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
                  color: AppTheme.accentMtb.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.directions_bike_rounded,
                  color: AppTheme.accentMtb,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm + 4),
              Text(
                'Mountain Bike',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.accentMtb,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),

          // 2x2 grid
          Row(
            children: [
              Expanded(
                child: _StatField(
                  icon: Icons.speed_rounded,
                  label: 'Vel. Max',
                  unit: 'km/h',
                  value: maxKmh,
                  onChanged: onMaxKmhChanged,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Expanded(
                child: _StatField(
                  icon: Icons.timer_outlined,
                  label: 'Vel. Media',
                  unit: 'km/h',
                  value: avgKmh,
                  onChanged: onAvgKmhChanged,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingSm),
          Row(
            children: [
              Expanded(
                child: _StatField(
                  icon: Icons.terrain_rounded,
                  label: 'Dislivello',
                  unit: 'm',
                  value: elevationGain,
                  onChanged: onElevationGainChanged,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Expanded(
                child: _StatField(
                  icon: Icons.route_rounded,
                  label: 'Km Totali',
                  unit: 'km',
                  value: totalKm,
                  onChanged: onTotalKmChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatField extends StatelessWidget {
  final IconData icon;
  final String label;
  final String unit;
  final double? value;
  final ValueChanged<double?> onChanged;

  const _StatField({
    required this.icon,
    required this.label,
    required this.unit,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingSm + 4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.borderSubtle, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon,
                  size: 13,
                  color: AppTheme.accentMtb.withValues(alpha: 0.5)),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  color: AppTheme.textHint,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TextField(
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: '0',
              hintStyle: TextStyle(
                color: AppTheme.textHint.withValues(alpha: 0.4),
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
              suffixText: unit,
              suffixStyle: TextStyle(
                color: AppTheme.accentMtb.withValues(alpha: 0.5),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              isDense: true,
              contentPadding: EdgeInsets.zero,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
            controller: TextEditingController(
              text: value != null ? value!.toStringAsFixed(1) : '',
            ),
            onChanged: (text) => onChanged(double.tryParse(text)),
          ),
        ],
      ),
    );
  }
}
