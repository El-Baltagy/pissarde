part of 'main_navigation_screen.dart';

abstract class MainNavigationPageBaseState extends State<MainNavigationPage> {
  late final MainNavigationCubit mainNavigationCubit;
  late final LoginCubit loginCubit;
  late final NotificationsCubit notificationsCubit;
  late final ProfileCubit profileCubit;

  @override
  void initState() {
    mainNavigationCubit = MainNavigationCubit.get(context: context);
    loginCubit = LoginCubit.get(context: context);
    notificationsCubit = NotificationsCubit.get(context: context);
    profileCubit = ProfileCubit.get(context: context);




    if (widget.args.initialIndex != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        mainNavigationCubit.changeTab(widget.args.initialIndex!);
      });
    }
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await Future.wait([
        loginCubit.getProfileFunc(Init()),
        profileCubit.getAppVersionFunc( ),
      ]);
    },);
  }

  @override
  void didUpdateWidget(covariant MainNavigationPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.args.initialIndex != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          mainNavigationCubit.changeTab(widget.args.initialIndex!);
        }
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
