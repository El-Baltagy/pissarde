import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_types_res/get_leaves_types_res.dart';

class LeaveTypeDropdownWidget extends StatelessWidget {
  const LeaveTypeDropdownWidget({
    super.key,
    required this.leaveTypes,
    required this.selectedLeaveTypeId,
    required this.onChanged,
    required this.isHourly,
    required this.onHourlyChanged,
  });

  final List<LeaveTypeItem> leaveTypes;
  final int? selectedLeaveTypeId;
  final ValueChanged<int?> onChanged;
  final bool isHourly;
  final ValueChanged<bool> onHourlyChanged;

  @override
  Widget build(BuildContext context) {
    final showUnitToggle = selectedLeaveTypeId == 1;
    String? txt= leaveTypes.where((element) => element.id == selectedLeaveTypeId).firstOrNull?.description  ;

    return Semantics(
      label: 'Leave type selection',
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s8,
          children: [
            Row(
              spacing: AppSizes.s8,
              children: [
                Icon(
                  Icons.category_outlined,
                  size: AppSizes.s18,
                  color: context.theme.primaryColor,
                ),
                Text(
                  'leave_type'.tr(),
                  style: AppTextStyles.font14Bold,
                ),
              ],
            ),

            DropdownButtonFormField<int>(
              initialValue: selectedLeaveTypeId,
              isExpanded: true,
              dropdownColor: AppColors.cardBackground,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.metricContainerBg,
                hintText: 'leave_type'.tr(),
                hintStyle: AppTextStyles.font14Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
                prefixIcon: Icon(
                  Icons.event_note_outlined,
                  size: AppSizes.s20,
                  color: context.theme.primaryColor,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p14,
                  vertical: AppPadding.p12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                  borderSide: BorderSide(
                    color: context.theme.primaryColor,
                    width: AppSizes.s1_5,
                  ),
                ),
              ),
              items: leaveTypes
                  .map(
                    (t) => DropdownMenuItem(
                      value: t.id,
                      child: TickerText(
                        child: Text(t.name, style: AppTextStyles.font14Regular),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
              validator: (val) => val == null ? 'leave_type_required'.tr() : null,
            ),
            ///
          if(txt!=null)
           Text(txt),
            if (showUnitToggle) ...[
              const SizedBox(height: AppSizes.s4),
              Container(
                padding: const EdgeInsets.all(AppPadding.p4),
                decoration: BoxDecoration(
                  color: AppColors.metricContainerBg,
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                  border: Border.all(
                    color: AppColors.cardBorder,
                    width: AppSizes.s1,
                  ),
                ),
                child: Row(
                  spacing: AppSizes.s6,
                  children: [
                    _buildToggleTab(
                      context: context,
                      label: 'unit_days'.tr(),
                      icon: Icons.calendar_today_outlined,
                      selected: !isHourly,
                      onTap: () => onHourlyChanged(false),
                    ),
                    _buildToggleTab(
                      context: context,
                      label: 'unit_hours'.tr(),
                      icon: Icons.schedule_outlined,
                      selected: isHourly,
                      onTap: () => onHourlyChanged(true),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTab({
    required BuildContext context,
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final primary = context.theme.primaryColor;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.r8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(
            vertical: AppPadding.p10,
            horizontal: AppPadding.p8,
          ),
          decoration: BoxDecoration(
            color: selected ? primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppSizes.r8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSizes.s6,
            children: [
              Icon(
                icon,
                size: AppSizes.s16,
                color: selected ? Colors.white : AppColors.lightTextSecondary,
              ),
              Expanded(
                child: TickerText(
                  child: Text(
                    label,
                    style: AppTextStyles.font13Medium.copyWith(
                      color: selected ? Colors.white : AppColors.lightTextPrimary,
                      fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
