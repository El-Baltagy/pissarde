import 'package:auto_route/auto_route.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/notification_helper/service/alert_notification_mixin.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';

/// Fallback singleton strategy when no specific notification type matches.
class DefaultNotification extends NotificationBase with NotificationAlertMixin {
  DefaultNotification._();
  static final DefaultNotification instance = DefaultNotification._();
  factory DefaultNotification() => instance;

  @override
  String get type => 'default';

  @override
  bool matches(String type, Map<String, dynamic> data) => true;


}
