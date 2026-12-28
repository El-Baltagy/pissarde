import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/print.dart';
import 'package:newf/features/screens/employees/data/model/employees/1-create_employee_req_param.dart';
import 'package:newf/features/screens/employees/data/model/employees/3-delete_employee_req_param.dart';
import 'package:newf/features/screens/employees/data/model/employees/create_employee_res/create_employee_res.dart';
import 'package:newf/features/screens/employees/data/model/employees/get_all_employees_res/get_all_employees_res.dart';
import 'package:newf/features/screens/employees/data/model/get_supervisors_list/get_supervisors_list.dart';
import 'package:newf/features/screens/employees/data/model/list_employees_param.dart';
import 'package:newf/features/screens/employees/data/repo/base_employees_repo.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';

/// Concrete local implementation of [BaseEmployeesRepo].
class EmployeesLocalRepo implements BaseEmployeesRepo {
  final BaseLocalRepo _localRepo;
  EmployeesLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, CreateEmployeeRes>> createEmployeeApi(
    CreateEmployeeReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, GetAllEmployeesRes>> getListEmployeesApi(
    EmployeesListParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getListEmployeesKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId) {
      return Right(GetAllEmployeesRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, DeleteShiftRes>> deleteEmployeeApi(
    DeleteEmployeeReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, CreateEmployeeRes>> updateEmployeeApi(
    CreateEmployeeReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, GetSupervisorsList>> getSupervisorsApi(
    NoParameter? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getSupervisorsKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId) {
      return Right(GetSupervisorsList.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }
}
