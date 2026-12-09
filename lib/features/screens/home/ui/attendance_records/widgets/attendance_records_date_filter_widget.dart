import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';

class AttendanceRecordsDateFilterWidget extends StatelessWidget {
  const AttendanceRecordsDateFilterWidget({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.onPickDateRange,
  });

  final DateTime startDate;
  final DateTime endDate;
  final VoidCallback onPickDateRange;

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('yyyy-MM-dd', 'en');
    final items = [
      (label: 'start_date'.tr(), value: fmt.format(startDate)),
      (label: 'end_date'.tr(), value: fmt.format(endDate)),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppPadding.p16,
        AppPadding.p12,
        AppPadding.p16,
        AppPadding.p4,
      ),
      child: InkWell(
        onTap: onPickDateRange,
        borderRadius: BorderRadius.circular(AppSizes.r12),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p12,
            vertical: AppPadding.p10,
          ),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppSizes.r12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            spacing: AppSizes.s10,
            children: [
              Container(
                padding: const EdgeInsets.all(AppPadding.p8),
                decoration: BoxDecoration(
                  color: AppColors.roleSwitchBg,
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                ),
                child: Icon(
                  Icons.date_range_rounded,
                  color: Theme.of(context).primaryColor,
                  size: AppSizes.s20,
                ),
              ),
              ...items.map(
                (item) => Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSizes.s2,
                    children: [
                      Text(
                        item.label,
                        style: AppTextStyles.font11Regular.copyWith(
                          color: AppColors.contractorGreyText,
                        ),
                      ),
                      Text(
                        item.value,
                        style: AppTextStyles.font12Medium.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Icon(
                Icons.tune_rounded,
                size: AppSizes.s18,
                color: AppColors.contractorGreyText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
