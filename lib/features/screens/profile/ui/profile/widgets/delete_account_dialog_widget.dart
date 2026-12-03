part of '../profile_screen.dart';

/// Confirmation dialog prompting for the user's password before deleting the account.
class DeleteAccountDialogWidget extends StatefulWidget {
  const DeleteAccountDialogWidget({super.key, required this.profileCubit});

  final ProfileCubit profileCubit;

  @override
  State<DeleteAccountDialogWidget> createState() =>
      _DeleteAccountDialogWidgetState();
}

class _DeleteAccountDialogWidgetState extends State<DeleteAccountDialogWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?) _passwordField = (
    GlobalKey<FormFieldState<dynamic>>(),
    FocusNode(),
  );

  @override
  void dispose() {
    _passwordController.dispose();
    _passwordField.$2?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'delete_account'.tr(),
      child: AlertDialog(
        backgroundColor: AppColors.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.r16),
        ),
        title: Row(
          spacing: AppSizes.s8,
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              color: AppColors.primaryActionRed,
              size: AppSizes.s24,
            ),
            Expanded(
              child: Text(
                'delete_account'.tr(),
                style: AppTextStyles.font16Bold.copyWith(
                  color: AppColors.primaryActionRed,
                ),
              ),
            ),
          ],
        ),
        content: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSizes.s10,
            children: [
              Text(
                'are_you_sure_you_want_to_delete_your_account'.tr(),
                style: AppTextStyles.font14Medium,
              ),
              Text(
                'this_action_is_permanent_and_cannot_be_undone'.tr(),
                style: AppTextStyles.font12Regular.copyWith(
                  color: AppColors.contractorGreyText,
                ),
              ),
              TextInputWidget(
                data: PasswordInputData(
                  controller: _passwordController,
                  field: _passwordField,
                  labelText: 'enter_your_password_to_confirm'.tr(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'cancel'.tr(),
              style: AppTextStyles.font14Regular.copyWith(
                color: AppColors.contractorGreyText,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: _onConfirmDelete,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryActionRed,
              foregroundColor: AppColors.roleSwitchSelectedBg,
              elevation: AppSizes.s0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.r8),
              ),
            ),
            child: Text(
              'delete_account'.tr(),
              style: AppTextStyles.font14Bold.copyWith(
                color: AppColors.roleSwitchSelectedBg,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Validates the password input and dispatches the deleteAccount API call.
  void _onConfirmDelete() {
    if (_formKey.currentState?.validate() != true) return;
    final password = _passwordController.text.trim();
    Navigator.of(context).pop();
    widget.profileCubit.deleteAccountFunc(
      Reload(),
      parameter: DeleteAccountParameter(password),
    );
  }
}
