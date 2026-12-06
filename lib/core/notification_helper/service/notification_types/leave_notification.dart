import 'package:newf/core/notification_helper/service/alert_notification_mixin.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';

/// Strategy for leave and approval notifications (`leave`, `approval`, `leave_id`).
class LeaveNotification extends NotificationBase with NotificationAlertMixin {
  LeaveNotification();

  @override
  int get targetTabIndex => 1;

  @override
  bool matches(String type, Map<String, dynamic> data) =>
      type.contains('leave') ||
      type.contains('approval') ||
      data.containsKey('leave_id');
}
