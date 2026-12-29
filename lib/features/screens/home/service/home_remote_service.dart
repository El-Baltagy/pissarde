import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/base/base_service.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/home/data/model/chech_in_res/chech_in_res.dart';
import 'package:newf/features/screens/home/data/model/check_in_req_param.dart';
import 'package:newf/features/screens/home/data/repo/base_home_repo.dart';
import 'package:newf/features/screens/home/service/base_home_service.dart';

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
import 'package:newf/core/base/base_cubit.dart';

/// Concrete implementation of [BaseHomeService].
/// Depends on [BaseHomeRepo] (abstraction) for both local and remote repos.
class HomeRemoteService implements BaseHomeService {
  HomeRemoteService(this._localRepo, this._remoteRepo);

  final BaseHomeRepo _localRepo;
  final BaseHomeRepo _remoteRepo;

  @override
  Future<void> attendanceTodayServ(
    RequestCallbackObserver<CheckInTodayStatusRes, NoParameters> requestInfo,
  ) {
     return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.attendanceTodayApi(
        requestInfo.parameter,
        cancelToken: token,
      )
    );
  }

  @override
  Future<void> getAttendanceHistoryServ(
    RequestCallbackObserver<HistoryAttendacneRes, AttendanceHistoryReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getAttendanceHistoryApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        if (requestInfo.baseRequestBackType is PaginationInfo) {
          return (requestInfo.baseRequestBackType
                  as PaginationInfo<HistoryAttendacneRes>)
              .oldDataToCombine;
        }
        return null;
      },
      combinePagination: (oldData, newData) {
        return newData.copyWith(
          data: [...oldData.data, ...newData.data],
        );
      },
    );
  }

  @override
  Future<void> getAttendanceCorrectionsServ(
    RequestCallbackObserver<ListAttendanceCorrectionsRes, AttendanceCorrectionsParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getAttendanceCorrectionsApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        if (requestInfo.baseRequestBackType is PaginationInfo) {
          return (requestInfo.baseRequestBackType
                  as PaginationInfo<ListAttendanceCorrectionsRes>)
              .oldDataToCombine;
        }
        return null;
      },
      combinePagination: (oldData, newData) {
        return newData.copyWith(
          data: [...oldData.data, ...newData.data],
        );
      },
    );
  }

  @override
  Future<void> createAttendanceCorrectionServ(
    RequestCallbackObserver<AttendanceCorrectionRequestRes, CreateAttendanceCorrectionReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.createAttendanceCorrectionApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> reviewAttendanceCorrectionServ(
    RequestCallbackObserver<ReviewAttendanceCorrectionRes, ReviewAttendanceCorrectionReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.reviewAttendanceCorrectionApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> verifyBranchQrServ(
    RequestCallbackObserver<VerifyBranchQrCodeRes, VerifyBranchQrParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.verifyBranchQrApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> checkInServ(
    RequestCallbackObserver<ChechInRes, CheckInOutReqParam> requestInfo,
  ) {
     return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.checkInApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> checkOutServ(
    RequestCallbackObserver<ChechInRes, CheckInOutReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.checkOutApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> rotateBranchQrServ(
    RequestCallbackObserver<RotateBranchQrCodeRes, RotateBranchQrParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.rotateBranchQrApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> attendanceSummaryServ(
    RequestCallbackObserver<DailyAttendanceSummaryRes, GetDailySummaryAttendanceParam> requestInfo,
  ) {
    const cacheKey = AppConstant.attendanceSummaryKeyCash;
    final localStorage = AppLocator()()<BaseLocalRepo>();
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.attendanceSummaryApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        final result =
            await _localRepo.attendanceSummaryApi(requestInfo.parameter);
        return result.fold((_) => null, (data) => data);
      },
      saveLocal: (old, newData) async {
        if (newData != null) {
          await localStorage.saveData(cacheKey, savedData: newData.toJson());
        }
      },
      clearLocal: () => localStorage.clearData(cacheKey),
    );
  }

  @override
  Future<void> getAttendanceRecordsServ(
    RequestCallbackObserver<GetCurrenttendanceUsers, AttendanceRecordsParam> requestInfo,
  ) {
    const cacheKey = AppConstant.getAttendanceRecordsKeyCash;
    final localStorage = AppLocator()()<BaseLocalRepo>();
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getAttendanceRecordsApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        if (requestInfo.baseRequestBackType is PaginationInfo) {
          return (requestInfo.baseRequestBackType
                  as PaginationInfo<GetCurrenttendanceUsers>)
              .oldDataToCombine;
        }
        final result =
            await _localRepo.getAttendanceRecordsApi(requestInfo.parameter);
        return result.fold((_) => null, (data) => data);
      },
      saveLocal: (old, newData) async {
        if (newData != null &&
            requestInfo.baseRequestBackType is! PaginationInfo) {
          await localStorage.saveData(cacheKey, savedData: newData.toJson());
        }
      },
      clearLocal: () => localStorage.clearData(cacheKey),
      combinePagination: (oldData, newData) {
        return newData.copyWith(
          data: [...oldData.data, ...newData.data],
        );
      },
    );
  }

  @override
  Future<void> getLeavesRecordsServ(
    RequestCallbackObserver<LeavesRecordRes, LeavesRecordsReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getLeavesRecordsApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        if (requestInfo.baseRequestBackType is PaginationInfo) {
          return (requestInfo.baseRequestBackType
                  as PaginationInfo<LeavesRecordRes>)
              .oldDataToCombine;
        }
        return null;
      },
      combinePagination: (oldData, newData) {
        return newData.copyWith(
          data: [...oldData.data, ...newData.data],
        );
      },
    );
  }
}
