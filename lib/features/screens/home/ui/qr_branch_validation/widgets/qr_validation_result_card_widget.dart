part of '../qr_branch_validation_screen.dart';

/// Displays the QR validation result card (valid / invalid + reason).
class QrValidationResultCardWidget extends StatelessWidget {
  const QrValidationResultCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeCubit, HomeState, BaseEmit?>(
      selector: (state) =>
          state is HomeLoaded ? state.verifyBranchQrState : null,
      builder: (context, emit) {
        if (emit is! Success<VerifyBranchQrCodeRes>) {
          return const SizedBox.shrink();
        }
        final res = emit.data;
        if (res == null) return const SizedBox.shrink();

        final color = res.valid
            ? AppColors.contractorGreen
            : AppColors.primaryActionRed;

        return Container(
          padding: const EdgeInsets.all(AppPadding.p16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppSizes.r14),
            border: Border.all(color: color, width: AppSizes.s1),
          ),
          child: Row(
            spacing: AppSizes.s12,
            children: [
              Icon(
                res.valid ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: color,
                size: AppSizes.s28,
              ),
              Expanded(
                child: Text(
                  res.valid?'valid'.tr() : (res.reason??'invalid'.tr()),
                  style: AppTextStyles.font14SemiBold.copyWith(color: color),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
