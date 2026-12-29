part of '../leaves_records_screen.dart';

class _LeavesRecordsFilterButton extends StatelessWidget {
  const _LeavesRecordsFilterButton({
    required this.filterCount,
    required this.onTap,
  });

  final int filterCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.r10),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: filterCount > 0
                  ? context.theme.primaryColor
                  : AppColors.roleSwitchBg,
              borderRadius: BorderRadius.circular(AppSizes.r10),
              border: Border.all(
                color: filterCount > 0
                    ? context.theme.primaryColor
                    : AppColors.cardBorder,
              ),
            ),
            child: Icon(
              Icons.tune_rounded,
              color: filterCount > 0
                  ? AppColors.roleSwitchSelectedBg
                  : context.theme.primaryColor,
              size: AppSizes.s20,
            ),
          ),
          if (filterCount > 0)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.primaryActionRed,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$filterCount',
                  style: AppTextStyles.font10SemiBold.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
