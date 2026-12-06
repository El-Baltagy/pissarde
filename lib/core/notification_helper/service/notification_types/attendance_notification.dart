import 'package:auto_route/auto_route.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/notification_helper/service/alert_notification_mixin.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';

/// Strategy for attendance-related notifications (`attendance`, `check_in`, `check_out`).
class AttendanceNotification extends NotificationBase with NotificationAlertMixin {
  AttendanceNotification();

  @override
  String get type => 'attendance';

  @override
  bool matches(String type, Map<String, dynamic> data) =>
      type.contains('attendance') ||
      type.contains('check_in') ||
      type.contains('check_out');

}
