import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/api_helper/caller_tag.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/api_helper/response_handler.dart';
import 'package:newf/core/constants/app_api.dart';
import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:newf/core/api_helper/dio_helper.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
 import 'package:newf/features/screens/home/data/model/chech_in_res/chech_in_res.dart';
import 'package:newf/features/screens/home/data/model/check_in_req_param.dart';
import 'package:newf/features/screens/home/data/model/check_out_req_param.dart';
import 'package:newf/features/screens/home/data/repo/base_home_repo.dart';

import '../../../login/data/model/shift_reusable_transformer.dart';
import '../model/attendance_records_param.dart';
import '../model/leaves_record_res/leaves_record_res.dart';
import '../model/leaves_records_req_param.dart';
import '../model/check_in_today_status_res/check_in_today_status_res.dart';
import '../model/get_currenttendance_users/get_currenttendance_users.dart';
import '../model/history_attendacne_res/history_attendacne_res.dart';
import '../model/list_attendance_corrections_res/list_attendance_corrections_res.dart';
import '../model/attendance_correction_request_res/attendance_correction_request_res.dart';
import '../model/rotate_branch_qr_code_res/rotate_branch_qr_code_res.dart';
import '../model/rotate_branch_qr_param.dart';
import '../model/verify_branch_qr_code_res/verify_branch_qr_code_res.dart';
import '../model/attendance_history_req_param.dart';
import '../model/attendance_corrections_param.dart';
import '../model/create_attendance_correction_req_param.dart';
import '../model/review_attendance_correction_req_param.dart';
import '../model/review_attendance_correction_res.dart';
import '../model/verify_branch_qr_param.dart';
import 'package:newf/features/screens/home/data/model/daily_attendance_summary_res/daily_attendance_summary_res.dart';
import 'package:newf/features/screens/home/data/model/get_daily_summary_attendance_param.dart';

/// Concrete remote implementation of [BaseHomeRepo].
class HomeRemoteRepo implements BaseHomeRepo {
  final DioHelper dio;
  HomeRemoteRepo(this.dio);

  @override
  Future<Either<Failure, CheckInTodayStatusRes>> attendanceTodayApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.attendanceToday,
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: (map)=>CheckInTodayStatusRes.fromJson(transformShiftSchedules(map)),
    );
  }

  @override
  Future<Either<Failure, HistoryAttendacneRes>> getAttendanceHistoryApi(
    AttendanceHistoryReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.attendanceHistory,
        query: parameter?.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: HistoryAttendacneRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, ListAttendanceCorrectionsRes>> getAttendanceCorrectionsApi(
    AttendanceCorrectionsParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.listAttendanceCorrections,
        query: parameter?.toJsonParameters(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: ListAttendanceCorrectionsRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, AttendanceCorrectionRequestRes>> createAttendanceCorrectionApi(
    CreateAttendanceCorrectionReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.postData(
        uri: EndPoints.createAttendanceCorrection,
        data: parameter?.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: AttendanceCorrectionRequestRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, ReviewAttendanceCorrectionRes>> reviewAttendanceCorrectionApi(
    ReviewAttendanceCorrectionReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.postData(
        uri: EndPoints.reviewAttendanceCorrection(parameter!.id),
        data: parameter.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: ReviewAttendanceCorrectionRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, VerifyBranchQrCodeRes>> verifyBranchQrApi(
    VerifyBranchQrParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.postData(
        uri: EndPoints.verifyBranchQr,
        data: parameter?.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: VerifyBranchQrCodeRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, ChechInRes>> checkInApi(
    CheckInOutReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.postData(
        uri: EndPoints.checkIn,
        data: parameter?.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: ChechInRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, ChechInRes>> checkOutApi(
      CheckInOutReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.postData(
        uri: EndPoints.checkOut,
        data: parameter?.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: ChechInRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, RotateBranchQrCodeRes>> rotateBranchQrApi(
    RotateBranchQrParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.postData(
        uri: EndPoints.rotateBranchQr(parameter?.branchId ?? ''),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: RotateBranchQrCodeRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, DailyAttendanceSummaryRes>> attendanceSummaryApi(
    GetDailySummaryAttendanceParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.attendanceSummary,
        query: parameter?.toJsonParameter(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: DailyAttendanceSummaryRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, GetCurrenttendanceUsers>> getAttendanceRecordsApi(
    AttendanceRecordsParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.getAttendanceRecords,
        query: parameter?.toJsonParameters(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: GetCurrenttendanceUsers.fromJson,
    );
  }

  @override
  Future<Either<Failure, LeavesRecordRes>> getLeavesRecordsApi(
    LeavesRecordsReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.getLeavesRecords,
        query: parameter?.toJsonParameters(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: (map) => LeavesRecordRes.fromJson(transformShiftSchedules(map)),
    );
  }
}
