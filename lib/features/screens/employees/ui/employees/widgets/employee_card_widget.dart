import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/employees/controller/employees_cubit.dart';
import 'package:newf/features/screens/employees/data/model/employees/3-delete_employee_req_param.dart';
import 'package:newf/features/screens/employees/data/model/employees/get_all_employees_res/get_all_employees_res.dart';

/// Displays summary information for a single employee with edit and delete actions.
class EmployeeCardWidget extends StatelessWidget {
  const EmployeeCardWidget({
    super.key,
    required this.employee,
    required this.employeesCubit,
  });

  final DataItem employee;
  final EmployeesCubit employeesCubit;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Employee card for ${employee.name}',
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border:
              Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s10,
          children: [
            // ── Header row ──────────────────────────────────────────────
            Row(
              children: [
                Container(
                  width: AppSizes.s48,
                  height: AppSizes.s48,
                  decoration: BoxDecoration(
                    color: AppColors.roleSwitchBg,
                    borderRadius: BorderRadius.circular(AppSizes.r24),
                  ),
                  child: Icon(
                    Icons.person_outline,
                    color: context.theme.primaryColor,
                    size: AppSizes.s24,
                  ),
                ),
                const SizedBox(width: AppSizes.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSizes.s2,
                    children: [
                      Text(employee.name, style: AppTextStyles.font14Bold),
                      Text(employee.employee_code,
                          style: AppTextStyles.font12Regular),
                      Text(
                        employee.role.label,
                        style: AppTextStyles.font12Medium
                            .copyWith(color: context.theme.primaryColor),
                      ),
                    ],
                  ),
                ),
                // ── Active badge ─────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p8,
                    vertical: AppPadding.p4,
                  ),
                  decoration: BoxDecoration(
                    color: employee.is_active
                        ? AppColors.statusPresentBg
                        : AppColors.statusAbsentBg,
                    borderRadius: BorderRadius.circular(AppSizes.r8),
                  ),
                  child: Text(
                    employee.is_active ? 'active'.tr() : 'inactive'.tr(),
                    style: AppTextStyles.font11Bold.copyWith(
                      color: employee.is_active
                          ? AppColors.statusPresentText
                          : AppColors.statusAbsentText,
                    ),
                  ),
                ),
              ],
            ),
            // ── Details ──────────────────────────────────────────────────
            Row(
              spacing: AppSizes.s16,
              children: [
                if (employee.phone?.isNotEmpty == true)
                  Expanded(
                    child: Row(
                      spacing: AppSizes.s4,
                      children: [
                        const Icon(
                          Icons.phone_outlined,
                          size: AppSizes.s14,
                          color: AppColors.contractorGreyText,
                        ),
                        Expanded(
                          child: TickerText(
                            child: Text(
                              employee.phone ?? '',
                              style: AppTextStyles.font12Regular,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (employee.branch?.name.isNotEmpty == true)
                  Expanded(
                    child: Row(
                      spacing: AppSizes.s4,
                      children: [
                        const Icon(
                          Icons.location_city_outlined,
                          size: AppSizes.s14,
                          color: AppColors.contractorGreyText,
                        ),
                        Expanded(
                          child: TickerText(
                            child: Text(
                              employee.branch?.name ?? '',
                              style: AppTextStyles.font12Regular,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            if (employee.hire_date?.isNotEmpty == true)
              Row(
                spacing: AppSizes.s4,
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: AppSizes.s14,
                    color: AppColors.contractorGreyText,
                  ),
                  Expanded(
                    child: TickerText(
                      child: Text(
                        '${'hiring_date'.tr()}: ${_formatHireDate(employee.hire_date!)}',
                        style: AppTextStyles.font12Regular,
                      ),
                    ),
                  ),
                ],
              ),
            // ── Action buttons ───────────────────────────────────────────
            if(employee.role.value!='admin')
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: AppSizes.s8,
              children: [
                // Edit button
                OutlinedButton.icon(
                  onPressed: () => _onEdit(context),
                  icon: Icon(
                    Icons.edit_outlined,
                    size: AppSizes.s16,
                    color: context.theme.primaryColor,
                  ),
                  label: Text(
                    'edit_employee'.tr(),
                    style: AppTextStyles.font12Regular.copyWith(
                      color: context.theme.primaryColor,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p12,
                      vertical: AppPadding.p6,
                    ),
                    side: BorderSide(
                      color: context.theme.primaryColor,
                      width: AppSizes.s1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.r8),
                    ),
                  ),
                ),
                // Delete button
                OutlinedButton.icon(
                  onPressed: () => _onDelete(context),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    size: AppSizes.s16,
                    color: AppColors.primaryActionRed,
                  ),
                  label: Text(
                    'delete_employee'.tr(),
                    style: AppTextStyles.font12Regular.copyWith(
                      color: AppColors.primaryActionRed,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p12,
                      vertical: AppPadding.p6,
                    ),
                    side: const BorderSide(
                      color: AppColors.primaryActionRed,
                      width: AppSizes.s1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.r8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onEdit(BuildContext context) async=>await context.push(
    AddEditEmloyeeRoute(
      args: AddEditEmloyeeRouteArgs(
        employeesCubit: employeesCubit,
        employeeItem: employee,
      ),
    ),
  );

  void _onDelete(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('delete_employee'.tr()),
        content: Text('are_you_sure_you_want_to_delete_this_employee'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'cancel'.tr(),
              style: AppTextStyles.font14Regular.copyWith(
                color: context.theme.colorScheme.onSurface,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              employeesCubit.deleteEmployeeFunc(
                Init(),
                parameter: DeleteEmployeeReqParam(id: employee.id),
              );
            },
            child: Text(
              'delete_employee'.tr(),
              style: AppTextStyles.font14Regular.copyWith(
                color: AppColors.primaryActionRed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatHireDate(String rawDate) {
    final parsed = DateTime.tryParse(rawDate);
    if (parsed == null) return rawDate;
    return DateFormat(DateTimeHelper.formatDateOnly,'en').format(parsed);
  }
}
