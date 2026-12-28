import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/1-create_shift_req_param.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/2-delete_shift_req_param.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/creating_shift_res/shift_creating_res.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/delete_shift_res/delete_shift_res.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/get_all_shifts_res/get_all_shifts_res.dart';
import 'package:newf/features/screens/shifts/data/repo/base_shifts_repo.dart';

/// Concrete local implementation of [BaseShiftsRepo].
class ShiftsLocalRepo implements BaseShiftsRepo {
  final BaseLocalRepo _localRepo;
  ShiftsLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, ShiftCreatingRes>> createShiftApi(
    AddEditShiftReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, GetAllShiftsRes>> getListShiftsApi(
    NoParameters? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getListShiftsKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId) {
      return Right(GetAllShiftsRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, DeleteShiftRes>> deleteShiftApi(
    DeleteShiftReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, ShiftCreatingRes>> updateShiftApi(
    AddEditShiftReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }
}
