import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newf/core/api_helper/dio_error_handler.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/features/screens/notifications/data/model/get_notifications_res/get_notifications_res.dart';
import 'package:newf/features/screens/notifications/data/model/notifications_list_param.dart';
import 'package:newf/features/screens/notifications/data/model/send_fcm_parameter.dart';
import 'package:newf/features/screens/notifications/data/model/send_notification_req_param.dart';
import 'package:newf/features/screens/notifications/data/model/send_notification_res.dart';
import 'package:newf/features/screens/notifications/data/repo/base_notifications_repo.dart';

/// Concrete local implementation of [BaseNotificationsRepo].
class NotificationsLocalRepo implements BaseNotificationsRepo {
  final BaseLocalRepo _localRepo;
  NotificationsLocalRepo(this._localRepo);

  @override
  Future<Either<Failure, GetNotificationsRes>> getNotificationApi(
    NotificationsListParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    final tuple = await _localRepo.readData(AppConstant.getNotificationKeyCash);
    if (tuple?.$1['pr'] == _localRepo.primarySessionId &&
        tuple?.$1['sec'] == _localRepo.secSessionId) {
      return Right(GetNotificationsRes.fromJson(tuple!.$2));
    }
    return Left(Failure('No local data found.'));
  }

  @override
  Future<Either<Failure, bool>> setFcmTokenIntoDBApi(
    SendFcmParameter? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }

  @override
  Future<Either<Failure, SendNotificationRes>> sendNotificationApi(
    SendNotificationReqParam? parameter, {
    CancelToken? cancelToken,
  }) async {
    return Left(Failure('Not supported locally.'));
  }
}
