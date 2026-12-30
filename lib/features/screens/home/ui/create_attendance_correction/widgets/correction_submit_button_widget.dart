part of '../create_attendance_correction_screen.dart';

/// Submit button with loading state for creating an attendance correction.
class CorrectionSubmitButtonWidget extends StatelessWidget {
  const CorrectionSubmitButtonWidget({
    super.key,
    required this.onSubmit,
  });

  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeCubit, HomeState, bool>(
      selector: (state) =>
          state is HomeLoaded &&
          state.createAttendanceCorrectionState is Loading,
      builder: (context, isLoading) {
        return SizedBox(
          width: double.infinity,
          height: AppSizes.s52,
          child: ElevatedButton(
            onPressed: isLoading ? null : onSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.theme.primaryColor,
              disabledBackgroundColor:
                  context.theme.primaryColor.withValues(alpha: 0.6),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.r10),
              ),
            ),
            child: isLoading
                ? const SizedBox(
                    width: AppSizes.s24,
                    height: AppSizes.s24,
                    child: CircularProgressIndicator(
                      strokeWidth: AppSizes.s2,
                      color: AppColors.roleSwitchSelectedBg,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: AppSizes.s8,
                    children: [
                      const Icon(
                        Icons.send_rounded,
                        size: AppSizes.s18,
                        color: AppColors.roleSwitchSelectedBg,
                      ),
                      Text(
                        'send'.tr(),
                        style: AppTextStyles.font16SemiBold.copyWith(
                          color: AppColors.roleSwitchSelectedBg,
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
