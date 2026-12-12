import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/home/data/model/get_currenttendance_users/get_currenttendance_users.dart';

class AttendanceRecordCardWidget extends StatelessWidget {
  const AttendanceRecordCardWidget({super.key, required this.item});

  final CurrentAttendanceUser item;

  /// Resolves status badge background and foreground colors from status value.
  ({Color bg, Color fg}) _statusColors() {
    switch (item.status?.value) {
      case 'present':
      case 'on_time':
        return (bg: AppColors.statusPresentBg, fg: AppColors.statusPresentText);
      case 'late':
        return (bg: AppColors.statusLateBg, fg: AppColors.statusLateText);
      case 'absent':
        return (bg: AppColors.statusAbsentBg, fg: AppColors.statusAbsentText);
      case 'on_leave':
      case 'leave':
        return (bg: AppColors.statusLeaveBg, fg: AppColors.statusLeaveText);
      default:
        return (
          bg: AppColors.roleSwitchBg,
          fg: AppColors.contractorGreyText,
        );
    }
  }

  String _formatTime(String? raw) {
    if (raw == null || raw.isEmpty) return '--:--';
    return DateTimeHelper.formatDateTimeFromString(
      raw,
      DateFormat(DateTimeHelper.formatTimeOnly),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusPalette = _statusColors();
    final metricChips = <({String text, Color bg, Color fg})>[
      if (item.worked_time != null && item.worked_time!.isNotEmpty)
        (
          text: '${'worked_time'.tr()}: ${item.worked_time}',
          bg: AppColors.roleSwitchBg,
          fg: context.theme.colorScheme.onSurface,
        ),
      if ((item.late_minutes ?? 0) > 0)
        (
          text: '${'late'.tr()}: ${item.late_minutes} ${'minutes'.tr()}',
          bg: AppColors.statusLateBg,
          fg: AppColors.statusLateText,
        ),
      if ((item.overtime_minutes ?? 0) > 0)
        (
          text: '${'overtime'.tr()}: ${item.overtime_minutes} ${'minutes'.tr()}',
          bg: AppColors.statusPresentBg,
          fg: AppColors.statusPresentText,
        ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.r14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.s12,
        children: [
          Row(
            spacing: AppSizes.s12,
            children: [
              Container(
                padding: const EdgeInsets.all(AppPadding.p8),
                decoration: BoxDecoration(
                  color: AppColors.roleSwitchBg,
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                ),
                child: Icon(
                  Icons.person_outline,
                  color: context.theme.primaryColor,
                  size: AppSizes.s20,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSizes.s2,
                  children: [
                    Text(
                      item.user.name,
                      style: AppTextStyles.font14Bold.copyWith(
                        color: context.theme.colorScheme.onSurface,
                      ),
                    ),
                    if (item.user.employee_code.isNotEmpty)
                      Text(
                        item.user.employee_code,
                        style: AppTextStyles.font11Regular.copyWith(
                          color: AppColors.contractorGreyText,
                        ),
                      ),
                  ],
                ),
              ),
              if (item.status != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p10,
                    vertical: AppPadding.p4,
                  ),
                  decoration: BoxDecoration(
                    color: statusPalette.bg,
                    borderRadius: BorderRadius.circular(AppSizes.r20),
                  ),
                  child: Text(
                    item.status!.label,
                    style: AppTextStyles.font12Medium.copyWith(
                      color: statusPalette.fg,
                    ),
                  ),
                ),
            ],
          ),
          Wrap(
            spacing: AppSizes.s12,
            runSpacing: AppSizes.s6,
            children: [
              _MetaChip(
                icon: Icons.calendar_today_outlined,
                text: item.date,
              ),
              if (item.branch != null)
                _MetaChip(
                  icon: Icons.storefront_outlined,
                  text: item.branch!.name,
                ),
              if (item.shift != null)
                _MetaChip(
                  icon: Icons.schedule_outlined,
                  text: item.shift!.name,
                ),
            ],
          ),
          if(item.status?.value!='absent')
        ...[
          Container(
            padding: const EdgeInsets.all(AppPadding.p10),
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(AppSizes.r10),
            ),
            child: Row(
              spacing: AppSizes.s12,
              children: [
                _TimeColumn(
                  icon: Icons.login_rounded,
                  label: 'check_in_date'.tr(),
                  time: item.check_in_at.toString(),
                  // time: _formatTime("2026-12-12T02:15:00+00:00"),
                  method: item.check_in_method?.label,
                ),
                _TimeColumn(
                  icon: Icons.logout_rounded,
                  label: 'check_out_date'.tr(),
                  time: _formatTime(item.check_out_at),
                  method: item.check_out_method?.label,
                ),
              ],
            ),
          ),
          if (metricChips.isNotEmpty)
            Wrap(
              spacing: AppSizes.s8,
              runSpacing: AppSizes.s6,
              children: metricChips
                  .map(
                    (chip) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p10,
                    vertical: AppPadding.p4,
                  ),
                  decoration: BoxDecoration(
                    color: chip.bg,
                    borderRadius: BorderRadius.circular(AppSizes.r8),
                  ),
                  child: Text(
                    chip.text,
                    style: AppTextStyles.font11Regular.copyWith(
                      color: chip.fg,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
                  .toList(),
            ),
        ]
          else
            Text(
              item.check_in_method?.label??'',
              style: AppTextStyles.font11Regular.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          if (item.duty_reason != null && item.duty_reason!.isNotEmpty)
            Text(
              item.duty_reason!,
              style: AppTextStyles.font12Regular.copyWith(
                color: AppColors.contractorGreyText,
              ),
            ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSizes.s4,
      children: [
        Icon(icon, size: AppSizes.s14, color: AppColors.contractorGreyText),
        Text(
          text,
          style: AppTextStyles.font12Regular.copyWith(
            color: AppColors.contractorGreyText,
          ),
        ),
      ],
    );
  }
}

class _TimeColumn extends StatelessWidget {
  const _TimeColumn({
    required this.icon,
    required this.label,
    required this.time,
    this.method,
  });

  final IconData icon;
  final String label;
  final String time;
  final String? method;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        spacing: AppSizes.s6,
        children: [
          Icon(icon, size: AppSizes.s16, color: AppColors.contractorGreyText),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSizes.s2,
              children: [
                Text(
                  label,
                  style: AppTextStyles.font11Regular.copyWith(
                    color: AppColors.contractorGreyText,
                  ),
                ),
                Text(
                  time,
                  style: AppTextStyles.font12Medium.copyWith(
                    color: context.theme.colorScheme.onSurface,
                  ),
                ),
                if (method != null && method!.isNotEmpty)
                  TickerText(
                    child: Text(
                      method!,
                      style: AppTextStyles.font10SemiBold.copyWith(
                        color: AppColors.contractorGreyText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
