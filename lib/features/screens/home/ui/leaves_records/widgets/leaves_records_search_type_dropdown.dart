part of '../leaves_records_screen.dart';

class _LeavesRecordsSearchTypeDropdown extends StatelessWidget {
  const _LeavesRecordsSearchTypeDropdown({
    required this.selectedSearchType,
    required this.onChanged,
  });

  final LeaveRecordSearchType selectedSearchType;
  final ValueChanged<LeaveRecordSearchType?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p10,
      ),
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: BorderRadius.circular(AppSizes.r10),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<LeaveRecordSearchType>(
          value: selectedSearchType,
          isDense: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: AppSizes.s18,
          ),
          style: AppTextStyles.font12Medium.copyWith(
            color: context.theme.colorScheme.onSurface,
          ),
          items: LeaveRecordSearchType.values
              .map(
                (type) => DropdownMenuItem(
                  value: type,

                  child: TickerText(
                    child: Text(
                      type.getLeaveRecordSearchData.labelKey.tr(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
