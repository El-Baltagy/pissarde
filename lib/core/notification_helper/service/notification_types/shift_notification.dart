import 'package:auto_route/auto_route.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/notification_helper/service/alert_notification_mixin.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';

/// Strategy for shift-related notifications (`shift`, `shift_id`).
class ShiftNotification extends NotificationBase with NotificationAlertMixin {
  ShiftNotification();

  @override
  String get type => 'shift';

  @override
  bool matches(String type, Map<String, dynamic> data) =>
      type.contains('shift') || data.containsKey('shift_id');

  // @override
  // List<PageRouteInfo> buildNavigationStack(Map<String, dynamic> data) => [
  //       MainNavigationRoute(
  //         args: const MainNavigationRouteArgs(initialIndex: 1),
  //       ),
  //     ];
}
