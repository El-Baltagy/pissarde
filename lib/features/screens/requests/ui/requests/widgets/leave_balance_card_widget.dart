import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_balance_res/get_leaves_balance_res.dart';

class LeaveBalanceCardWidget extends StatelessWidget {
  const LeaveBalanceCardWidget({super.key, required this.item});
  final BalanceItem item;

  @override
  Widget build(BuildContext context) {
    final allocatedTotalHours = item.allocated_breakdown?.total_hours ?? 0;
    final usedTotalHours = item.used_breakdown?.total_hours ?? 0;
    final pendingTotalHours = item.pending_breakdown?.total_hours ?? 0;
    final remainingTotalHours = item.remaining_breakdown?.total_hours ?? 0;

    return Semantics(
      label: 'Leave balance for ${item.leave_type.name}',
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppPadding.p8),
                  decoration: BoxDecoration(
                    color: AppColors.statusLeaveBg,
                    borderRadius: BorderRadius.circular(AppSizes.r10),
                  ),
                  child: const Icon(
                    Icons.beach_access_outlined,
                    color: AppColors.statusLeaveText,
                    size: AppSizes.s20,
                  ),
                ),
                const SizedBox(width: AppSizes.s12),
                Expanded(
                  child: Text(
                    item.leave_type.name,
                    style: AppTextStyles.font14Bold,
                  ),
                )
              ],
            ),
            const SizedBox(height: AppSizes.s12),
            // Segmented Progress bar
            _buildSegmentedProgressBar(
              allocated: allocatedTotalHours,
              used: usedTotalHours,
              pending: pendingTotalHours,
              remaining: remainingTotalHours,
            ),
            const SizedBox(height: AppSizes.s12),
            // 2x2 Breakdown Grid
            Column(
              spacing: AppSizes.s8,
              children: [
                Row(
                  spacing: AppSizes.s8,
                  children: [
                    Expanded(
                      child: _breakdownTile(
                        title: 'allocated_days'.tr(),
                        breakdown: item.allocated_breakdown,
                        color: AppColors.statusLeaveText,
                      ),
                    ),
                    Expanded(
                      child: _breakdownTile(
                        title: 'used_days'.tr(),
                        breakdown: item.used_breakdown,
                        color: AppColors.statusAbsentText,
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: AppSizes.s8,
                  children: [
                    Expanded(
                      child: _breakdownTile(
                        title: 'pending_days'.tr(),
                        breakdown: item.pending_breakdown,
                        color: AppColors.tagReviewText,
                      ),
                    ),
                    Expanded(
                      child: _breakdownTile(
                        title: 'remaining_days'.tr(),
                        breakdown: item.remaining_breakdown,
                        color: AppColors.tagApprovedText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }



  Widget _buildSegmentedProgressBar({
    required int allocated,
    required int used,
    required int pending,
    required int remaining,
  }) {
    final sumParts = used + pending + remaining;
    final total = allocated > sumParts ? allocated : sumParts;
    final unallocated = total - sumParts;

    if (total <= 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.r4),
        child: Container(
          height: 8,
          width: double.infinity,
          color: AppColors.cardBorder,
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.r4),
      child: SizedBox(
        height: 8,
        child: Row(
          children: [
            if (used > 0)
              Expanded(
                flex: used,
                child: Container(color: AppColors.statusAbsentText),
              ),
            if (pending > 0)
              Expanded(
                flex: pending,
                child: Container(color: AppColors.tagReviewText),
              ),
            if (remaining > 0)
              Expanded(
                flex: remaining,
                child: Container(color: AppColors.tagApprovedText),
              ),
            if (unallocated > 0)
              Expanded(
                flex: unallocated,
                child: Container(
                  color: AppColors.statusLeaveText.withValues(alpha: 0.25),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatDaysAndHours(BreakDownItem? breakdown) {
    final days = breakdown?.days ?? 0;
    final hours = breakdown?.hours ?? 0;
    final dayUnit = days == 1 ? 'day'.tr() : 'days'.tr();
    final hourUnit = hours == 1 ? 'hour'.tr() : 'hours'.tr();

    if (hours > 0 && days > 0) {
      return '$days $dayUnit · $hours $hourUnit';
    }
    if (hours > 0) {
      return '$hours $hourUnit';
    }
    return '$days $dayUnit';
  }

  Widget _breakdownTile({
    required String title,
    required BreakDownItem? breakdown,
    required Color color,
  }) {
    final apiLabel = breakdown?.label?.trim();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
        vertical: AppPadding.p8,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppSizes.r10),
        border: Border.all(
          color: color.withValues(alpha: 0.18),
          width: AppSizes.s1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.s4,
        children: [
          Row(
            spacing: AppSizes.s6,
            children: [
              Container(
                width: AppSizes.s6,
                height: AppSizes.s6,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),

              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.font11Regular.copyWith(
                    color: AppColors.contractorGreyText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          Text(
            // (apiLabel != null && apiLabel.isNotEmpty)
            //     ? apiLabel
            //     :
            _formatDaysAndHours(breakdown),
            style: AppTextStyles.font13Medium.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
