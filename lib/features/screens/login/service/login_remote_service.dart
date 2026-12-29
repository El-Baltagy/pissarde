import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/base/base_service.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/features/screens/login/data/model/login_res/login_res.dart';
import 'package:newf/features/screens/login/data/repo/base_login_repo.dart';
import 'package:newf/features/screens/login/service/base_login_service.dart';
import 'package:token_saver/secure_token_manager.dart';

import '../../../../core/shared/methods/no_parameter.dart';
import '../data/model/login_req_param.dart';

/// Concrete implementation of [BaseLoginService].
/// Depends on [BaseLoginRepo] (abstraction) for both local and remote repos.
class LoginRemoteService implements BaseLoginService {
  LoginRemoteService(this._localRepo, this._remoteRepo);

  final BaseLoginRepo _localRepo;
  final BaseLoginRepo _remoteRepo;

  @override
  Future<void> loginServ(
    RequestCallbackObserver<LoginRes, LoginReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.loginApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      saveLocal: (old, newData) async {
        if (newData?.user.id != null) {
          BaseLocalRepo.setSecSessionId(
              (DateTime.now().millisecondsSinceEpoch + 1111).toString());
          await AppLocator()()<BaseLocalRepo>().saveData(AppConstant.userKeyCash,
              savedData: newData!.user.toJson());
          await HWSecureSaver.save(
              AppConstant.tokenKeyCash, newData.token.toString());
        }
      },
    );
  }

  @override
  Future<void> logoutServ(
    RequestCallbackObserver<bool, NoParameters> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.logoutApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      clearLocal: () => AppLocator()()<BaseLocalRepo>().clearAllData(),
    );
  }

  @override
  Future<void> getProfileServ(
    RequestCallbackObserver<User, NoParameters> requestInfo,
  ) {
    const cacheKey = AppConstant.getProfileKeyCash;
    final localStorage = AppLocator()()<BaseLocalRepo>();
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getProfileApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        final result = await _localRepo.getProfileApi(requestInfo.parameter);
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
}
