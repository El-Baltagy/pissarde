import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/home/data/model/leaves_record_res/leaves_record_res.dart';

/// Displays a single employee leave record for Manager / HR views.
class LeaveRecordCardWidget extends StatelessWidget {
  const LeaveRecordCardWidget({super.key, required this.item});

  final LeavesRecordItem item;

  @override
  Widget build(BuildContext context) {
    final leaveTypeName = _localizedLeaveTypeName(context);

    return Semantics(
      label: 'Leave record for ${item.user.name}',
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s10,
          children: [
            // Header: employee avatar, name/code, status badge
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppPadding.p8),
                  decoration: BoxDecoration(
                    color: AppColors.roleSwitchBg,
                    borderRadius: BorderRadius.circular(AppSizes.r10),
                  ),
                  child: Icon(
                    Icons.person_outline_rounded,
                    color: Theme.of(context).primaryColor,
                    size: AppSizes.s20,
                  ),
                ),
                const SizedBox(width: AppSizes.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSizes.s2,
                    children: [
                      TickerText(
                        child: Text(
                          item.user.name,
                          style: AppTextStyles.font14Bold,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (item.user.branch?.name != null)
                      TickerText(
                        child: Text(
                          item.user.branch!.name,
                          style: AppTextStyles.font12Regular.copyWith(
                            color: AppColors.contractorGreyText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSizes.s8),
                _statusBadge(),
              ],
            ),

            // Leave type + duration chips
            Wrap(
              spacing: AppSizes.s8,
              runSpacing: AppSizes.s6,
              children: [
                if (item.user.employee_code.isNotEmpty)
                _infoChip(
                  Icons.person,
                  item.user.employee_code,
                  color: context.theme.secondaryHeaderColor,
                  bg: context.theme.primaryColor,
                ),
                if (leaveTypeName.isNotEmpty)
                  _infoChip(
                    Icons.beach_access_outlined,
                    leaveTypeName,
                    color: AppColors.statusLeaveText,
                    bg: AppColors.statusLeaveBg,
                  ),
                if (item.total_days != null && item.total_days! > 0)
                  _infoChip(
                    Icons.calendar_view_day_outlined,
                    '${item.total_days} ${item.total_days == 1 ? 'day'.tr() : 'days'.tr()}',
                  ),
                if (item.hours != null && item.hours! > 0)
                  _infoChip(
                    Icons.schedule_outlined,
                    '${item.hours} ${item.hours == 1 ? 'hour'.tr() : 'hours'.tr()}',
                  ),
              ],
            ),

            // Dates row
            if (item.start_date != null || item.end_date != null)
              Row(
                spacing: AppSizes.s8,
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: AppSizes.s14,
                    color: AppColors.contractorGreyText,
                  ),
                  Flexible(
                    child: Text(
                      item.end_date != null &&
                              item.end_date!.isNotEmpty &&
                              item.end_date != item.start_date
                          ? '${item.start_date ?? '—'} → ${item.end_date}'
                          : (item.start_date ?? item.end_date ?? '—'),
                      style: AppTextStyles.font12Regular,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

            // Reason
            if (item.reason != null && item.reason!.trim().isNotEmpty)
              Text(
                item.reason!.trim(),
                style: AppTextStyles.font12Regular.copyWith(
                  color: AppColors.contractorGreyText,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

            // Review notes
            if (item.review_notes != null &&
                item.review_notes!.trim().isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p10,
                  vertical: AppPadding.p8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.roleSwitchBg,
                  borderRadius: BorderRadius.circular(AppSizes.r8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSizes.s6,
                  children: [
                    const Icon(
                      Icons.rate_review_outlined,
                      size: AppSizes.s14,
                      color: AppColors.contractorGreyText,
                    ),
                    Expanded(
                      child: Text(
                        item.review_notes!.trim(),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Contact footer
            if (item.user.phone.isNotEmpty ||
                (item.user.email != null && item.user.email!.isNotEmpty))
              Row(
                spacing: AppSizes.s12,
                children: [
                  if (item.user.phone.isNotEmpty)
                    Flexible(
                      child: _metaRow(
                        Icons.phone_outlined,
                        item.user.phone,
                      ),
                    ),
                  if (item.user.email != null && item.user.email!.isNotEmpty)
                    Flexible(
                      child: _metaRow(
                        Icons.email_outlined,
                        item.user.email!,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  String _localizedLeaveTypeName(BuildContext context) {
    final type = item.leave_type;
    if (type == null) return '';
    switch (context.locale.languageCode) {
      case 'ar':
        return type.name_ar.isNotEmpty ? type.name_ar : type.name;
      case 'tr':
        return type.name_tr.isNotEmpty ? type.name_tr : type.name;
      default:
        return type.name_en.isNotEmpty ? type.name_en : type.name;
    }
  }

  Widget _statusBadge() {
    Color bg;
    Color text;
    switch (item.status.toLowerCase()) {
      case 'approved':
        bg = AppColors.tagApprovedBg;
        text = AppColors.tagApprovedText;
        break;
      case 'rejected':
        bg = AppColors.statusAbsentBg;
        text = AppColors.statusAbsentText;
        break;
      case 'cancelled':
        bg = const Color(0xFFF3F4F6);
        text = AppColors.contractorGreyText;
        break;
      default:
        bg = AppColors.tagReviewBg;
        text = AppColors.tagReviewText;
    }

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
        item.status.toLowerCase().tr(),
        style: AppTextStyles.font11Bold.copyWith(color: text),
      ),
    );
  }

  Widget _infoChip(
    IconData icon,
    String text, {
    Color? color,
    Color? bg,
  }) {
    final fg = color ?? AppColors.lightTextPrimary;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p8,
        vertical: AppPadding.p4,
      ),
      decoration: BoxDecoration(
        color: bg ?? AppColors.roleSwitchBg,
        borderRadius: BorderRadius.circular(AppSizes.r8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSizes.s4,
        children: [
          Icon(icon, size: AppSizes.s12, color: fg),
          Text(
            text,
            style: AppTextStyles.font11Bold.copyWith(color: fg),
          ),
        ],
      ),
    );
  }

  Widget _metaRow(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSizes.s4,
      children: [
        Icon(icon, size: AppSizes.s12, color: AppColors.contractorGreyText),
        Flexible(
          child: Text(
            text,
            style: AppTextStyles.font11Regular.copyWith(
              color: AppColors.contractorGreyText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
