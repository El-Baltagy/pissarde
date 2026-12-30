part of '../attendance_corrections_screen.dart';
class CorrectionCard extends StatelessWidget {
  const CorrectionCard({
    required this.item,
    required this.onApprove,
    required this.onReject,
  });

  final DataItem item;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final isPending = item.status.value == 'my_requests';
    final canReview = isPending && StorageHelper.isAdminOrHrOrSupervisor;
    final statusColor = item.status.value == 'approved'
        ? AppColors.contractorGreen
        : (item.status.value == 'rejected'
        ? AppColors.primaryActionRed
        : AppColors.contractorGreyText);
    final reviewNotes = item.review_notes?.toString().trim() ?? '';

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
              const SizedBox(width: AppSizes.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.user.name,
                      style: AppTextStyles.font14Bold.copyWith(
                        color: context.theme.colorScheme.onSurface,
                      ),
                    ),
                    if (item.user.employee_code.isNotEmpty) ...[
                      const SizedBox(height: AppSizes.s2),
                      Text(
                        item.user.employee_code,
                        style: AppTextStyles.font11Regular.copyWith(
                          color: AppColors.contractorGreyText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p10,
                  vertical: AppPadding.p4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSizes.r20),
                ),
                child: Text(
                  item.status.label,
                  style: AppTextStyles.font12Medium.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
          Row(
            spacing: AppSizes.s6,
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: AppSizes.s14,
                color: AppColors.contractorGreyText,
              ),
              Text(
                item.date,
                style: AppTextStyles.font12Medium.copyWith(
                  color: context.theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(AppPadding.p10),
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(AppSizes.r10),
            ),
            child: Row(
              spacing: AppSizes.s12,
              children: [
                TimeChip(
                  icon: Icons.login_rounded,
                  label: 'check_in_date'.tr(),
                  value: DateTimeHelper.formatDateTimeFromString(
                    item.requested_check_in_at,
                    DateFormat(DateTimeHelper.formatTimeOnly,'en'),
                  ),
                ),
                TimeChip(
                  icon: Icons.logout_rounded,
                  label: 'check_out_date'.tr(),
                  value: DateTimeHelper.formatDateTimeFromString(
                    item.requested_check_out_at,
                    DateFormat(DateTimeHelper.formatTimeOnly,'en'),
                  ),
                ),
              ],
            ),
          ),
          if (item.reason.isNotEmpty)
            Text(
              item.reason,
              style: AppTextStyles.font12Regular.copyWith(
                color: AppColors.contractorGreyText,
              ),
            ),
          if (reviewNotes.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppPadding.p10),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppSizes.r8),
              ),
              child: Text(
                reviewNotes,
                style: AppTextStyles.font12Regular.copyWith(
                  color: statusColor,
                ),
              ),
            ),
          if (canReview)
            Row(
              spacing: AppSizes.s10,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onReject,
                    icon: const Icon(
                      Icons.close_rounded,
                      size: AppSizes.s16,
                      color: AppColors.primaryActionRed,
                    ),
                    label: Text(
                      'reject'.tr(),
                      style: AppTextStyles.font12Medium.copyWith(
                        color: AppColors.primaryActionRed,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p10,
                      ),
                      side: const BorderSide(
                        color: AppColors.primaryActionRed,
                        width: AppSizes.s1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.r8),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onApprove,
                    icon: const Icon(
                      Icons.check_rounded,
                      size: AppSizes.s16,
                      color: AppColors.tagApprovedText,
                    ),
                    label: Text(
                      'approve'.tr(),
                      style: AppTextStyles.font12Medium.copyWith(
                        color: AppColors.tagApprovedText,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p10,
                      ),
                      side: const BorderSide(
                        color: AppColors.tagApprovedText,
                        width: AppSizes.s1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.r8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}