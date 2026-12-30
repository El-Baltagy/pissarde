part of '../attendance_corrections_screen.dart';
class CorrectionFilterBar extends StatelessWidget {
  const CorrectionFilterBar({
    required this.selectedType,
    required this.onTypeChanged,
  });

  final String selectedType;
  final ValueChanged<String> onTypeChanged;

  static const List<({String key, String labelKey})> _filters = [
    (key: 'pending', labelKey: 'pending'),
    (key: 'completed', labelKey: 'completed'),
    (key: 'rejected', labelKey: 'rejected'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppPadding.p16,
        AppPadding.p12,
        AppPadding.p16,
        AppPadding.p4,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p4),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r10),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: _filters.map((filter) {
            final isSelected = selectedType == filter.key;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTypeChanged(filter.key),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: AppPadding.p10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.headerBackground
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppSizes.r8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    filter.labelKey.tr(),
                    style: AppTextStyles.font12Medium.copyWith(
                      color: isSelected
                          ? AppColors.roleSwitchSelectedBg
                          : AppColors.lightTextSecondary,
                      fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}