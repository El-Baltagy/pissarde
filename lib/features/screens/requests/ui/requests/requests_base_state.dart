part of 'requests_screen.dart';

abstract class RequestsPageBaseState extends State<RequestsPage>
    with SingleTickerProviderStateMixin {
  late final RequestsCubit requestsCubit;
  late final TabController tabController;
  final RefreshController myRequestsRefreshController = RefreshController();
  final RefreshController leaveBalancesRefreshController = RefreshController();

  late int selectedBalanceYear;
  late int fromBalanceMonth;
  late int toBalanceMonth;

  /// Builds the active leave balance filter query parameters.
  LeaveBalancesReqParam get currentBalanceParam =>
      LeaveBalancesReqParam.fromMonthRange(
        year: selectedBalanceYear,
        fromMonth: fromBalanceMonth,
        toMonth: toBalanceMonth,
      );

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    selectedBalanceYear = now.year;
    fromBalanceMonth = now.month;
    toBalanceMonth = now.month;

    tabController = TabController(length: 2, vsync: this);
    requestsCubit = RequestsCubit.get(context: context);
    _loadMyRequests(Init());
    requestsCubit.getLeaveTypesFunc(Init());
    _loadLeaveBalances(Init());
  }

  Future<void> _loadMyRequests([BaseRequestBackType? requestType]) async {
    await requestsCubit.getMyLeaveRequestsFunc(requestType ?? Init());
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

  /// Updates the selected year and reloads leave balances.
  void onBalanceYearChanged(int year) {
    if (year == selectedBalanceYear) return;
    setState(() => selectedBalanceYear = year);
    _loadLeaveBalances(Reload());
  }

  /// Updates the start month (clamping [toBalanceMonth] if needed) and reloads.
  void onBalanceFromMonthChanged(int month) {
    setState(() {
      fromBalanceMonth = month;
      if (toBalanceMonth < fromBalanceMonth) {
        toBalanceMonth = fromBalanceMonth;
      }
    });
    _loadLeaveBalances(Reload());
  }

  /// Updates the end month (clamping [fromBalanceMonth] if needed) and reloads.
  void onBalanceToMonthChanged(int month) {
    setState(() {
      toBalanceMonth = month;
      if (fromBalanceMonth > toBalanceMonth) {
        fromBalanceMonth = toBalanceMonth;
      }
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
