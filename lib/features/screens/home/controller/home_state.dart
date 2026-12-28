part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeLoaded extends HomeState {
  HomeLoaded({
    this.getLeavesRecordsState,
    this.getAttendanceRecordsState,
    this.attendanceSummaryState,
    this.rotateBranchQrState,
    this.checkOutState,
    this.checkInState,
    this.attendanceTodayState,
    this.attendanceHistoryState,
    this.attendanceCorrectionsState,
    this.createAttendanceCorrectionState,
    this.reviewAttendanceCorrectionState,
    this.verifyBranchQrState,
    this.allWorkersEmit,
    this.refreshOrInit,
  });

  final BaseEmit? allWorkersEmit,
      attendanceTodayState,
      checkInState,
      checkOutState,
      attendanceHistoryState,
      attendanceCorrectionsState,
      createAttendanceCorrectionState,
      reviewAttendanceCorrectionState,
      verifyBranchQrState,
      rotateBranchQrState,
      attendanceSummaryState,
      getAttendanceRecordsState,
      getLeavesRecordsState;
  final HomeState? refreshOrInit;

  HomeLoaded copyWith({
    BaseEmit? getLeavesRecordsState,
    BaseEmit? getAttendanceRecordsState,
    BaseEmit? attendanceSummaryState,
    BaseEmit? rotateBranchQrState,
    BaseEmit? checkOutState,
    BaseEmit? checkInState,
    bool resetCheckOut = false,
    bool resetCheckIn = false,
    BaseEmit? attendanceTodayState,
    BaseEmit? attendanceHistoryState,
    BaseEmit? attendanceCorrectionsState,
    BaseEmit? createAttendanceCorrectionState,
    BaseEmit? reviewAttendanceCorrectionState,
    bool resetReviewAttendanceCorrection = false,
    BaseEmit? verifyBranchQrState,
    BaseEmit? allWorkersEmit,
    HomeState? refreshOrInit,
  }) {
    return HomeLoaded(
      getLeavesRecordsState: getLeavesRecordsState ?? this.getLeavesRecordsState,
      getAttendanceRecordsState: getAttendanceRecordsState ?? this.getAttendanceRecordsState,
      attendanceSummaryState: attendanceSummaryState ?? this.attendanceSummaryState,
      rotateBranchQrState: rotateBranchQrState ?? this.rotateBranchQrState,
      checkOutState: resetCheckOut ? null : (checkOutState ?? this.checkOutState),
      checkInState: resetCheckIn ? null : (checkInState ?? this.checkInState),
      attendanceTodayState: attendanceTodayState ?? this.attendanceTodayState,
      attendanceHistoryState: attendanceHistoryState ?? this.attendanceHistoryState,
      attendanceCorrectionsState: attendanceCorrectionsState ?? this.attendanceCorrectionsState,
      createAttendanceCorrectionState:
          createAttendanceCorrectionState ?? this.createAttendanceCorrectionState,
      reviewAttendanceCorrectionState: resetReviewAttendanceCorrection
          ? null
          : (reviewAttendanceCorrectionState ??
              this.reviewAttendanceCorrectionState),
      verifyBranchQrState: verifyBranchQrState ?? this.verifyBranchQrState,
      refreshOrInit: refreshOrInit ?? this.refreshOrInit,
      allWorkersEmit: allWorkersEmit ?? this.allWorkersEmit,
    );
  }
}
