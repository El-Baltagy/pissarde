import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/features/screens/profile/data/model/app_upgrade/app_upgrade.dart';
import 'package:newf/features/screens/profile/data/model/change_password_parm.dart';
import 'package:newf/features/screens/profile/data/model/delete_account_parameter.dart';
import 'package:newf/features/screens/profile/data/repo/base_profile_repo.dart';
import 'package:newf/features/screens/profile/service/base_profile_service.dart';
import 'package:newf/features/screens/profile/data/model/get_avilable_holidays_res/get_avilable_holidays_res.dart';

import '../../../../core/base/base_service.dart';
import '../../../../core/shared/methods/no_parameter.dart';
import '../../shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';

class ProfileRemoteService implements BaseProfileService {
  ProfileRemoteService(this._localRepo, this._remoteRepo);

  final BaseProfileRepo _localRepo;
  final BaseProfileRepo _remoteRepo;

  @override
  Future<void> getListHolidaysServ(
    RequestCallbackObserver<GetAvilableHolidaysRes, NoParameters> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getListHolidaysApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        final result = await _localRepo.getListHolidaysApi(requestInfo.parameter);
        return result.fold((_) => null, (data) => data);
      },
    );
  }

  @override
  Future<void> deleteAccountServ(
    RequestCallbackObserver<DeleteShiftRes, DeleteAccountParameter> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.deleteAccountApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      clearLocal: () => BaseLocalRepo.init().clearAllData(),
    );
  }

  @override
  Future<void> changePasswordServ(
    RequestCallbackObserver<DeleteShiftRes, ChangePasswordParm> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.changePasswordApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> getAppVersionServ(
    RequestCallbackObserver<AppUpgrade, NoParameters> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getAppVersionApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        final result = await _localRepo.getAppVersionApi(requestInfo.parameter);
        return result.fold((_) => null, (data) => data);
      },
    );
  }
}
