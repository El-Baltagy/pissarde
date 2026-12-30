part of '../requests_my_requests_tab_widget.dart';

/// Collapsible filter card containing date range, leave type, and optional
/// role-gated employee selectors.
class _MyRequestsFiltersSection extends StatelessWidget {
  const _MyRequestsFiltersSection({
    required this.isExpanded,
    required this.hasActiveFilters,
    required this.startDateText,
    required this.endDateText,
    required this.onToggleExpanded,
    required this.onResetFilters,
    required this.onPickStartDate,
    required this.onClearStartDate,
    required this.onPickEndDate,
    required this.onClearEndDate,
    required this.requestsCubit,
    required this.selectedLeaveTypeNotifier,
    required this.onLeaveTypeChoicesUpdated,
    required this.employeesCubit,
    required this.selectedEmployeeNotifier,
    required this.onEmployeeChoicesUpdated,
  });

  final bool isExpanded;
  final bool hasActiveFilters;
  final String? startDateText;
  final String? endDateText;
  final VoidCallback onToggleExpanded;
  final VoidCallback onResetFilters;
  final VoidCallback onPickStartDate;
  final VoidCallback? onClearStartDate;
  final VoidCallback onPickEndDate;
  final VoidCallback? onClearEndDate;
  final RequestsCubit requestsCubit;
  final ValueNotifier<List<int>> selectedLeaveTypeNotifier;
  final ValueChanged<List<UIApiKeys<String>>> onLeaveTypeChoicesUpdated;
  final EmployeesCubit? employeesCubit;
  final ValueNotifier<List<int>> selectedEmployeeNotifier;
  final ValueChanged<List<UIApiKeys<String>>> onEmployeeChoicesUpdated;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Leave requests filters',
      child: Container(
        margin: const EdgeInsets.fromLTRB(
          AppPadding.p16,
          AppPadding.p16,
          AppPadding.p16,
          0,
        ),
        padding: const EdgeInsets.all(AppPadding.p12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s10,
          children: [
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(AppSizes.r8),
                  onTap: onToggleExpanded,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSizes.s6,
                    children: [
                      Icon(
                        Icons.filter_list_rounded,
                        size: AppSizes.s18,
                        color: context.theme.primaryColor,
                      ),
                      Text(
                        isExpanded ? 'hide_filters'.tr() : 'filters'.tr(),
                        style: AppTextStyles.font12Medium.copyWith(
                          color: context.theme.primaryColor,
                        ),
                      ),
                      if (hasActiveFilters)
                        Container(
                          width: AppSizes.s8,
                          height: AppSizes.s8,
                          decoration: BoxDecoration(
                            color: context.theme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        size: AppSizes.s18,
                        color: context.theme.primaryColor,
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (hasActiveFilters)
                  TextButton.icon(
                    onPressed: onResetFilters,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p8,
                        vertical: AppPadding.p2,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: const Icon(
                      Icons.refresh_rounded,
                      size: AppSizes.s16,
                      color: AppColors.primaryActionRed,
                    ),
                    label: Text(
                      'reset_filters'.tr(),
                      style: AppTextStyles.font12Medium.copyWith(
                        color: AppColors.primaryActionRed,
                      ),
                    ),
                  ),
              ],
            ),
            if (isExpanded) ...[
              Row(
                spacing: AppSizes.s8,
                children: [
                  Expanded(
                    child: _MyRequestsDateFilterChip(
                      label: 'start_date'.tr(),
                      value: startDateText,
                      onTap: onPickStartDate,
                      onClear: onClearStartDate,
                    ),
                  ),
                  Expanded(
                    child: _MyRequestsDateFilterChip(
                      label: 'end_date'.tr(),
                      value: endDateText,
                      onTap: onPickEndDate,
                      onClear: onClearEndDate,
                    ),
                  ),
                ],
              ),
              _MyRequestsLeaveTypeSelector(
                requestsCubit: requestsCubit,
                selectedNotifier: selectedLeaveTypeNotifier,
                onChoicesUpdated: onLeaveTypeChoicesUpdated,
              ),
               if (employeesCubit != null&&StorageHelper.isAdminOrHrOrSupervisor)
                _MyRequestsEmployeeSelector(
                  employeesCubit: employeesCubit!,
                  selectedNotifier: selectedEmployeeNotifier,
                  onChoicesUpdated: onEmployeeChoicesUpdated,
                ),
            ],
          ],
        ),
      ),
    );
  }
}
