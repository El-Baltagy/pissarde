part of '../attendance_corrections_screen.dart';
class TimeChip extends StatelessWidget {
  const TimeChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        spacing: AppSizes.s6,
        children: [
          Icon(icon, size: AppSizes.s16, color: AppColors.contractorGreyText),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.font11Regular.copyWith(
                    color: AppColors.contractorGreyText,
                  ),
                ),
                Text(
                  value,
                  style: AppTextStyles.font12Medium.copyWith(
                    color: context.theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}