part of 'change_password_screen.dart';

abstract class ChangePasswordPageBaseState extends State<ChangePasswordPage> {
  late final ProfileCubit profileCubit;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?) currentPasswordField = (
    GlobalKey<FormFieldState<dynamic>>(),
    FocusNode(),
  );
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?) newPasswordField = (
    GlobalKey<FormFieldState<dynamic>>(),
    FocusNode(),
  );
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?) confirmPasswordField = (
    GlobalKey<FormFieldState<dynamic>>(),
    FocusNode(),
  );

  @override
  void initState() {
    profileCubit = ProfileCubit.get(context: context);
    super.initState();
  }

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    currentPasswordField.$2?.dispose();
    newPasswordField.$2?.dispose();
    confirmPasswordField.$2?.dispose();
    super.dispose();
  }

  /// Validates the form and dispatches the changePassword API request.
  void onSubmit() {
    if (formKey.currentState?.validate() != true) return;
    profileCubit.changePasswordFunc(
      Reload(),
      parameter: ChangePasswordParm(
        currentPassword: currentPasswordController.text.trim(),
        newPassword: newPasswordController.text.trim(),
      ),
    );
  }

  /// Handles side effects for change password success and failure states.
  void _listener(BuildContext context, ProfileState state) {
    if (state is! ProfileLoaded) return;
    final emit = state.changePasswordState;
    if (emit is Success<DeleteShiftRes>) {
      final msg = emit.data?.message.isNotEmpty==true
          ? emit.data!.message
          : 'password_changed_successfully'.tr();
      context.showToast(msg);
      context.router.maybePop();
    } else if (emit is ErrorState) {
      context.showToast(emit.failure.message, isSuccess: false);
    }
  }
}
