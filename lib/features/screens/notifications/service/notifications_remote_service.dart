import 'package:newf/core/constants/app_typedef.dart';
import 'package:newf/core/base/base_service.dart';
import 'package:newf/core/constants/app_constant.dart';
import 'package:newf/core/shared/methods/no_parameter.dart';
import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/features/screens/notifications/data/model/get_notifications_res/get_notifications_res.dart';
import 'package:newf/features/screens/notifications/data/model/notifications_list_param.dart';
import 'package:newf/features/screens/notifications/data/model/pagination.dart';
import 'package:newf/features/screens/notifications/data/repo/base_notifications_repo.dart';
import 'package:newf/features/screens/notifications/service/base_notifications_service.dart';

import 'package:newf/features/screens/notifications/data/model/send_notification_req_param.dart';
import 'package:newf/features/screens/notifications/data/model/send_notification_res.dart';
import '../data/model/send_fcm_parameter.dart';

/// Concrete implementation of [BaseNotificationsService].
/// Depends on [BaseNotificationsRepo] (abstraction), not on the remote repo directly.
class NotificationsRemoteService implements BaseNotificationsService {
  NotificationsRemoteService(this._remoteRepo, this._localRepo);

  final BaseNotificationsRepo _remoteRepo;
  final BaseLocalRepo _localRepo;

  @override
  Future<void> getNotificationServ(
    RequestCallbackObserver<GetNotificationsRes, NotificationsListParam> requestInfo,
  ) {
    const cacheKey = AppConstant.getNotificationKeyCash;
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.getNotificationApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        if (requestInfo.baseRequestBackType is PaginationInfo) {
          return (requestInfo.baseRequestBackType
                  as PaginationInfo<GetNotificationsRes>)
              .oldDataToCombine;
        }
        final tuple = await _localRepo.readData(cacheKey);
        if (tuple?.$1['pr'] == _localRepo.primarySessionId&& tuple?.$1['sec'] == _localRepo.secSessionId) {
          return GetNotificationsRes.fromJson(tuple!.$2);
        }
        return null;
      },
      saveLocal: (old, newData) async {
        if (newData != null &&
            requestInfo.baseRequestBackType is! PaginationInfo) {
          await _localRepo.saveData(cacheKey, savedData: newData.toJson());
        }
      },
      clearLocal: () => _localRepo.clearDataToKey(cacheKey),
      combinePagination: (oldData, newData) {
        return newData.copyWith(
          notifications: newData.notifications.copyWith(
            data: [...oldData.notifications.data, ...newData.notifications.data],
          ),
        );
      },
    );
  }

  @override
  Future<void> setFcmTokenIntoDBServ(
    RequestCallbackObserver<bool, SendFcmParameter> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.setFcmTokenIntoDBApi(
        requestInfo.parameter,
        cancelToken: token,
      )
    );
  }

  @override
  Future<void> sendNotificationServ(
    RequestCallbackObserver<SendNotificationRes, SendNotificationReqParam> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.sendNotificationApi(
        requestInfo.parameter,
        cancelToken: token,
      ),
    );
  }
}
