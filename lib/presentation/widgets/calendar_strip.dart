import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/app_theme.dart';

/// Horizontal scrollable calendar strip with glassmorphism styling.
///
/// Features:
/// - Emerald accent for selected day
/// - Dot indicators for days with data
/// - Month navigation
/// - Auto-scroll to selected date
class CalendarStrip extends StatefulWidget {
  final DateTime selectedDate;
  final Set<DateTime> datesWithData;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<DateTime>? onMonthChanged;

  const CalendarStrip({
    super.key,
    required this.selectedDate,
    required this.datesWithData,
    required this.onDateSelected,
    this.onMonthChanged,
  });

  @override
  State<CalendarStrip> createState() => _CalendarStripState();
}

class _CalendarStripState extends State<CalendarStrip> {
  late ScrollController _scrollController;
  late DateTime _displayedMonth;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _displayedMonth = DateTime(
      widget.selectedDate.year,
      widget.selectedDate.month,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
  }

  @override
  void didUpdateWidget(CalendarStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate) {
      final newMonth = DateTime(
        widget.selectedDate.year,
        widget.selectedDate.month,
      );
      if (newMonth != _displayedMonth) {
        setState(() => _displayedMonth = newMonth);
      }
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelected());
    }
  }

  void _scrollToSelected() {
    final dayIndex = widget.selectedDate.day - 1;
    final targetOffset = dayIndex * 60.0;
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        targetOffset - (MediaQuery.of(context).size.width / 2 - 30),
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _changeMonth(int delta) {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month + delta,
      );
    });
    widget.onMonthChanged?.call(_displayedMonth);
  }

  int _daysInMonth(DateTime month) =>
      DateTime(month.year, month.month + 1, 0).day;

  bool _isSelected(DateTime date) =>
      date.year == widget.selectedDate.year &&
      date.month == widget.selectedDate.month &&
      date.day == widget.selectedDate.day;

  bool _hasData(DateTime date) => widget.datesWithData.any(
        (d) =>
            d.year == date.year &&
            d.month == date.month &&
            d.day == date.day,
      );

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  @override
  Widget build(BuildContext context) {
    final daysCount = _daysInMonth(_displayedMonth);
    final monthLabel =
        DateFormat('MMMM yyyy', 'it_IT').format(_displayedMonth);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Month header
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: AppTheme.spacingMd),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => _changeMonth(-1),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceLight,
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusSm),
                    border:
                        Border.all(color: AppTheme.borderSubtle, width: 1),
                  ),
                  child: const Icon(Icons.chevron_left_rounded,
                      size: 20, color: AppTheme.textSecondary),
                ),
              ),
              Text(
                monthLabel.toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 2.0,
                      fontSize: 12,
                      color: AppTheme.textMuted,
                    ),
              ),
              GestureDetector(
                onTap: () => _changeMonth(1),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceLight,
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusSm),
                    border:
                        Border.all(color: AppTheme.borderSubtle, width: 1),
                  ),
                  child: const Icon(Icons.chevron_right_rounded,
                      size: 20, color: AppTheme.textSecondary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.spacingSm),

        // Day tiles
        SizedBox(
          height: 76,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingMd),
            itemCount: daysCount,
            itemBuilder: (context, index) {
              final date = DateTime(
                _displayedMonth.year,
                _displayedMonth.month,
                index + 1,
              );
              final isSelected = _isSelected(date);
              final hasData = _hasData(date);
              final isToday = _isToday(date);
              final dayName =
                  DateFormat('E', 'it_IT').format(date).substring(0, 2).toUpperCase();

              return GestureDetector(
                onTap: () => widget.onDateSelected(date),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  width: 52,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.primary
                        : AppTheme.surface,
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusMd),
                    border: isToday && !isSelected
                        ? Border.all(
                            color: AppTheme.primary.withValues(alpha: 0.4),
                            width: 1.5,
                          )
                        : Border.all(
                            color: AppTheme.borderSubtle,
                            width: 1,
                          ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        dayName,
                        style: TextStyle(
                          color: isSelected
                              ? AppTheme.background.withValues(alpha: 0.7)
                              : AppTheme.textHint,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${date.day}',
                        style: TextStyle(
                          color: isSelected
                              ? AppTheme.background
                              : AppTheme.textPrimary,
                          fontSize: 17,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: hasData
                              ? (isSelected
                                  ? AppTheme.background
                                  : AppTheme.primary)
                              : Colors.transparent,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
