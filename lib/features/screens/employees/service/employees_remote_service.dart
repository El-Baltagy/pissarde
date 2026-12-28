import 'package:newf/features/screens/employees/data/repo/base_employees_repo.dart';
import 'package:newf/features/screens/employees/service/base_employees_service.dart';
import 'package:newf/features/screens/employees/data/model/employees/get_all_employees_res/get_all_employees_res.dart';
import 'package:newf/features/screens/employees/data/model/list_employees_param.dart';
import 'package:newf/features/screens/employees/data/model/employees/create_employee_res/create_employee_res.dart';
import 'package:newf/features/screens/employees/data/model/employees/1-create_employee_req_param.dart';
import 'package:newf/features/screens/employees/data/model/employees/3-delete_employee_req_param.dart';

import '../../../../core/base/base_service.dart';
import '../../../../core/base/base_cubit.dart';
import '../../../../core/shared/methods/print.dart';
import '../../shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';
import '../data/model/get_supervisors_list/get_supervisors_list.dart';

class EmployeesRemoteService implements BaseEmployeesService {
  EmployeesRemoteService(this._localRepo, this._remoteRepo);

  final BaseEmployeesRepo _localRepo;
  final BaseEmployeesRepo _remoteRepo;

  @override
  Future<void> getListEmployeesServ(
    RequestCallbackObserver<GetAllEmployeesRes, EmployeesListParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getListEmployeesApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        if (requestInfo.baseRequestBackType is PaginationInfo) {
          return (requestInfo.baseRequestBackType
                  as PaginationInfo<GetAllEmployeesRes>)
              .oldDataToCombine;
        }
        final result =
            await _localRepo.getListEmployeesApi(requestInfo.parameter);
        return result.fold((_) => null, (data) => data);
      },
      combinePagination: (oldData, newData) {
        return newData.copyWith(
          data: [...oldData.data, ...newData.data],
        );
      },
    );
  }

  @override
  Future<void> addEditEmployeeServ(
    RequestCallbackObserver<CreateEmployeeRes, CreateEmployeeReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => requestInfo.parameter?.employee_id == null
          ? _remoteRepo.createEmployeeApi(requestInfo.parameter, cancelToken: token)
          : _remoteRepo.updateEmployeeApi(requestInfo.parameter, cancelToken: token),
    );
  }

  @override
  Future<void> deleteEmployeeServ(
    RequestCallbackObserver<DeleteShiftRes, DeleteEmployeeReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.deleteEmployeeApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }

  @override
  Future<void> getSupervisorsServ(
    RequestCallbackObserver<GetSupervisorsList, NoParameter> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getSupervisorsApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        final result = await _localRepo.getSupervisorsApi(requestInfo.parameter);
        return result.fold((_) => null, (data) => data);
      },
    );
  }
}
