import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/requests/data/model/leave_balances_req_param.dart';

/// Filter card allowing users to select a year and from/to month range for leave balances.
class LeaveBalanceFilterWidget extends StatelessWidget {
  const LeaveBalanceFilterWidget({
    super.key,
    required this.selectedYear,
    required this.fromMonth,
    required this.toMonth,
    required this.onYearChanged,
    required this.onFromMonthChanged,
    required this.onToMonthChanged,
  });

  final int selectedYear;
  final int fromMonth;
  final int toMonth;
  final ValueChanged<int> onYearChanged;
  final ValueChanged<int> onFromMonthChanged;
  final ValueChanged<int> onToMonthChanged;

  @override
  Widget build(BuildContext context) {
    final currentYear = DateTime.now().year;
    final years = <int>{
      for (int y = currentYear - 2; y <= currentYear + 2; y++) y,
      selectedYear,
    }.toList()
      ..sort();

    final months = List<int>.generate(12, (i) => i + 1);
    final activeParam = LeaveBalancesReqParam.fromMonthRange(
      year: selectedYear,
      fromMonth: fromMonth,
      toMonth: toMonth,
    );

    return Semantics(
      label: 'Leave balance filter',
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
          spacing: AppSizes.s8,
          children: [
            /// RTL-first row: Year (right in AR) → From month → To month (left in AR)
            Row(
              spacing: AppSizes.s8,
              children: [
                Expanded(
                  flex: 2,
                  child: _FilterDropdown<int>(
                    label: 'year'.tr(),
                    value: selectedYear,
                    items: years
                        .map(
                          (y) => DropdownMenuItem<int>(
                            value: y,
                            child: Text(
                              '$y',
                              style: AppTextStyles.font12Medium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) onYearChanged(val);
                    },
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: _FilterDropdown<int>(
                    label: 'from_month'.tr(),
                    value: fromMonth,
                    items: months
                        .map(
                          (m) => DropdownMenuItem<int>(
                            value: m,
                            child: Text(
                              _monthName(context, selectedYear, m),
                              style: AppTextStyles.font12Medium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) onFromMonthChanged(val);
                    },
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: _FilterDropdown<int>(
                    label: 'to_month'.tr(),
                    value: toMonth,
                    items: months
                        .map(
                          (m) => DropdownMenuItem<int>(
                            value: m,
                            child: Text(
                              _monthName(context, selectedYear, m),
                              style: AppTextStyles.font12Medium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) onToMonthChanged(val);
                    },
                  ),
                ),
              ],
            ),
            Row(
              spacing: AppSizes.s6,
              children: [
                Icon(
                  Icons.date_range_outlined,
                  size: AppSizes.s14,
                  color: context.theme.primaryColor,
                ),
                Text(
                  '${activeParam.fromDate}  →  ${activeParam.toDate}',
                  style: AppTextStyles.font11Regular.copyWith(
                    color: AppColors.contractorGreyText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Formats the localized month name for [month] in [year].
  String _monthName(BuildContext context, int year, int month) {
    return DateFormat.MMMM(context.locale.languageCode)
        .format(DateTime(year, month));
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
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
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p8),
          decoration: BoxDecoration(
            color: AppColors.metricContainerBg,
            borderRadius: BorderRadius.circular(AppSizes.r10),
            border: Border.all(color: AppColors.metricBorder),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              isDense: true,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: AppSizes.s18,
                color: context.theme.primaryColor,
              ),
              items: items,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
