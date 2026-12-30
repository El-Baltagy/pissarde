import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/requests/data/model/leave_balances_req_param.dart';

/// Step-by-step filter (Year -> From Month -> To Month) bounded between 12/2026 and current month/year.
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

  static const int minYear = 2026;
  static const int minMonthIn2026 = 12;

  final int? selectedYear;
  final int? fromMonth;
  final int? toMonth;
  final ValueChanged<int> onYearChanged;
  final ValueChanged<int> onFromMonthChanged;
  final ValueChanged<int> onToMonthChanged;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final maxYear = now.year < minYear ? minYear : now.year;
    final years = <int>[for (int y = minYear; y <= maxYear; y++) y];

    final int? effectiveYear =
        selectedYear != null && years.contains(selectedYear)
            ? selectedYear
            : null;

    final List<int> availableFromMonths = effectiveYear == null
        ? const []
        : _monthsForYear(effectiveYear, now);

    final int? effectiveFromMonth =
        fromMonth != null && availableFromMonths.contains(fromMonth)
            ? fromMonth
            : null;

    final List<int> availableToMonths =
        (effectiveYear == null || effectiveFromMonth == null)
            ? const []
            : availableFromMonths
                .where((m) => m >= effectiveFromMonth)
                .toList();

    final int? effectiveToMonth =
        toMonth != null && availableToMonths.contains(toMonth) ? toMonth : null;

    final activeParam = (effectiveYear != null &&
            effectiveFromMonth != null &&
            effectiveToMonth != null)
        ? LeaveBalancesReqParam.fromMonthRange(
            year: effectiveYear,
            fromMonth: effectiveFromMonth,
            toMonth: effectiveToMonth,
          )
        : null;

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
                    hint: 'year'.tr(),
                    value: effectiveYear,
                    enabled: true,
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
                    hint: 'from_month'.tr(),
                    value: effectiveFromMonth,
                    enabled: effectiveYear != null,
                    onDisabledTap: () => context.showToast(
                      'please_select_year_first'.tr(),
                      isSuccess: false,
                    ),
                    items: availableFromMonths
                        .map(
                          (m) => DropdownMenuItem<int>(
                            value: m,
                            child: Text(
                              _monthName(context, effectiveYear!, m),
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
                    hint: 'to_month'.tr(),
                    value: effectiveToMonth,
                    enabled: effectiveFromMonth != null,
                    onDisabledTap: () => context.showToast(
                      effectiveYear == null
                          ? 'please_select_year_first'.tr()
                          : 'please_select_from_month_first'.tr(),
                      isSuccess: false,
                    ),
                    items: availableToMonths
                        .map(
                          (m) => DropdownMenuItem<int>(
                            value: m,
                            child: Text(
                              _monthName(context, effectiveYear!, m),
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
            if (activeParam != null)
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

  /// Returns valid months in [year] starting at 12/2026 and not exceeding current month/year.
  List<int> _monthsForYear(int year, DateTime now) {
    final int minMonth = year == minYear ? minMonthIn2026 : 1;
    final int maxMonth;
    if (now.year < minYear) {
      maxMonth = minMonthIn2026;
    } else if (year == now.year) {
      maxMonth = now.month < minMonth ? minMonth : now.month;
    } else {
      maxMonth = 12;
    }
    return <int>[for (int m = minMonth; m <= maxMonth; m++) m];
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
    required this.hint,
    required this.value,
    required this.enabled,
    required this.items,
    required this.onChanged,
    this.onDisabledTap,
  });

  final String label;
  final String hint;
  final T? value;
  final bool enabled;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final VoidCallback? onDisabledTap;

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
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? null : onDisabledTap,
          child: AbsorbPointer(
            absorbing: !enabled,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppPadding.p8),
              decoration: BoxDecoration(
                color: enabled
                    ? AppColors.metricContainerBg
                    : AppColors.lightSurface,
                borderRadius: BorderRadius.circular(AppSizes.r10),
                border: Border.all(
                  color: enabled ? AppColors.metricBorder : AppColors.cardBorder,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<T>(
                  value: value,
                  isExpanded: true,
                  isDense: true,
                  hint: Text(
                    hint,
                    style: AppTextStyles.font11Regular.copyWith(
                      color: AppColors.contractorGreyText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: AppSizes.s18,
                    color: enabled
                        ? context.theme.primaryColor
                        : AppColors.contractorGreyText,
                  ),
                  items: items,
                  onChanged: enabled ? onChanged : null,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
