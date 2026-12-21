import 'package:newf/core/constants/app_typedef.dart';
import 'package:newf/core/base/base_service.dart';
import 'package:newf/features/screens/profile/data/model/app_upgrade/app_upgrade.dart';
import 'package:newf/features/screens/profile/data/model/change_password_parm.dart';
import 'package:newf/features/screens/profile/data/model/delete_account_parameter.dart';
import 'package:newf/features/screens/profile/data/model/get_avilable_holidays_res/get_avilable_holidays_res.dart';

import '../../../../core/shared/methods/no_parameter.dart';
import '../../shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';

abstract class BaseProfileService extends BaseService {
  Future<void> getListHolidaysServ(
    RequestCallbackObserver<GetAvilableHolidaysRes, NoParameters> requestInfo,
  );

  /// Abstract contract — implemented by [ProfileRemoteService].
  Future<void> deleteAccountServ(
    RequestCallbackObserver<DeleteShiftRes, DeleteAccountParameter> requestInfo,
  );

  /// Abstract contract — implemented by [ProfileRemoteService].
  Future<void> changePasswordServ(
    RequestCallbackObserver<DeleteShiftRes, ChangePasswordParm> requestInfo,
  );

  Future<void> getAppVersionServ(
    RequestCallbackObserver<AppUpgrade, NoParameters> requestInfo,
  );
}
