part of 'send_notification_screen.dart';

typedef BranchesList = branches_model.BranchesList;
typedef DataItemBranch = branches_model.DataItem;
typedef GetAllEmployeesRes = employees_model.GetAllEmployeesRes;
typedef DataItemEmployee = employees_model.DataItem;

/// Base state managing cubits, form controllers, target selection, and listeners.
abstract class SendNotificationPageBaseState
    extends State<SendNotificationPage> {
  late final NotificationsCubit notificationsCubit;
  late final BranchesCubit branchesCubit;
  late final ShiftsCubit shiftsCubit;
  late final EmployeesCubit employeesCubit;

  final formKey = GlobalKey<FormState>();
  final List<(GlobalKey<FormFieldState<dynamic>>, FocusNode?)> listFields =
      List.generate(6, (_) => (GlobalKey<FormFieldState<dynamic>>(), FocusNode()));

  final TextEditingController titleController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();

  /// Holds the selected target type index (`0=all`, `1=branch`, `2=shift`, `3=user`).
  final ValueNotifier<List<int>> selectedTargetTypeNotifier =
      ValueNotifier<List<int>>([0]);
  final ValueNotifier<List<int>> selectedBranchNotifier =
      ValueNotifier<List<int>>([]);
  final ValueNotifier<List<int>> selectedShiftNotifier =
      ValueNotifier<List<int>>([]);
  final ValueNotifier<List<int>> selectedEmployeeNotifier =
      ValueNotifier<List<int>>([]);

  @override
  void initState() {
    super.initState();
    notificationsCubit = NotificationsCubit.get(context: context);
    branchesCubit = BranchesCubit.get(context: context);
    shiftsCubit = ShiftsCubit.get(context: context);
    employeesCubit = EmployeesCubit.get(context: context);

    Future.wait([
      branchesCubit.getListBranchesFunc(Init()),
      shiftsCubit.getListShiftsFunc(Init()),
      employeesCubit.getListEmployeesFunc(Init()),
    ]);
  }

  @override
  void dispose() {
    for (final field in listFields) {
      field.$2?.dispose();
    }
    titleController.dispose();
    bodyController.dispose();
    selectedTargetTypeNotifier.dispose();
    selectedBranchNotifier.dispose();
    selectedShiftNotifier.dispose();
    selectedEmployeeNotifier.dispose();
    super.dispose();
  }

  /// Resolves the currently selected `target_type` API value (`all`, `branch`, `shift`, `user`).
  String get currentTargetType {
    if (selectedTargetTypeNotifier.value.isEmpty) return 'all';
    final idx = selectedTargetTypeNotifier.value.first;
    final options = TargetTypeSelectorWidget.options;
    if (idx < 0 || idx >= options.length) return 'all';
    return options[idx].apiValue;
  }

  int? _selectedBranchId() {
    if (selectedBranchNotifier.value.isEmpty) return null;
    final state = branchesCubit.state;
    if (state is! BranchesLoaded) return null;
    if (state.getListBranchesState is! Success<BranchesList>) return null;
    final branches =
        (state.getListBranchesState as Success<BranchesList>).data?.data ?? [];
    final idx = selectedBranchNotifier.value.first;
    if (idx < 0 || idx >= branches.length) return null;
    return branches[idx].id;
  }

  int? _selectedShiftId() {
    if (selectedShiftNotifier.value.isEmpty) return null;
    final state = shiftsCubit.state;
    if (state is! ShiftsLoaded) return null;
    if (state.getListShiftsState is! Success<GetAllShiftsRes>) return null;
    final shifts =
        (state.getListShiftsState as Success<GetAllShiftsRes>).data?.data ?? [];
    final idx = selectedShiftNotifier.value.first;
    if (idx < 0 || idx >= shifts.length) return null;
    return shifts[idx].id;
  }

  int? _selectedEmployeeId() {
    if (selectedEmployeeNotifier.value.isEmpty) return null;
    final state = employeesCubit.state;
    if (state is! EmployeesLoaded) return null;
    if (state.getListEmployeesState is! Success<GetAllEmployeesRes>) return null;
    final employees =
        (state.getListEmployeesState as Success<GetAllEmployeesRes>)
            .data
            ?.data ??
        [];
    final idx = selectedEmployeeNotifier.value.first;
    if (idx < 0 || idx >= employees.length) return null;
    return employees[idx].id;
  }

  /// Validates the form and dispatches `POST /api/notifications/send`.
  Future<void> sendNotification() async {
    if (!await formKey.validateAndScroll(context, listRecorder: listFields)) {
      return;
    }
    if (!mounted) return;

    final targetType = currentTargetType;
    int? targetId;
    switch (targetType) {
      case 'branch':
        targetId = _selectedBranchId();
      case 'shift':
        targetId = _selectedShiftId();
      case 'user':
        targetId = _selectedEmployeeId();
    }

    if (targetType != 'all' && targetId == null) {
      context.showToast('please_select_a_target'.tr(), isSuccess: false);
      return;
    }

    final param = SendNotificationReqParam(
      targetType: targetType,
      targetId: targetId,
      title: titleController.text.trim(),
      body: bodyController.text.trim(),
    );

    await notificationsCubit.sendNotificationFunc(Reload(), parameter: param);
  }

  /// Handles success and failure feedback for `sendNotificationState`.
  void sendNotificationListener(
    BuildContext context,
    NotificationsState state,
  ) {
    if (state is! NotificationsLoaded) return;

    final sendState = state.sendNotificationState;
    if (sendState is Success<SendNotificationRes>) {
      final res = sendState.data;
      final baseMsg = (res?.message != null && res!.message!.isNotEmpty)
          ? res.message!
          : 'notification_sent_successfully'.tr();
      context.showToast(baseMsg);
      context.pop();
    } else if (sendState is ErrorState) {
      context.showToast(sendState.failure.message, isSuccess: false);
    }
  }
}
