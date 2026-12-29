part of '../leaves_records_screen.dart';

class _LeavesRecordsSearchField extends StatelessWidget {
  const _LeavesRecordsSearchField({
    required this.controller,
    required this.keyboardType,
    required this.hintText,
    required this.errorText,
    required this.onSubmitted,
    required this.onClear,
    required this.onClearError,
    required this.onDebouncedSearch,
  });

  final TextEditingController controller;
  final TextInputType keyboardType;
  final String hintText;
  final String? errorText;
  final VoidCallback onSubmitted;
  final VoidCallback onClear;
  final VoidCallback onClearError;
  final VoidCallback onDebouncedSearch;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: StatefulBuilder(
        builder: (context, rebuild) => TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: TextInputAction.search,
          onFieldSubmitted: (_) => onSubmitted(),
          style: AppTextStyles.font13Regular,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.font12Regular.copyWith(
              color: AppColors.contractorGreyText,
            ),
            filled: true,
            fillColor: AppColors.lightSurface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppPadding.p12,
              vertical: AppPadding.p10,
            ),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (controller.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(
                      Icons.close_rounded,
                      size: AppSizes.s18,
                    ),
                    onPressed: onClear,
                  ),
              ],
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.r10),
              borderSide: const BorderSide(
                color: AppColors.cardBorder,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.r10),
              borderSide: const BorderSide(
                color: AppColors.cardBorder,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.r10),
              borderSide: BorderSide(
                color: errorText != null
                    ? AppColors.primaryActionRed
                    : context.theme.primaryColor,
              ),
            ),
          ),
          onChanged: (_) {
            if (errorText != null) {
              onClearError();
            } else {
              rebuild(() {});
              EasyDebounce.debounce(
                'search name',
                const Duration(milliseconds: 800),
                () {
                  if (!context.mounted) return;
                  onDebouncedSearch();
                },
              );
            }
          },
        ),
      ),
    );
  }
}
