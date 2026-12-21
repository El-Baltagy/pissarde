import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_remote_repo.dart';
import 'package:newf/features/screens/profile/data/model/app_upgrade/app_upgrade.dart';
import 'package:newf/features/screens/profile/data/model/change_password_parm.dart';
import 'package:newf/features/screens/profile/data/model/delete_account_parameter.dart';
import 'package:newf/features/screens/profile/data/model/get_avilable_holidays_res/get_avilable_holidays_res.dart';

import '../../../../../core/shared/methods/no_parameter.dart';
import '../../../shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';

abstract class BaseProfileRepo extends BaseRepo {
  Future<Either<Failure, GetAvilableHolidaysRes>> getListHolidaysApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  });

  /// Abstract contract — implemented by [ProfileRemoteRepo].
  Future<Either<Failure, DeleteShiftRes>> deleteAccountApi(
    DeleteAccountParameter? parameter, {
    CancelToken? cancelToken,
  });

  /// Abstract contract — implemented by [ProfileRemoteRepo].
  Future<Either<Failure, DeleteShiftRes>> changePasswordApi(
    ChangePasswordParm? parameter, {
    CancelToken? cancelToken,
  });

  Future<Either<Failure, AppUpgrade>> getAppVersionApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  });
}
