import 'package:newf/core/constants/app_constant.dart';
import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/api_helper/dio_helper.dart';
import 'package:newf/core/constants/app_api.dart';
import 'package:newf/features/screens/profile/data/model/app_upgrade/app_upgrade.dart';
import 'package:newf/features/screens/profile/data/model/change_password_parm.dart';
import 'package:newf/features/screens/profile/data/model/delete_account_parameter.dart';
import 'package:newf/features/screens/profile/data/repo/base_profile_repo.dart';
import 'package:newf/features/screens/profile/data/model/get_avilable_holidays_res/get_avilable_holidays_res.dart';

import '../../../../../core/api_helper/caller_tag.dart';
import '../../../../../core/api_helper/response_handler.dart';
import '../../../../../core/shared/methods/no_parameter.dart';
import '../../../shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';

class ProfileRemoteRepo implements BaseProfileRepo {
  final DioHelper dio;
  ProfileRemoteRepo(this.dio);

  @override
  Future<Either<Failure, GetAvilableHolidaysRes>> getListHolidaysApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.holidays,
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: GetAvilableHolidaysRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, DeleteShiftRes>> deleteAccountApi(
    DeleteAccountParameter? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.deleteData(
        uri: EndPoints.deleteAccount,
        data: parameter?.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: DeleteShiftRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, DeleteShiftRes>> changePasswordApi(
    ChangePasswordParm? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.postData(
        uri: EndPoints.changePassword,
        data: parameter?.toJson(),
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: DeleteShiftRes.fromJson,
    );
  }

  @override
  Future<Either<Failure, AppUpgrade>> getAppVersionApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    return handleResponse(
      onCallData: dio.getData(
        uri: EndPoints.appVersion,
        cancelToken: cancelToken,
        caller: callerTag(),
      ),
      asObject: (map) {
        final data = map['data'];
        if (data is Map<String, dynamic>) {
          return AppUpgrade.fromJson(data);
        }
        return AppUpgrade.fromJson(map);
      },
    );
  }
}
