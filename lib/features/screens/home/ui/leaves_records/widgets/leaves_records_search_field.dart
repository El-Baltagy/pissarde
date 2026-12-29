part of '../leaves_records_screen.dart';

class _LeavesRecordsSearchField extends StatelessWidget {
  const _LeavesRecordsSearchField({
    required this.controller,
    required this.keyboardType,
     required this.errorText,
    required this.onSubmitted,
    required this.onClear,
    required this.onClearError,
    required this.onDebouncedSearch, required this.inputFormatters,
  });

  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? errorText;
  final List<TextInputFormatter>  inputFormatters;
  final VoidCallback onSubmitted, onClear, onClearError, onDebouncedSearch;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: StatefulBuilder(
        builder: (context, rebuild) => TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction:  .search,
          onFieldSubmitted: (_) => onSubmitted(),
          style: AppTextStyles.font13Regular,
          inputFormatters: inputFormatters,
          decoration: InputDecoration(
            hintText: 'enter_some_thing'.tr(),
            hintStyle: AppTextStyles.font12Regular.copyWith(
              color: AppColors.contractorGreyText,
            ),
            filled: true,
            fillColor: AppColors.lightSurface,
            contentPadding:.fromSTEB(AppPadding.p10, 0, 0, 0),
            suffixIcon:  controller.text.isNotEmpty?  IconButton(
              icon: const Icon(
                Icons.close_rounded,
                size: AppSizes.s18,
              ),
              onPressed: onClear,
            ):null ,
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
