part of '../check_in_for_employee_screen.dart';

/// Check-in button that is:
/// - Disabled while loading (location fetch or API call).
/// - Disabled when [dutyReasonNotifier] is empty.
class CheckInEmployeeButtonWidget extends StatelessWidget {
  const CheckInEmployeeButtonWidget({
    super.key,
    required this.isLocatingNotifier,
    required this.dutyReasonNotifier,
    required this.onCheckIn,
  });

  final ValueNotifier<bool> isLocatingNotifier;
  final ValueNotifier<String> dutyReasonNotifier;
  final void Function(bool isLoading) onCheckIn;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isLocatingNotifier,
      builder: (context, isLocating, _) {
        return ValueListenableBuilder<String>(
          valueListenable: dutyReasonNotifier,
          builder: (context, dutyReason, _) {
            return BlocSelector<HomeCubit, HomeState, bool>(
              selector: (state) =>
                  state is HomeLoaded && state.checkInState is Loading,
              builder: (context, isSubmitting) {
                final isLoading = isLocating || isSubmitting;
                final hasReason = dutyReason.isNotEmpty;
                final isEnabled = !isLoading && hasReason;

                return SizedBox(
                  width: double.infinity,
                  height: AppSizes.s52,
                  child: ElevatedButton(
                    onPressed: isEnabled ? () => onCheckIn(isLoading) : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.onlineGreen,
                      disabledBackgroundColor:
                          AppColors.onlineGreen.withValues(alpha: 0.4),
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
                                Icons.qr_code_scanner_rounded,
                                size: AppSizes.s18,
                                color: AppColors.roleSwitchSelectedBg,
                              ),
                              Text(
                                'check_in'.tr(),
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
          },
        );
      },
    );
  }
}
