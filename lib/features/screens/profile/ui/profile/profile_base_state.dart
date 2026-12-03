part of 'profile_screen.dart';

abstract class ProfilePageBaseState extends State<ProfilePage> {
  late final ProfileCubit profileCubit;
  @override
  void initState() {
    profileCubit = ProfileCubit.get(context: context);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  /// Handles side effects for delete account success and failure states.
  void _profileListener(BuildContext context, ProfileState state) {
    if (state is ProfileLoaded) {
      if (state.deleteAccountState is Success<bool>) {
        context.showToast('account_deleted_successfully'.tr());
        context.router.replaceAll([const LoginRoute()]);
      } else if (state.deleteAccountState is ErrorState) {
        final err = state.deleteAccountState as ErrorState;
        context.showToast(err.failure.message, isSuccess: false);
      }
    }
  }
}
