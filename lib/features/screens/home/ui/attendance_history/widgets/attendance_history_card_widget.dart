import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/home/data/model/history_attendacne_res/history_attendacne_res.dart';

/// Card displaying a single attendance history record.
class AttendanceHistoryCardWidget extends StatelessWidget {
  const AttendanceHistoryCardWidget({super.key, required this.item});

  final DataItem item;

  /// Resolves status badge background and foreground colors from status value.
  ({Color bg, Color fg}) _statusColors() {
    switch (item.status.value) {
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

  @override
  Widget build(BuildContext context) {
    final statusPalette = _statusColors();

    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.r14),
        border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.s12,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: AppSizes.s8,
                children: [
                  Icon(
                    Icons.event_available_outlined,
                    size: AppSizes.s18,
                    color: context.theme.primaryColor,
                  ),
                  Text(
                    item.date  ,
                    style: AppTextStyles.font14Bold,
                  ),
                ],
              ),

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
                  item.status.label,
                  style: AppTextStyles.font11Bold.copyWith(
                    color: statusPalette.fg,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: AppSizes.s1, color: AppColors.cardBorder),
          Row(
            children: [
              if([
                item.check_in_at,
                item.check_in_method?.label,
              ].every((element) => element != null))
              Expanded(
                child: _buildTimeBox(
                  label: 'check_in'.tr(),
                  value: DateTimeHelper.formatDateTimeFromString(item.check_in_at! ,DateFormat(DateTimeHelper.formatTimeOnly))  ,
                  subLabel: item.check_in_method!.label,
                ),
              ),
              if([
                item.check_out_at,
                item.check_out_method?.label,
              ].every((element) => element != null))
              Expanded(
                child: _buildTimeBox(
                  label: 'check_out'.tr(),
                  value: DateTimeHelper.formatDateTimeFromString(item.check_out_at! ,DateFormat(DateTimeHelper.formatTimeOnly)),
                  subLabel: item.check_out_method!.label,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${item.branch.name} • ${item.shift.name}',
                style: AppTextStyles.font12Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
              Text(
                '${'worked_time'.tr()}: ${item.worked_time}',
                style: AppTextStyles.font12SemiBold.copyWith(
                  color: context.theme.primaryColor,
                ),
              ),
            ],
          ),
          if ((item.late_minutes??0) > 0 || (item.early_departure_minutes??0) > 0)
            Wrap(
              spacing: AppSizes.s8,
              runSpacing: AppSizes.s6,
              children: [
                if ((item.late_minutes??0 )> 0)
                  _buildMetricChip(
                    '${'late'.tr()}: ${item.late_minutes} ${'minutes'.tr()}',
                    AppColors.statusLateBg,
                    AppColors.statusLateText,
                  ),
                if ((item.early_departure_minutes??0) > 0)
                  _buildMetricChip(
                    '${'early_departure'.tr()}: ${item.early_departure_minutes} ${'minutes'.tr()}',
                    AppColors.tagReviewBg,
                    AppColors.tagReviewText,
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildTimeBox({
    required String label,
    required String value,
    required String subLabel,
  }) {
    return Container(
      margin: const EdgeInsetsDirectional.only(end: AppPadding.p8),
      padding: const EdgeInsets.all(AppPadding.p10),
      decoration: BoxDecoration(
        color: AppColors.metricContainerBg,
        borderRadius: BorderRadius.circular(AppSizes.r10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.s2,
        children: [
          Text(
            label,
            style: AppTextStyles.font11Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.font13Medium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subLabel,
            style: AppTextStyles.font10Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricChip(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p8,
        vertical: AppPadding.p4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSizes.r8),
      ),
      child: Text(
        text,
        style: AppTextStyles.font11Bold.copyWith(color: fg),
      ),
    );
  }
}
