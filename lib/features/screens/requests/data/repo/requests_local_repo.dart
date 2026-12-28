import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/requests/data/model/accept_pending_leave_res/accept_pending_leave_res.dart';
import 'package:newf/features/screens/requests/data/model/cancel_leave_req_param.dart';
import 'package:newf/features/screens/requests/data/model/create_leave_request_req_param.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_balance_res/get_leaves_balance_res.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_types_res/get_leaves_types_res.dart';
import 'package:newf/features/screens/requests/data/model/get_my_leaves_requests_res/get_my_leaves_requests_res.dart';
import 'package:newf/features/screens/requests/data/model/get_pending_approval_leaves_res/get_pending_approval_leaves_res.dart';
import 'package:newf/features/screens/requests/data/model/leave_balances_req_param.dart';
import 'package:newf/features/screens/requests/data/model/my_leave_requests_req_param.dart';
import 'package:newf/features/screens/requests/data/model/review_leave_request_req_param.dart';
import 'package:newf/features/screens/requests/data/repo/base_requests_repo.dart';

/// Concrete local implementation of [BaseRequestsRepo].
class RequestsLocalRepo implements BaseRequestsRepo {
  final BaseLocalRepo _localRepo;
  RequestsLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, GetMyLeavesRequestsRes>> getMyLeaveRequestsApi(
    MyLeaveRequestsReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getMyLeaveRequestsKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(GetMyLeavesRequestsRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, GetLeavesTypesRes>> getLeaveTypesApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getLeaveTypesKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(GetLeavesTypesRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, GetLeavesBalanceRes>> getLeaveBalancesApi(
    LeaveBalancesReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    final cacheKey =
        '${AppConstant.getLeaveBalancesKeyCash}_${parameter?.year ?? ''}_${parameter?.fromDate ?? ''}_${parameter?.toDate ?? ''}';
    final tuple = await _localRepo.readData(cacheKey);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(GetLeavesBalanceRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, AcceptPendingLeaveRes>> createLeaveRequestApi(
    CreateLeaveRequestReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, AcceptPendingLeaveRes>> cancelLeaveRequestApi(
    CancelLeaveReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, AcceptPendingLeaveRes>> reviewLeaveRequestApi(
    ReviewLeaveRequestReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, GetPendingApprovalLeavesRes>> getPendingApprovalLeavesApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getPendingApprovalLeavesKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(GetPendingApprovalLeavesRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }
}
