import 'package:newf/core/constants/app_typedef.dart';
import 'package:newf/core/base/base_service.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
 import 'package:newf/features/screens/home/data/model/chech_in_res/chech_in_res.dart';
import 'package:newf/features/screens/home/data/model/check_in_req_param.dart';
import 'package:newf/features/screens/home/data/model/check_out_req_param.dart';

import '../data/model/attendance_records_param.dart';
import '../data/model/leaves_record_res/leaves_record_res.dart';
import '../data/model/leaves_records_req_param.dart';
import '../data/model/check_in_today_status_res/check_in_today_status_res.dart';
import '../data/model/get_currenttendance_users/get_currenttendance_users.dart';
import '../data/model/history_attendacne_res/history_attendacne_res.dart';
import '../data/model/list_attendance_corrections_res/list_attendance_corrections_res.dart';
import '../data/model/attendance_correction_request_res/attendance_correction_request_res.dart';
import '../data/model/rotate_branch_qr_code_res/rotate_branch_qr_code_res.dart';
import '../data/model/rotate_branch_qr_param.dart';
import '../data/model/verify_branch_qr_code_res/verify_branch_qr_code_res.dart';
import '../data/model/attendance_history_req_param.dart';
import '../data/model/attendance_corrections_param.dart';
import '../data/model/create_attendance_correction_req_param.dart';
import '../data/model/review_attendance_correction_req_param.dart';
import '../data/model/review_attendance_correction_res.dart';
import '../data/model/verify_branch_qr_param.dart';
import 'package:newf/features/screens/home/data/model/daily_attendance_summary_res/daily_attendance_summary_res.dart';
import 'package:newf/features/screens/home/data/model/get_daily_summary_attendance_param.dart';

/// Abstract contract for the home service layer.
/// The cubit depends on this, not on a concrete implementation.
abstract class BaseHomeService extends BaseService {
  // TODO: declare service method signatures here

  /// Abstract contract — implemented by [HomeRemoteService].
  Future<void> attendanceTodayServ(
    RequestCallbackObserver<CheckInTodayStatusRes, NoParameters> requestInfo,
  );

  Future<void> getAttendanceHistoryServ(
    RequestCallbackObserver<HistoryAttendacneRes, AttendanceHistoryReqParam> requestInfo,
  );

  Future<void> getAttendanceCorrectionsServ(
    RequestCallbackObserver<ListAttendanceCorrectionsRes, AttendanceCorrectionsParam> requestInfo,
  );

  Future<void> createAttendanceCorrectionServ(
    RequestCallbackObserver<AttendanceCorrectionRequestRes, CreateAttendanceCorrectionReqParam> requestInfo,
  );

  Future<void> reviewAttendanceCorrectionServ(
    RequestCallbackObserver<ReviewAttendanceCorrectionRes, ReviewAttendanceCorrectionReqParam> requestInfo,
  );

  Future<void> verifyBranchQrServ(
    RequestCallbackObserver<VerifyBranchQrCodeRes, VerifyBranchQrParam> requestInfo,
  );

  /// Abstract contract — implemented by [HomeRemoteService].
  Future<void> checkInServ(
    RequestCallbackObserver<ChechInRes, CheckInOutReqParam> requestInfo,
  );

  /// Abstract contract — implemented by [HomeRemoteService].
  Future<void> checkOutServ(
    RequestCallbackObserver<ChechInRes, CheckInOutReqParam> requestInfo,
  );

  /// Abstract contract — implemented by [HomeRemoteService].
  Future<void> rotateBranchQrServ(
    RequestCallbackObserver<RotateBranchQrCodeRes, RotateBranchQrParam> requestInfo,
  );

  /// Abstract contract — implemented by [HomeRemoteService].
  Future<void> attendanceSummaryServ(
    RequestCallbackObserver<DailyAttendanceSummaryRes, GetDailySummaryAttendanceParam> requestInfo,
  );

  /// Abstract contract — implemented by [HomeRemoteService].
  Future<void> getAttendanceRecordsServ(
    RequestCallbackObserver<GetCurrenttendanceUsers, AttendanceRecordsParam> requestInfo,
  );

  /// Abstract contract — implemented by [HomeRemoteService].
  Future<void> getLeavesRecordsServ(
    RequestCallbackObserver<LeavesRecordRes, LeavesRecordsReqParam> requestInfo,
  );
}
