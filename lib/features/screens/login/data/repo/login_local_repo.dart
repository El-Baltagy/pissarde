import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/login/data/model/login_req_param.dart';
import 'package:newf/features/screens/login/data/model/login_res/login_res.dart';
import 'package:newf/features/screens/login/data/repo/base_login_repo.dart';

/// Concrete local implementation of [BaseLoginRepo].
class LoginLocalRepo implements BaseLoginRepo {
  final BaseLocalRepo _localRepo;
  LoginLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, LoginRes>> loginApi(
    LoginReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, bool>> logoutApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, User>> getProfileApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getProfileKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(User.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }
}
