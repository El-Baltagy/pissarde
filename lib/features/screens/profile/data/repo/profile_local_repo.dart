import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/profile/data/model/app_upgrade/app_upgrade.dart';
import 'package:newf/features/screens/profile/data/model/change_password_parm.dart';
import 'package:newf/features/screens/profile/data/model/delete_account_parameter.dart';
import 'package:newf/features/screens/profile/data/model/get_avilable_holidays_res/get_avilable_holidays_res.dart';
import 'package:newf/features/screens/profile/data/repo/base_profile_repo.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';

/// Concrete local implementation of [BaseProfileRepo].
class ProfileLocalRepo implements BaseProfileRepo {
  final BaseLocalRepo _localRepo;
  ProfileLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, GetAvilableHolidaysRes>> getListHolidaysApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getListHolidaysKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId) {
      return Right(GetAvilableHolidaysRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, DeleteShiftRes>> deleteAccountApi(
    DeleteAccountParameter? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, DeleteShiftRes>> changePasswordApi(
    ChangePasswordParm? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, AppUpgrade>> getAppVersionApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.appVersionKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId) {
      return Right(AppUpgrade.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }
}
