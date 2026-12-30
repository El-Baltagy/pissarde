part of '../qr_branch_validation_screen.dart';

/// Primary button that triggers QR camera scanning and verification.
class QrVerifyButtonWidget extends StatelessWidget {
  const QrVerifyButtonWidget({
    super.key,
    required this.onVerify,
  });

  final void Function(bool isLoading) onVerify;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeCubit, HomeState, bool>(
      selector: (state) =>
          state is HomeLoaded && state.verifyBranchQrState is Loading,
      builder: (context, isLoading) {
        return SizedBox(
          width: double.infinity,
          height: AppSizes.s52,
          child: ElevatedButton(
            onPressed: isLoading ? null : () => onVerify(isLoading),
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
                        Icons.qr_code_scanner_rounded,
                        size: AppSizes.s18,
                        color: AppColors.roleSwitchSelectedBg,
                      ),
                      Text(
                        'verify'.tr(),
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
