part of 'notifications_cubit.dart';

@immutable
abstract class NotificationsState {}

class NotificationsLoaded extends NotificationsState {

  NotificationsLoaded({
    this.sendNotificationState,
    this.setFcmTokenIntoDBState,
    this.getNotificationState,
     this.allWorkersEmit,
    this.refreshOrInit,
   });
  final BaseEmit? allWorkersEmit , getNotificationState, setFcmTokenIntoDBState, sendNotificationState;
  final NotificationsState? refreshOrInit;

  NotificationsLoaded copyWith({
    BaseEmit? sendNotificationState,
    BaseEmit? setFcmTokenIntoDBState,
    BaseEmit? getNotificationState,
    BaseEmit? allWorkersEmit, 
    NotificationsState? refreshOrInit,
  }) {
    return NotificationsLoaded(
      sendNotificationState: sendNotificationState ?? this.sendNotificationState,
      setFcmTokenIntoDBState: setFcmTokenIntoDBState ?? this.setFcmTokenIntoDBState,
      getNotificationState: getNotificationState ?? this.getNotificationState,
      refreshOrInit: refreshOrInit ?? this.refreshOrInit,
       allWorkersEmit: allWorkersEmit ?? this.allWorkersEmit,
     );
  }
}

 
