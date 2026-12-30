part of '../requests_my_requests_tab_widget.dart';

/// Tappable date filter chip used inside [_MyRequestsFiltersSection].
class _MyRequestsDateFilterChip extends StatelessWidget {
  const _MyRequestsDateFilterChip({
    required this.label,
    required this.value,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final String? value;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final hasValue = value != null && value!.isNotEmpty;
    return Semantics(
      label: label,
      button: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.s4,
        children: [
          Text(
            label,
            style: AppTextStyles.font11Regular.copyWith(
              color: AppColors.contractorGreyText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppSizes.r10),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p10,
                vertical: AppPadding.p10,
              ),
              decoration: BoxDecoration(
                color: AppColors.metricContainerBg,
                borderRadius: BorderRadius.circular(AppSizes.r10),
                border: Border.all(
                  color: hasValue
                      ? context.theme.primaryColor
                      : AppColors.metricBorder,
                ),
              ),
              child: Row(
                spacing: AppSizes.s6,
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: AppSizes.s14,
                    color: hasValue
                        ? context.theme.primaryColor
                        : AppColors.contractorGreyText,
                  ),
                  Expanded(
                    child: Text(
                      hasValue ? value! : label,
                      style: AppTextStyles.font12Medium.copyWith(
                        color: hasValue ? null : AppColors.contractorGreyText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (onClear != null)
                    GestureDetector(
                      onTap: onClear,
                      child: const Icon(
                        Icons.close_rounded,
                        size: AppSizes.s16,
                        color: AppColors.contractorGreyText,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
