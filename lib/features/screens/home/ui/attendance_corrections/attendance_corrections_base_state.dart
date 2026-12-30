part of 'attendance_corrections_screen.dart';

abstract class AttendanceCorrectionsPageBaseState
    extends State<AttendanceCorrectionsPage> {
  late final HomeCubit homeCubit;
  RefreshController refreshController = RefreshController();
  String selectedType = 'my_requests';
  String? lastReviewedStatus;

  @override
  void initState() {
    super.initState();
    homeCubit = HomeCubit.get(context: context);
    homeCubit.resetReviewAttendanceCorrection();
    _loadData();
  }

  Future<void> _loadData([BaseRequestBackType? requestType]) async {
    await homeCubit.getAttendanceCorrectionsFunc(
      requestType ?? Reload(),
      parameter: AttendanceCorrectionsParam(type: selectedType),
    );
  }

  Future<void> onTypeChanged(String type) async {
    if (selectedType == type) return;
    setState(() => selectedType = type);
    refreshController.resetNoData();
    await _loadData();
  }

  void _listener(BuildContext context, HomeState state) {
    if (state is! HomeLoaded) return;

    if (state.attendanceCorrectionsState is ErrorState) {
      final err = state.attendanceCorrectionsState as ErrorState;
      context.showToast(err.failure.message, isSuccess: false);
    }

    final reviewState = state.reviewAttendanceCorrectionState;
    if (reviewState is Success<ReviewAttendanceCorrectionRes>) {
      homeCubit.resetReviewAttendanceCorrection();
      final serverMsg = reviewState.data?.message ?? '';
      final msg = serverMsg.isNotEmpty
          ? serverMsg
          : (lastReviewedStatus == 'approved'
                  ? 'approve_success'
                  : 'reject_success')
              .tr();
      context.showToast(msg);
      _loadData();
    } else if (reviewState is ErrorState) {
      homeCubit.resetReviewAttendanceCorrection();
      context.showToast(reviewState.failure.message, isSuccess: false);
    }
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }
}
