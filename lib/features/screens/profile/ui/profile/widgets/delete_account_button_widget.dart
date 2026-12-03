part of '../profile_screen.dart';

/// Button widget that triggers account deletion confirmation and displays loading state.
class DeleteAccountButtonWidget extends StatelessWidget {
  const DeleteAccountButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ProfileCubit, ProfileState, BaseEmit?>(
      selector: (state) =>
          state is ProfileLoaded ? state.deleteAccountState : null,
      builder: (context, emit) {
        if (emit is Loading) {
          return const Center(child: CircularProgressIndicator());
        }
        return _buildDeleteAccountButton(context);
      },
    );
  }

  /// Builds the styled destructive button for deleting the user account.
  Widget _buildDeleteAccountButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => _showDeleteConfirmationDialog(context),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryActionRed,
        backgroundColor: AppColors.statusAbsentBg,
        side: const BorderSide(color: AppColors.primaryActionRed),
        padding: const EdgeInsets.symmetric(vertical: AppPadding.p12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.r12),
        ),
      ),
      icon: const Icon(Icons.delete_forever_outlined, size: AppSizes.s18),
      label: Text(
        'delete_account'.tr(),
        style: AppTextStyles.font14Bold.copyWith(
          color: AppColors.primaryActionRed,
        ),
      ),
    );
  }

  /// Opens the password confirmation dialog before calling deleteAccount.
  void _showDeleteConfirmationDialog(BuildContext context) {
    final profileCubit = ProfileCubit.get(context: context);
    showDialog<void>(
      context: context,
      builder: (_) => DeleteAccountDialogWidget(profileCubit: profileCubit),
    );
  }
}
