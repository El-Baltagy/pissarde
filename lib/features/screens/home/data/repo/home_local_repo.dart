import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/home/data/model/attendance_correction_request_res/attendance_correction_request_res.dart';
import 'package:newf/features/screens/home/data/model/attendance_corrections_param.dart';
import 'package:newf/features/screens/home/data/model/attendance_history_req_param.dart';
import 'package:newf/features/screens/home/data/model/attendance_records_param.dart';
import 'package:newf/features/screens/home/data/model/chech_in_res/chech_in_res.dart';
import 'package:newf/features/screens/home/data/model/check_in_req_param.dart';
import 'package:newf/features/screens/home/data/model/check_in_today_status_res/check_in_today_status_res.dart';
import 'package:newf/features/screens/home/data/model/create_attendance_correction_req_param.dart';
import 'package:newf/features/screens/home/data/model/daily_attendance_summary_res/daily_attendance_summary_res.dart';
import 'package:newf/features/screens/home/data/model/get_currenttendance_users/get_currenttendance_users.dart';
import 'package:newf/features/screens/home/data/model/get_daily_summary_attendance_param.dart';
import 'package:newf/features/screens/home/data/model/history_attendacne_res/history_attendacne_res.dart';
import 'package:newf/features/screens/home/data/model/leaves_record_res/leaves_record_res.dart';
import 'package:newf/features/screens/home/data/model/leaves_records_req_param.dart';
import 'package:newf/features/screens/home/data/model/list_attendance_corrections_res/list_attendance_corrections_res.dart';
import 'package:newf/features/screens/home/data/model/review_attendance_correction_req_param.dart';
import 'package:newf/features/screens/home/data/model/review_attendance_correction_res.dart';
import 'package:newf/features/screens/home/data/model/rotate_branch_qr_code_res/rotate_branch_qr_code_res.dart';
import 'package:newf/features/screens/home/data/model/rotate_branch_qr_param.dart';
import 'package:newf/features/screens/home/data/model/verify_branch_qr_code_res/verify_branch_qr_code_res.dart';
import 'package:newf/features/screens/home/data/model/verify_branch_qr_param.dart';
import 'package:newf/features/screens/home/data/repo/base_home_repo.dart';

/// Concrete local implementation of [BaseHomeRepo].
class HomeLocalRepo implements BaseHomeRepo {
  final BaseLocalRepo _localRepo;
  HomeLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, CheckInTodayStatusRes>> attendanceTodayApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, HistoryAttendacneRes>> getAttendanceHistoryApi(
    AttendanceHistoryReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, ChechInRes>> checkInApi(
    CheckInOutReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, ChechInRes>> checkOutApi(
    CheckInOutReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, VerifyBranchQrCodeRes>> verifyBranchQrApi(
    VerifyBranchQrParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, AttendanceCorrectionRequestRes>> createAttendanceCorrectionApi(
    CreateAttendanceCorrectionReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, ReviewAttendanceCorrectionRes>> reviewAttendanceCorrectionApi(
    ReviewAttendanceCorrectionReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, ListAttendanceCorrectionsRes>> getAttendanceCorrectionsApi(
    AttendanceCorrectionsParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, RotateBranchQrCodeRes>> rotateBranchQrApi(
    RotateBranchQrParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, DailyAttendanceSummaryRes>> attendanceSummaryApi(
    GetDailySummaryAttendanceParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.attendanceSummaryKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(DailyAttendanceSummaryRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, GetCurrenttendanceUsers>> getAttendanceRecordsApi(
    AttendanceRecordsParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getAttendanceRecordsKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(GetCurrenttendanceUsers.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, LeavesRecordRes>> getLeavesRecordsApi(
    LeavesRecordsReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }
}
