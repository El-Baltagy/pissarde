part of 'requests_screen.dart';

abstract class RequestsPageBaseState extends State<RequestsPage>
    with SingleTickerProviderStateMixin {
  late final RequestsCubit requestsCubit;
  late final TabController tabController;
  final RefreshController myRequestsRefreshController = RefreshController();
  final RefreshController leaveBalancesRefreshController = RefreshController();

  int? selectedBalanceYear;
  int? fromBalanceMonth;
  int? toBalanceMonth;
  MyLeaveRequestsReqParam myRequestsFilter = MyLeaveRequestsReqParam(
    leaveId: 'all',
    userId: StorageHelper.isAdminOrHrOrSupervisor ? 'all' : null,
  );

  /// Builds the active leave balance filter query parameters, falling back to current month/year.
  LeaveBalancesReqParam get currentBalanceParam {
    if (selectedBalanceYear != null &&
        fromBalanceMonth != null &&
        toBalanceMonth != null) {
      return LeaveBalancesReqParam.fromMonthRange(
        year: selectedBalanceYear!,
        fromMonth: fromBalanceMonth!,
        toMonth: toBalanceMonth!,
      );
    }
    final now = DateTime.now();
    final safeDate = now.isBefore(DateTime(2026, 12))
        ? DateTime(2026, 12)
        : DateTime(now.year, now.month);
    return LeaveBalancesReqParam.fromMonthRange(
      year: safeDate.year,
      fromMonth: safeDate.month,
      toMonth: safeDate.month,
    );
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    requestsCubit = RequestsCubit.get(context: context);
    _loadMyRequests(Init());
    requestsCubit.getLeaveTypesFunc(Init());
    _loadLeaveBalances(Init());
  }

  Future<void> _loadMyRequests([BaseRequestBackType? requestType]) async {
    await requestsCubit.getMyLeaveRequestsFunc(
      requestType ?? Init(),
      parameter: myRequestsFilter,
    );
  }

  Future<void> _loadLeaveBalances([BaseRequestBackType? requestType]) async {
    await requestsCubit.getLeaveBalancesFunc(
      requestType ?? Init(),
      parameter: currentBalanceParam,
    );
  }

  /// Refreshes the leave balances list and completes the refresh indicator.
  Future<void> onRefreshLeaveBalances() async {
    await _loadLeaveBalances(Reload()).whenComplete(() {
      leaveBalancesRefreshController.loadComplete();
      leaveBalancesRefreshController.refreshCompleted();
    });
  }

  /// Step 1: Selecting a year resets month selections until From Month and To Month are chosen.
  void onBalanceYearChanged(int year) {
    if (year == selectedBalanceYear) return;
    setState(() {
      selectedBalanceYear = year;
      fromBalanceMonth = null;
      toBalanceMonth = null;
    });
  }

  /// Step 2: Selecting From Month resets To Month so the user picks a valid end month >= From Month.
  void onBalanceFromMonthChanged(int month) {
    setState(() {
      fromBalanceMonth = month;
      toBalanceMonth = null;
    });
  }

  /// Step 3: Selecting To Month completes the range and fetches filtered leave balances.
  void onBalanceToMonthChanged(int month) {
    if (selectedBalanceYear == null || fromBalanceMonth == null) return;
    setState(() {
      toBalanceMonth = month < fromBalanceMonth! ? fromBalanceMonth : month;
    });
    _loadLeaveBalances(Reload());
  }

  @override
  void dispose() {
    myRequestsRefreshController.dispose();
    leaveBalancesRefreshController.dispose();
    tabController.dispose();
    super.dispose();
  }

  void _listener(BuildContext context, RequestsState state) {
    if (state is RequestsLoaded) {
      if (state.cancelLeaveRequestState is Success) {
        requestsCubit.resetCancelLeaveRequest();
        _loadMyRequests(Reload());
        _loadLeaveBalances(Reload());
        context.showToast('leave_cancelled_success'.tr());
      } else if (state.cancelLeaveRequestState is ErrorState) {
        final err = state.cancelLeaveRequestState as ErrorState;
        requestsCubit.resetCancelLeaveRequest();
        context.showToast(err.failure.message, isSuccess: false);
      }
    }
  }
}
