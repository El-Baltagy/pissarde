part of 'home_screen.dart';

abstract class HomePageBaseState extends State<HomePage> {
  late final HomeCubit homeCubit;
  late final NotificationsCubit notificationsCubit;
  final ValueNotifier<bool> isGridOptionsNotifier = ValueNotifier<bool>(true);

  @override
  void initState() {
    homeCubit = HomeCubit.get(context: context);
    notificationsCubit = NotificationsCubit.get(context: context);
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await homeCubit.init();
      await notificationsCubit.setFcmTokenIntoDBFunc(SendFcmParameter(
        fcmToken: await FcmHandler.fcmToken()??'',
        userId: StorageHelper.userData!.id.toString()
      ));
      if (StorageHelper.isAdminOrHrOrSupervisor && mounted) {
        final defaultBranchId = StorageHelper.isSupervisor
            ? StorageHelper.userData?.branch?.id.toString()
            : null;
       await homeCubit.attendanceSummaryFunc(
          Init(),
          parameter: GetDailySummaryAttendanceParam(branch_id: defaultBranchId),
        );

        if (!StorageHelper.isSupervisor) {
          context.read<BranchesCubit>().getListBranchesFunc(Init());
        }
      }
    });

  }

  /// Reloads home screen data when the user triggers pull-to-refresh.
  Future<void> onRefresh() async {
    final futures = <Future<void>>[
      if (!StorageHelper.isAdmin) homeCubit.attendanceTodayFunc(Reload()),
      if (StorageHelper.isAdminOrHrOrSupervisor) ...[
        homeCubit.attendanceSummaryFunc(
          Reload(),
          parameter: GetDailySummaryAttendanceParam(
            branch_id: StorageHelper.isSupervisor
                ? StorageHelper.userData?.branch?.id.toString()
                : null,
          ),
        ),
        if (!StorageHelper.isSupervisor && mounted)
          context.read<BranchesCubit>().getListBranchesFunc(Reload()),
      ],
    ];
    await Future.wait(futures);
  }

  @override
  void dispose() {
    isGridOptionsNotifier.dispose();
    super.dispose();
  }
}
