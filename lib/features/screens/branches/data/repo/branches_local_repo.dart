import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/branches/data/model/branches/1-create_branch_req_param.dart';
import 'package:newf/features/screens/branches/data/model/branches/2-delete_branch_req_param.dart';
import 'package:newf/features/screens/branches/data/model/branches/2-update_branch_req_param.dart';
import 'package:newf/features/screens/branches/data/model/branches/create_branch_res/create_branch_res.dart';
import 'package:newf/features/screens/branches/data/model/branches/get_branches_list/branches_list.dart';
import 'package:newf/features/screens/branches/data/model/delete_branch_res.dart';
import 'package:newf/features/screens/branches/data/repo/base_branches_repo.dart';

/// Concrete local implementation of [BaseBranchesRepo].
class BranchesLocalRepo implements BaseBranchesRepo {
  final BaseLocalRepo _localRepo;
  BranchesLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, CreateBranchRes>> createBranchApi(
    CreateBranchReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, BranchesList>> getListBranchesApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getListBranchesKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId) {
      return Right(BranchesList.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, DeleteBranchRes>> deleteBranchApi(
    DeleteBranchReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, CreateBranchRes>> updateBranchApi(
    UpdateBranchReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }
}
