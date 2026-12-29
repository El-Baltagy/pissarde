part of '../leaves_records_screen.dart';

class _LeavesRecordsActiveFiltersBar extends StatelessWidget {
  const _LeavesRecordsActiveFiltersBar({
    required this.activeFilter,
    required this.onClearAllFilters,
  });

  final LeavesRecordsReqParam activeFilter;
  final VoidCallback onClearAllFilters;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSizes.s6,
      runSpacing: AppSizes.s6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (activeFilter.status != null && activeFilter.status!.isNotEmpty)
          _ActiveFilterChip(label: '${'status'.tr()}: ${activeFilter.status!.tr()}'),
        if (activeFilter.startDate != null &&
            activeFilter.startDate!.isNotEmpty)
          //status.tr()
          _ActiveFilterChip(
            label: '${'start_date'.tr()}: ${activeFilter.startDate}',
          ),
        if (activeFilter.endDate != null && activeFilter.endDate!.isNotEmpty)
          _ActiveFilterChip(
            label: '${'end_date'.tr()}: ${activeFilter.endDate}',
          ),
        if (activeFilter.branchId != null)
          _ActiveFilterChip(
            label:
                '${'branch'.tr()}: ${activeFilter.branchName?.isNotEmpty == true ? activeFilter.branchName : '#${activeFilter.branchId}'}',
          ),
        if (activeFilter.userId != null)
          _ActiveFilterChip(
            label:
                '${'employee'.tr()}: ${activeFilter.userName?.isNotEmpty == true ? activeFilter.userName : '#${activeFilter.userId}'}',
          ),
        if (activeFilter.leaveTypeId != null)
          _ActiveFilterChip(
            label:
                '${'leave_type'.tr()}: ${activeFilter.leaveTypeName?.isNotEmpty == true ? activeFilter.leaveTypeName : '#${activeFilter.leaveTypeId}'}',
          ),
        if (activeFilter.perPage != null && activeFilter.perPage != 20)
          _ActiveFilterChip(
            label: '${'per_page'.tr()}: ${activeFilter.perPage}',
          ),
        TextButton(
          onPressed: onClearAllFilters,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: AppPadding.p8,
              vertical: 0,
            ),
            minimumSize: const Size(0, 28),
          ),
          child: Text(
            'reset_filters'.tr(),
            style: AppTextStyles.font11Bold.copyWith(
              color: AppColors.primaryActionRed,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActiveFilterChip extends StatelessWidget {
  const _ActiveFilterChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p8,
        vertical: AppPadding.p4,
      ),
      decoration: BoxDecoration(
        color: AppColors.roleSwitchBg,
        borderRadius: BorderRadius.circular(AppSizes.r8),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Text(
        label,
        style: AppTextStyles.font11Bold.copyWith(
          color: context.theme.primaryColor,
        ),
      ),
    );
  }
}
