import 'package:newf/core/notification_helper/service/alert_notification_mixin.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';

/// Fallback singleton strategy when no specific notification type matches.
class DefaultNotification extends NotificationBase with NotificationAlertMixin {
  DefaultNotification._();
  static final DefaultNotification instance = DefaultNotification._();
  factory DefaultNotification() => instance;

  @override
  int get targetTabIndex => 1;

  @override
  bool matches(String type, Map<String, dynamic> data) => true;
}
