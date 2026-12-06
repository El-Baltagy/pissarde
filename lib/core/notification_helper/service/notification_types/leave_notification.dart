import 'package:auto_route/auto_route.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/notification_helper/service/alert_notification_mixin.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';

/// Strategy for leave and approval notifications (`leave`, `approval`, `leave_id`).
class LeaveNotification extends NotificationBase with NotificationAlertMixin {
  LeaveNotification();

  @override
  String get type => 'leave';

  @override
  bool matches(String type, Map<String, dynamic> data) =>
      type.contains('leave') ||
      type.contains('approval') ||
      data.containsKey('leave_id');

}
