import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';

class CalendarPickerDialog extends StatefulWidget {
  const CalendarPickerDialog({
    super.key,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: CalendarPickerDialog(
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        ),
      ),
    );
  }

  @override
  State<CalendarPickerDialog> createState() => _CalendarPickerDialogState();
}

class _CalendarPickerDialogState extends State<CalendarPickerDialog> {
  late DateTime _focusedMonth;
  late DateTime _selectedDate;
  bool _showYearPicker = false;
  ScrollController? _yearScrollController;

  static const _weekLabels = ['Mon', 'Tu', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _focusedMonth = DateTime(widget.initialDate.year, widget.initialDate.month);
  }

  @override
  void dispose() {
    _yearScrollController?.dispose();
    super.dispose();
  }

  void _toggleYearPicker() {
    final willShow = !_showYearPicker;
    if (willShow) {
      _yearScrollController?.dispose();
      final selectedIndex = _focusedMonth.year - widget.firstDate.year;
      final itemExtent = 36.h;
      final offset = (selectedIndex * itemExtent - 180.h / 2 + itemExtent / 2)
          .clamp(0.0, double.infinity);
      _yearScrollController = ScrollController(initialScrollOffset: offset);
    } else {
      _yearScrollController?.dispose();
      _yearScrollController = null;
    }
    setState(() => _showYearPicker = willShow);
  }

  void _prevMonth() => setState(
    () => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1),
  );

  void _nextMonth() => setState(
    () => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1),
  );

  /// Builds a flat list of days to display, including leading/trailing overflow
  /// days from adjacent months to fill complete 7-column rows.
  List<DateTime> _buildDays() {
    final firstOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    // weekday: Mon=1 … Sun=7; we need (weekday-1) leading cells
    final leadingCount = firstOfMonth.weekday - 1;
    final daysInMonth = DateUtils.getDaysInMonth(
      _focusedMonth.year,
      _focusedMonth.month,
    );
    final prevMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
    final daysInPrev = DateUtils.getDaysInMonth(
      prevMonth.year,
      prevMonth.month,
    );

    final List<DateTime> days = [];

    for (int i = leadingCount - 1; i >= 0; i--) {
      days.add(
        DateTime(_focusedMonth.year, _focusedMonth.month - 1, daysInPrev - i),
      );
    }
    for (int d = 1; d <= daysInMonth; d++) {
      days.add(DateTime(_focusedMonth.year, _focusedMonth.month, d));
    }
    final trailingCount = (7 - days.length % 7) % 7;
    for (int d = 1; d <= trailingCount; d++) {
      days.add(DateTime(_focusedMonth.year, _focusedMonth.month + 1, d));
    }
    return days;
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final days = _buildDays();
    final rowCount = days.length ~/ 7;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 12.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select a date',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textGrey.withAlpha(150),
            ),
          ),
          12.verticalSpace,
          _buildMonthYearRow(context),
          12.verticalSpace,
          if (_showYearPicker)
            _buildYearPicker(context)
          else ...[
            _buildWeekdayHeader(context),
            8.verticalSpace,
            _buildGrid(context, days, rowCount),
          ],
          8.verticalSpace,
          _buildActions(context),
        ],
      ),
    );
  }

  Widget _buildMonthYearRow(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2F7),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: _prevMonth,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Icon(
                      Icons.chevron_left,
                      size: 20.sp,
                      color: AppColors.iconGrey,
                    ),
                  ),
                ),
                Text(
                  _monthNames[_focusedMonth.month - 1],
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
                GestureDetector(
                  onTap: _nextMonth,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Icon(
                      Icons.chevron_right,
                      size: 20.sp,
                      color: AppColors.iconGrey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        8.horizontalSpace,
        GestureDetector(
          onTap: _toggleYearPicker,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              // color: const Color(0xFFF0F0F0),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${_focusedMonth.year}',
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.primaryDark,
                  ),
                ),
                4.horizontalSpace,
                Icon(
                  _showYearPicker
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 18.sp,
                  color: AppColors.primaryDark,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWeekdayHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: _weekLabels
          .map(
            (label) => Expanded(
              child: Center(
                child: Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.textGrey),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildGrid(BuildContext context, List<DateTime> days, int rowCount) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: List.generate(rowCount, (row) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Row(
            children: List.generate(7, (col) {
              final day = days[row * 7 + col];
              final inCurrentMonth = day.month == _focusedMonth.month;
              final isSelected = _isSameDay(day, _selectedDate);

              return Expanded(
                child: GestureDetector(
                  onTap: inCurrentMonth
                      ? () => setState(() => _selectedDate = day)
                      : null,
                  child: Container(
                    height: 36.h,
                    alignment: Alignment.center,
                    decoration: isSelected
                        ? BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          )
                        : null,
                    child: Text(
                      '${day.day}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: isSelected
                            ? Colors.white
                            : inCurrentMonth
                            ? AppColors.primaryDark
                            : AppColors.textGrey2,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }

  Widget _buildYearPicker(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final firstYear = widget.firstDate.year;
    final lastYear = widget.lastDate.year;
    return SizedBox(
      height: 180.h,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: ListView.builder(
          controller: _yearScrollController,
          itemExtent: 36.h,
          itemCount: lastYear - firstYear + 1,
          itemBuilder: (context, index) {
            final year = firstYear + index;
            final isSelected = year == _focusedMonth.year;
            return GestureDetector(
              onTap: () => setState(() {
                _focusedMonth = DateTime(year, _focusedMonth.month);
                _showYearPicker = false;
              }),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                alignment: Alignment.center,
                decoration: isSelected
                    ? BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      )
                    : null,
                child: Text(
                  '$year',
                  style: textTheme.bodyMedium?.copyWith(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.primaryDark,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          ),
          child: Text('Cancel', style: textTheme.bodyLarge),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_selectedDate),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          ),
          child: Text('OK', style: textTheme.bodyLarge),
        ),
      ],
    );
  }
}
