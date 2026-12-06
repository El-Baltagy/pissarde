import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';

class LeaveDatePickerWidget extends StatelessWidget {
  const LeaveDatePickerWidget({
    super.key,
    required this.controllerStartDate,
    required this.controllerEndDate,
    required this.controllerHours,
    required this.isHourly,
    required this.onPickStartDate,
    required this.onPickEndDate,
  });

  final TextEditingController controllerStartDate;
  final TextEditingController controllerEndDate;
  final TextEditingController controllerHours;
  final bool isHourly;
  final VoidCallback onPickStartDate;
  final VoidCallback onPickEndDate;

  int? get _calculateDurationDays {
    final start = DateTime.tryParse(controllerStartDate.text);
    final end = DateTime.tryParse(controllerEndDate.text);
    if (start != null && end != null && !end.isBefore(start)) {
      return end.difference(start).inDays + 1;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final duration = _calculateDurationDays;

    return Semantics(
      label: 'Leave date range selection',
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s14,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: AppSizes.s8,
                  children: [
                    Icon(
                      Icons.date_range_outlined,
                      size: AppSizes.s18,
                      color: context.theme.primaryColor,
                    ),
                    Text(
                      'shift_hours_label'.tr(),
                      style: AppTextStyles.font14Bold,
                    ),
                  ],
                ),
                if (!isHourly && duration != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p8,
                      vertical: AppPadding.p4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.statusLeaveBg,
                      borderRadius: BorderRadius.circular(AppSizes.r8),
                    ),
                    child: Text(
                      'leave_duration_days'.tr(args: [duration.toString()]),
                      style: AppTextStyles.font11Bold.copyWith(
                        color: AppColors.statusLeaveText,
                      ),
                    ),
                  ),
              ],
            ),
            // Start Date Field
            _buildDateField(
              context: context,
              fieldKey: const ValueKey('start_date_field'),
              label: 'start_date'.tr(),
              controller: controllerStartDate,
              onTap: onPickStartDate,
              validator: (val) =>
                  (val == null || val.isEmpty) ? 'start_date_required'.tr() : null,
            ),
            // End Date Field or Hours Input
            if (isHourly)
              _buildHoursField(context)
            else
              _buildDateField(
                context: context,
                fieldKey: const ValueKey('end_date_field'),
                label: 'end_date'.tr(),
                controller: controllerEndDate,
                onTap: onPickEndDate,
                validator: (val) =>
                    (val == null || val.isEmpty) ? 'end_date_required'.tr() : null,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField({
    required BuildContext context,
    required Key fieldKey,
    required String label,
    required TextEditingController controller,
    required VoidCallback onTap,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSizes.s6,
      children: [
        Text(
          label,
          style: AppTextStyles.font12Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        TextFormField(
          key: fieldKey,
          controller: controller,
          readOnly: true,
          onTap: onTap,
          style: AppTextStyles.font14Regular,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.metricContainerBg,
            hintText: 'YYYY-MM-DD',
            hintStyle: AppTextStyles.font14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
            prefixIcon: Icon(
              Icons.calendar_month_outlined,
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
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildHoursField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSizes.s6,
      children: [
        Text(
          'leave_hours'.tr(),
          style: AppTextStyles.font12Regular.copyWith(
            color: AppColors.lightTextSecondary,
          ),
        ),
        TextFormField(
          key: const ValueKey('hours_field'),
          controller: controllerHours,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(1),
            _HoursRangeInputFormatter(min: 1, max: 7),
          ],
          style: AppTextStyles.font14Regular,
          validator: (val) {
            final parsed = int.tryParse((val ?? '').trim());
            if (parsed == null || parsed < 1 || parsed > 7) {
              return 'leave_hours_required'.tr();
            }
            return null;
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.metricContainerBg,
            hintText: '1 - 7',
            hintStyle: AppTextStyles.font14Regular.copyWith(
              color: AppColors.lightTextSecondary,
            ),
            prefixIcon: Icon(
              Icons.schedule_outlined,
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
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s6,
          children: [
            Icon(
              Icons.info_outline_rounded,
              size: AppSizes.s14,
              color: context.theme.primaryColor,
            ),
            Expanded(
              child: Text(
                'enter_number_between_1_and_7_hours'.tr(),
                style: AppTextStyles.font11Regular.copyWith(
                  color: AppColors.lightTextSecondary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HoursRangeInputFormatter extends TextInputFormatter {
  const _HoursRangeInputFormatter({required this.min, required this.max});

  final int min;
  final int max;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;
    final parsed = int.tryParse(newValue.text);
    if (parsed == null || parsed < min || parsed > max) {
      return oldValue;
    }
    return newValue;
  }
}
