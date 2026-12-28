import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/1-create_shift_req_param.dart';

import '../../../../../../core/localization/localized12hr.dart';

class WorkingDaysSelector extends StatelessWidget {
  const WorkingDaysSelector({
    super.key,
    required this.weeklyScheduleNotifier,
    required this.defaultStartTime,
    required this.defaultEndTime,
  });

  final ValueNotifier<Map<int, WeeklyScheduleDayParam>> weeklyScheduleNotifier;
  final String Function() defaultStartTime;
  final String Function() defaultEndTime;

  static const List<int> dayIds = [0, 1, 2, 3, 4, 5, 6];
  static const int minSelectedDays = 2;

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale.languageCode;

    return ValueListenableBuilder<Map<int, WeeklyScheduleDayParam>>(
      valueListenable: weeklyScheduleNotifier,
      builder: (context, scheduleMap, _) {
        final sortedDayIds = scheduleMap.keys.toList()..sort();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSizes.s12,
          children: [
            Wrap(
              spacing: AppSizes.s8,
              runSpacing: AppSizes.s8,
              children: dayIds.map((dayId) {
                final isSelected = scheduleMap.containsKey(dayId);
                return FilterChip(
                  label: Text(
                    DateTimeHelper.getWeekdayName(dayId, locale: currentLocale),
                    style: AppTextStyles.font13Medium.copyWith(
                      color: isSelected
                          ? context.theme.scaffoldBackgroundColor
                          : context.theme.colorScheme.onSurface,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: context.theme.primaryColor,
                  backgroundColor: AppColors.cardBackground,
                  checkmarkColor: context.theme.scaffoldBackgroundColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.r8),
                    side: BorderSide(
                      color: isSelected
                          ? context.theme.primaryColor
                          : AppColors.cardBorder,
                    ),
                  ),
                  onSelected: (selected) {
                    final updated =
                        Map<int, WeeklyScheduleDayParam>.from(scheduleMap);
                    if (selected) {
                      updated[dayId] = WeeklyScheduleDayParam(
                        start_time: _normalizedTime(defaultStartTime(), '08:00'),
                        end_time: _normalizedTime(defaultEndTime(), '16:00'),
                      );
                    } else if (updated.length > minSelectedDays) {
                      updated.remove(dayId);
                    }
                    weeklyScheduleNotifier.value = updated;
                  },
                );
              }).toList(),
            ),
            if (sortedDayIds.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  children: List.generate(sortedDayIds.length, (index) {
                    final dayId = sortedDayIds[index];
                    final daySchedule = scheduleMap[dayId]!;
                    final isLast = index == sortedDayIds.length - 1;

                    return Column(
                      children: [
                        _DayScheduleRow(
                          dayName: DateTimeHelper.getWeekdayName(
                            dayId,
                            locale: currentLocale,
                            isShort: false,
                          ),
                          startTime: daySchedule.start_time,
                          endTime: daySchedule.end_time,
                          onStartTap: () => _pickTime(
                            context: context,
                            currentValue: daySchedule.start_time,
                            fallback: const TimeOfDay(hour: 8, minute: 0),
                            onPicked: (formatted) {
                              final updated =
                                  Map<int, WeeklyScheduleDayParam>.from(
                                      scheduleMap);
                              updated[dayId] = WeeklyScheduleDayParam(
                                start_time: formatted,
                                end_time: daySchedule.end_time,
                              );
                              weeklyScheduleNotifier.value = updated;
                            },
                          ),
                          onEndTap: () => _pickTime(
                            context: context,
                            currentValue: daySchedule.end_time,
                            fallback: const TimeOfDay(hour: 16, minute: 0),
                            onPicked: (formatted) {
                              final updated =
                                  Map<int, WeeklyScheduleDayParam>.from(
                                      scheduleMap);
                              updated[dayId] = WeeklyScheduleDayParam(
                                start_time: daySchedule.start_time,
                                end_time: formatted,
                              );
                              weeklyScheduleNotifier.value = updated;
                            },
                          ),
                        ),
                        if (!isLast)
                          const Divider(
                            height: 1,
                            color: AppColors.cardBorder,
                          ),
                      ],
                    );
                  }),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _pickTime({
    required BuildContext context,
    required String currentValue,
    required TimeOfDay fallback,
    required ValueChanged<String> onPicked,
  }) async {
    final picked = await showTimePicker(
      context: context,
      builder: (context, child) {
        return Localizations.override(
          context: context,
          delegates: const [Force12HourDelegate()],
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(
              alwaysUse24HourFormat: false,
            ),
            child: child!,
          ),
        );
      },
      initialTime: _parseTime(currentValue) ?? fallback,
    );
    if (picked != null) {
      final formatted = DateTimeHelper.toHourMinute(
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}',
      );
      onPicked(formatted);
    }
  }

  String _normalizedTime(String value, String fallback) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return fallback;
    return DateTimeHelper.toHourMinute(trimmed);
  }

  TimeOfDay? _parseTime(String val) {
    if (val.isEmpty || !val.contains(':')) return null;
    final parts = val.split(':');
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h != null && m != null) return TimeOfDay(hour: h, minute: m);
    return null;
  }
}

class _DayScheduleRow extends StatelessWidget {
  const _DayScheduleRow({
    required this.dayName,
    required this.startTime,
    required this.endTime,
    required this.onStartTap,
    required this.onEndTap,
  });

  final String dayName;
  final String startTime;
  final String endTime;
  final VoidCallback onStartTap;
  final VoidCallback onEndTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p12,
        vertical: AppPadding.p10,
      ),
      child: Row(
        children: [
          Container(
            width: AppSizes.s8,
            height: AppSizes.s8,
            decoration: BoxDecoration(
              color: context.theme.primaryColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSizes.s8),
          Expanded(
            child: Text(
              dayName,
              style: AppTextStyles.font13Medium.copyWith(
                color: context.theme.colorScheme.onSurface,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _TimePill(
            time: startTime,
            onTap: onStartTap,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p6),
            child: Icon(
              Icons.arrow_forward_rounded,
              size: AppSizes.s14,
              color: AppColors.contractorGreyText,
            ),
          ),
          _TimePill(
            time: endTime,
            onTap: onEndTap,
          ),
        ],
      ),
    );
  }
}

class _TimePill extends StatelessWidget {
  const _TimePill({
    required this.time,
    required this.onTap,
  });

  final String time;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.r8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p10,
          vertical: AppPadding.p6,
        ),
        decoration: BoxDecoration(
          color: AppColors.roleSwitchBg,
          borderRadius: BorderRadius.circular(AppSizes.r8),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSizes.s4,
          children: [
            Icon(
              Icons.access_time_rounded,
              size: AppSizes.s14,
              color: context.theme.primaryColor,
            ),
            Text(
              time,
              style: AppTextStyles.font12SemiBold.copyWith(
                color: context.theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
