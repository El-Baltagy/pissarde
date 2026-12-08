import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';

class LeaveAttachmentWidget extends StatelessWidget {
  const LeaveAttachmentWidget({
    super.key,
    required this.fileName,
    required this.onPickFile,
    required this.onRemoveFile,
  });

  final String? fileName;
  final VoidCallback onPickFile;
  final VoidCallback onRemoveFile;

  @override
  Widget build(BuildContext context) {
    final hasFile = fileName != null && fileName!.isNotEmpty;
    final primaryColor = context.theme.primaryColor;
    final errorColor = context.theme.colorScheme.error;
final bool isRequired=true;
    return Semantics(
      label: 'Leave attachment upload',
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s10,
          children: [
            Row(
              spacing: AppSizes.s8,
              children: [
                Icon(
                  Icons.attach_file_rounded,
                  size: AppSizes.s18,
                  color: primaryColor,
                ),
                Text(
                  'attachment'.tr(),
                  style: AppTextStyles.font14Bold,
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p8,
                    vertical: AppPadding.p2,
                  ),
                  decoration: BoxDecoration(
                    color: isRequired
                        ? errorColor.withValues(alpha: 0.1)
                        : AppColors.metricContainerBg,
                    borderRadius: BorderRadius.circular(AppSizes.r8),
                  ),
                  child: Text(
                    isRequired ? 'required'.tr() : 'optional'.tr(),
                    style: AppTextStyles.font12Regular.copyWith(
                      color: isRequired
                          ? errorColor
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ),
              ],
            ),
            FormField<String>(
              key: ValueKey('$fileName-$isRequired'),
              initialValue: fileName,
              validator: (_) {
                if (isRequired && !hasFile) {
                  return 'attachment_required'.tr();
                }
                return null;
              },
              builder: (field) {
                final borderColor = field.hasError
                    ? errorColor
                    : (hasFile ? primaryColor : AppColors.cardBorder);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSizes.s6,
                  children: [
                    InkWell(
                      onTap: onPickFile,
                      borderRadius: BorderRadius.circular(AppSizes.r10),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppPadding.p14,
                          vertical: AppPadding.p12,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.metricContainerBg,
                          borderRadius: BorderRadius.circular(AppSizes.r10),
                          border: Border.all(
                            color: borderColor,
                            width: (hasFile || field.hasError)
                                ? AppSizes.s1_5
                                : AppSizes.s1,
                          ),
                        ),
                        child: Row(
                          spacing: AppSizes.s10,
                          children: [
                            Icon(
                              hasFile
                                  ? Icons.insert_drive_file_outlined
                                  : Icons.upload_file_outlined,
                              size: AppSizes.s20,
                              color: field.hasError ? errorColor : primaryColor,
                            ),
                            Expanded(
                              child: Text(
                                hasFile ? fileName! : 'pick_file'.tr(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.font14Regular.copyWith(
                                  color: hasFile
                                      ? null
                                      : AppColors.lightTextSecondary,
                                ),
                              ),
                            ),
                            if (hasFile)
                              InkWell(
                                onTap: onRemoveFile,
                                borderRadius:
                                    BorderRadius.circular(AppSizes.r20),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppPadding.p4),
                                  child: Icon(
                                    Icons.close_rounded,
                                    size: AppSizes.s18,
                                    color: errorColor,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    if (field.hasError && field.errorText != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppPadding.p12,
                        ),
                        child: Text(
                          field.errorText!,
                          style: AppTextStyles.font12Regular.copyWith(
                            color: errorColor,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
