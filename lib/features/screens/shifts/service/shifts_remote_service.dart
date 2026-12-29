import 'package:newf/features/screens/shifts/data/repo/base_shifts_repo.dart';
import 'package:newf/features/screens/shifts/service/base_shifts_service.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/get_all_shifts_res/get_all_shifts_res.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/creating_shift_res/shift_creating_res.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/1-create_shift_req_param.dart';

import '../../../../core/base/base_local_repo.dart';
import '../../../../core/base/base_service.dart';
import '../../../../core/constants/app_constant.dart';
import '../../../../core/constants/app_locator.dart';
import '../../../../core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/2-delete_shift_req_param.dart';

class ShiftsRemoteService implements BaseShiftsService {
  ShiftsRemoteService(this._localRepo, this._remoteRepo);

  final BaseShiftsRepo _localRepo;
  final BaseShiftsRepo _remoteRepo;

  @override
  Future<void> getListShiftsServ(
    RequestCallbackObserver<GetAllShiftsRes, NoParameters> requestInfo,
  ) {
    const cacheKey = AppConstant.getListShiftsKeyCash;
    final localStorage = AppLocator()()<BaseLocalRepo>();
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getListShiftsApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        final result = await _localRepo.getListShiftsApi(requestInfo.parameter);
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
  Future<void> createShiftServ(
    RequestCallbackObserver<ShiftCreatingRes, AddEditShiftReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.createShiftApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> updateShiftServ(
    RequestCallbackObserver<ShiftCreatingRes, AddEditShiftReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.updateShiftApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> deleteShiftServ(
    RequestCallbackObserver<DeleteShiftRes, DeleteShiftReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.deleteShiftApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }
}
