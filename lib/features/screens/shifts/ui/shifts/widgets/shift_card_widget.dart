import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/shifts/controller/shifts_cubit.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/2-delete_shift_req_param.dart';
 import '../../../../../../core/extension/double.dart';
import '../../../../../../core/shared/methods/date_helper.dart';
import '../../../../login/data/model/login_res/login_res.dart';

/// Displays summary information for a single shift with edit and delete actions.
class ShiftCardWidget extends StatelessWidget {
  const ShiftCardWidget({
    super.key,
    required this.shift,
    required this.shiftsCubit,
  });

  final Shift shift;
  final ShiftsCubit shiftsCubit;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Shift card for ${shift.name}',
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border:
              Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s10,
          children: [
            // ── Header row ──────────────────────────────────────────────
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppPadding.p8),
                  decoration: BoxDecoration(
                    color: AppColors.roleSwitchBg,
                    borderRadius: BorderRadius.circular(AppSizes.r10),
                  ),
                  child: Icon(
                    Icons.access_time_outlined,
                    color: context.theme.primaryColor,
                    size: AppSizes.s20,
                  ),
                ),
                const SizedBox(width: AppSizes.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSizes.s2,
                    children: [
                      Text(shift.name, style: AppTextStyles.font14Bold),
                      Text(shift.code,
                          style: AppTextStyles.font12Regular),
                    ],
                  ),
                ),
                // ── Active badge ─────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p8,
                      vertical: AppPadding.p4),
                  decoration: BoxDecoration(
                    color: shift.is_active==true
                        ? AppColors.statusPresentBg
                        : AppColors.statusAbsentBg,
                    borderRadius: BorderRadius.circular(AppSizes.r8),
                  ),
                  child: Text(
                    shift.is_active==true  ? 'active'.tr() : 'inactive'.tr(),
                    style: AppTextStyles.font11Bold.copyWith(
                      color: shift.is_active==true
                          ? AppColors.statusPresentText
                          : AppColors.statusAbsentText,
                    ),
                  ),
                ),
              ],
            ),
            // ── Weekly schedule ──────────────────────────────────────────
            if (shift.weekly_schedule.isNotEmpty)
              _WeeklyScheduleSelector(
                schedule: shift.weekly_schedule,
                extendsNextDay: shift.extends_next_day == true,
              ),
            // ── Meta chips ───────────────────────────────────────────────
            Wrap(
              spacing: AppSizes.s16,
              runSpacing: AppSizes.s8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _timeChip(
                  Icons.timer_outlined,
                  '${shift.grace_period_minutes} min',
                ),
                if (shift.employees_count != null)
                  _timeChip(Icons.people_outline, '${shift.employees_count}'),
                if (shift.extends_next_day == true)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p8,
                      vertical: AppPadding.p2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.tagReviewBg,
                      borderRadius: BorderRadius.circular(AppSizes.r6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSizes.s4,
                      children: [
                        const Icon(
                          Icons.nights_stay_outlined,
                          size: AppSizes.s12,
                          color: AppColors.tagReviewText,
                        ),
                        Text(
                          'extends_next_day'.tr(),
                          style: AppTextStyles.font11Bold.copyWith(
                            color: AppColors.tagReviewText,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            // ── Check-in window ──────────────────────────────────────────
            if (shift.checkin_window_start_minutes != null ||
                shift.checkin_window_end_minutes != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p12,
                  vertical: AppPadding.p8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.roleSwitchBg,
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                  border: Border.all(
                    color: AppColors.cardBorder,
                    width: AppSizes.s1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSizes.s6,
                  children: [
                    if (shift.checkin_window_start_minutes != null)
                      _windowRow(
                        context,
                        icon: Icons.login_rounded,
                        label:
                            '${'checkin_window_start_minutes'.tr()} (${'minutes_before_shift'.tr()})',
                        minutes: shift.checkin_window_start_minutes!,
                      ),
                    if (shift.checkin_window_end_minutes != null)
                      _windowRow(
                        context,
                        icon: Icons.logout_rounded,
                        label:
                            '${'checkin_window_end_minutes'.tr()} (${'minutes_after_shift'.tr()})',
                        minutes: shift.checkin_window_end_minutes!,
                      ),
                  ],
                ),
              ),
            // ── Action buttons ───────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: AppSizes.s8,
              children: [
                // Edit button
                OutlinedButton.icon(
                  onPressed: () => _onEdit(context),
                  icon: Icon(
                    Icons.edit_outlined,
                    size: AppSizes.s16,
                    color: context.theme.primaryColor,
                  ),
                  label: Text(
                    'edit_shift'.tr(),
                    style: AppTextStyles.font12Regular.copyWith(
                      color: context.theme.primaryColor
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p12,
                      vertical: AppPadding.p6,
                    ),
                    side: BorderSide(
                        color: context.theme.primaryColor,
                        width: AppSizes.s1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.r8),
                    ),
                  ),
                ),
                // Delete button
                OutlinedButton.icon(
                  onPressed: () => _onDelete(context),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    size: AppSizes.s16,
                    color: AppColors.primaryActionRed,
                  ),
                  label: Text(
                    'delete_shift'.tr(),
                    style: AppTextStyles.font12Regular.copyWith(
                      color: AppColors.primaryActionRed,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p12,
                      vertical: AppPadding.p6,
                    ),
                    side: const BorderSide(
                        color: AppColors.primaryActionRed,
                        width: AppSizes.s1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.r8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Handlers ───────────────────────────────────────────────────────────────

  Future<void> _onEdit(BuildContext context) async {
    final res = await context.push(
      AddEditShiftRoute(
        args: AddEditShiftRouteArgs(
          shiftsCubit: shiftsCubit,
          shiftItem: shift,
        ),
      ),
    );
    // Caller (shifts_screen) will refresh list when res == true
    // but we also trigger a local refresh if the navigation pops successfully
    if (res == true) {
      await shiftsCubit.getListShiftsFunc(Reload());
    }
  }

  void _onDelete(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('delete_shift'.tr()),
        content: Text('are_you_sure_you_want_to_delete_this_shift'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'cancel'.tr(),
              style: AppTextStyles.font14Regular.copyWith(
                color: context.theme.colorScheme.onSurface,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              shiftsCubit.deleteShiftFunc(
                Init(),
                parameter: DeleteShiftReqParam(id: shift.id),
              );
            },
            child: Text(
              'delete_shift'.tr(),
              style: AppTextStyles.font14Regular.copyWith(
                color: AppColors.primaryActionRed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  Widget _timeChip(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSizes.s4,
      children: [
        Icon(icon,
            size: AppSizes.s14, color: AppColors.contractorGreyText),
        Text(text, style: AppTextStyles.font12Regular),
      ],
    );
  }

  Widget _windowRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int minutes,
  }) {
    return Row(
      spacing: AppSizes.s8,
      children: [
        Icon(
          icon,
          size: AppSizes.s14,
          color: context.theme.primaryColor,
        ),
        Expanded(
          child: TickerText(
            child: Text(
              label,
              style: AppTextStyles.font12Regular.copyWith(
                color: AppColors.contractorGreyText,
              ),
            ),
          ),
        ),
        SizedBox.shrink(),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p8,
            vertical: AppPadding.p2,
          ),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppSizes.r8),
            border: Border.all(
              color: AppColors.cardBorder,
              width: AppSizes.s1,
            ),
          ),
          child: Text(
            '$minutes ${'minutes'.tr()}',
            style: AppTextStyles.font11Bold.copyWith(
              color: context.theme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _WeeklyScheduleSelector extends StatefulWidget {
  const _WeeklyScheduleSelector({
    required this.schedule,
    this.extendsNextDay = false,
  });

  final List<WeeklyscheduleItem> schedule;
  final bool extendsNextDay;

  @override
  State<_WeeklyScheduleSelector> createState() =>
      _WeeklyScheduleSelectorState();
}

class _WeeklyScheduleSelectorState extends State<_WeeklyScheduleSelector> {
  int _selectedIndex = 0;

  @override
  void didUpdateWidget(covariant _WeeklyScheduleSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_selectedIndex >= widget.schedule.length) {
      _selectedIndex = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale.languageCode;
    final sortedSchedule = [...widget.schedule]
      ..sort((a, b) => a.id!.compareTo(b.id!));
    final selectedItem = sortedSchedule[_selectedIndex];
    final hasSelectedHours =
        selectedItem.start_time != null && selectedItem.end_time != null;
    final selectedDayName = DateTimeHelper.getWeekdayName(
      selectedItem.id!,
      locale: currentLocale,
      isShort: false,
    );
    final selectedTimeRange = hasSelectedHours
        ? '${DateTimeHelper.toHourMinute(selectedItem.start_time!)} - ${DateTimeHelper.toHourMinute(selectedItem.end_time!)}'
        : '—';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSizes.s8,
      children: [
        Wrap(
          spacing: AppSizes.s6,
          runSpacing: AppSizes.s6,
          children: List.generate(sortedSchedule.length, (index) {
            final item = sortedSchedule[index];
            final isSelected = index == _selectedIndex;
            final hasHours = item.start_time != null && item.end_time != null;
            final dayLabel = DateTimeHelper.getWeekdayName(
              item.id!,
              locale: currentLocale,
              isShort: true,
            );

            return InkWell(
              onTap: () => setState(() => _selectedIndex = index),
              borderRadius: BorderRadius.circular(AppSizes.r6),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p10,
                  vertical: AppPadding.p4,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? context.theme.primaryColor
                      : AppColors.roleSwitchBg,
                  borderRadius: BorderRadius.circular(AppSizes.r6),
                  border: Border.all(
                    color: isSelected
                        ? context.theme.primaryColor
                        : AppColors.cardBorder,
                    width: AppSizes.s1,
                  ),
                ),
                child: Text(
                  dayLabel,
                  style: AppTextStyles.font11Bold.copyWith(
                    color: isSelected
                        ? AppColors.roleSwitchSelectedBg
                        : hasHours
                            ? AppColors.lightTextPrimary
                            : AppColors.lightTextSecondary,
                  ),
                ),
              ),
            );
          }),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p12,
            vertical: AppPadding.p8,
          ),
          decoration: BoxDecoration(
            color: AppColors.roleSwitchBg,
            borderRadius: BorderRadius.circular(AppSizes.r8),
            border: Border.all(
              color: AppColors.cardBorder,
              width: AppSizes.s1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedDayName,
                style: AppTextStyles.font12SemiBold.copyWith(
                  color: context.theme.primaryColor,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSizes.s6,
                children: [
                  Text(
                    selectedTimeRange,
                    style: AppTextStyles.font12SemiBold.copyWith(
                      color: hasSelectedHours
                          ? AppColors.lightTextPrimary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                  if (widget.extendsNextDay && hasSelectedHours)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p6,
                        vertical: AppPadding.p2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.tagReviewBg,
                        borderRadius: BorderRadius.circular(AppSizes.r6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: AppSizes.s2,
                        children: [
                          const Icon(
                            Icons.nights_stay_outlined,
                            size: AppSizes.s12,
                            color: AppColors.tagReviewText,
                          ),
                          Text(
                            '+1',
                            style: AppTextStyles.font11Bold.copyWith(
                              color: AppColors.tagReviewText,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
