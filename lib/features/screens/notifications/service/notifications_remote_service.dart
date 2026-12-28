import 'package:newf/core/base/base_service.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/features/screens/notifications/data/model/get_notifications_res/get_notifications_res.dart';
import 'package:newf/features/screens/notifications/data/model/notifications_list_param.dart';
import 'package:newf/features/screens/notifications/data/repo/base_notifications_repo.dart';
import 'package:newf/features/screens/notifications/service/base_notifications_service.dart';

import 'package:newf/features/screens/notifications/data/model/send_notification_req_param.dart';
import 'package:newf/features/screens/notifications/data/model/send_notification_res.dart';
import '../data/model/send_fcm_parameter.dart';

/// Concrete implementation of [BaseNotificationsService].
/// Depends on [BaseNotificationsRepo] (abstraction) for both local and remote repos.
class NotificationsRemoteService implements BaseNotificationsService {
  NotificationsRemoteService(this._localRepo, this._remoteRepo);

  final BaseNotificationsRepo _localRepo;
  final BaseNotificationsRepo _remoteRepo;

  @override
  Future<void> getNotificationServ(
    RequestCallbackObserver<GetNotificationsRes, NotificationsListParam> requestInfo,
  ) {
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
        final result =
            await _localRepo.getNotificationApi(requestInfo.parameter);
        return result.fold((_) => null, (data) => data);
      },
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
