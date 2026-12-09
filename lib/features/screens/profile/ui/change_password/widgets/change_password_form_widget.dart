part of '../change_password_screen.dart';

/// Form card containing current, new, and confirm password fields and submit button.
class ChangePasswordFormWidget extends StatelessWidget {
  const ChangePasswordFormWidget({
    super.key,
    required this.formKey,
    required this.currentPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
    required this.currentPasswordField,
    required this.newPasswordField,
    required this.confirmPasswordField,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController currentPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?) currentPasswordField;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?) newPasswordField;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?) confirmPasswordField;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final fields = [
      PasswordInputData(
        controller: currentPasswordController,
        field: currentPasswordField,
        labelText: 'current_password'.tr(),
      ),
      PasswordInputData(
        controller: newPasswordController,
        field: newPasswordField,
        labelText: 'new_password'.tr(),
      ),
      PasswordInputData(
        controller: confirmPasswordController,
        field: confirmPasswordField,
        labelText: 'confirm_password'.tr(),
        additionalValidator: (val) =>
            val != newPasswordController.text ? 'passwords_do_not_match'.tr() : null,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.r14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSizes.s16,
          children: [
            ...fields.map((data) => TextInputWidget(data: data)),
            BlocSelector<ProfileCubit, ProfileState, BaseEmit?>(
              selector: (state) =>
                  state is ProfileLoaded ? state.changePasswordState : null,
              builder: (context, emit) {
                final isLoading = emit is Loading;
                return SizedBox(
                  height: AppSizes.s50,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : onSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.theme.primaryColor,
                      foregroundColor: AppColors.roleSwitchSelectedBg,
                      elevation: AppSizes.s0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.r12),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: AppSizes.s20,
                            width: AppSizes.s20,
                            child: CircularProgressIndicator(
                              strokeWidth: AppSizes.s2,
                              color: AppColors.roleSwitchSelectedBg,
                            ),
                          )
                        : Text(
                            'change_password'.tr(),
                            style: AppTextStyles.font16Bold.copyWith(
                              color: AppColors.roleSwitchSelectedBg,
                            ),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
