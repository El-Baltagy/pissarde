part of 'pending_approvals_screen.dart';

abstract class PendingApprovalsPageBaseState extends State<PendingApprovalsPage> {
  late final RequestsCubit requestsCubit;
  RefreshController refreshController = RefreshController();

  @override
  void initState() {
    requestsCubit = widget.args.requestsCubit ?? RequestsCubit.get(context: context);
    super.initState();
    requestsCubit.resetReviewLeaveRequest();
    _loadData();
  }

  Future<void> _loadData([BaseRequestBackType? requestType]) async {
    await requestsCubit.getPendingApprovalLeavesFunc(requestType ?? Reload());
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  void _listener(BuildContext context, RequestsState state) {
    if (state is RequestsLoaded) {
      if (state.reviewLeaveRequestState is Success) {
        requestsCubit.resetReviewLeaveRequest();
        _loadData(Reload());
        context.showToast('leave_reviewed_success'.tr());
      } else if (state.reviewLeaveRequestState is ErrorState) {
        final err = state.reviewLeaveRequestState as ErrorState;
        requestsCubit.resetReviewLeaveRequest();
        context.showToast(err.failure.message, isSuccess: false);
      }
    }
  }
}
