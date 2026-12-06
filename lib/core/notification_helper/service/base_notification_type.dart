import 'package:auto_route/auto_route.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

/// Pure strategy contract for handling a notification's type matching, alert,
/// in-app update, and navigation stack.
abstract class NotificationBase {
  /// Canonical identifier for this notification type.
  String get type;

  /// Returns `true` if this handler should process the incoming payload.
  bool matches(String type, Map<String, dynamic> data);

  /// Builds the route stack to redirect to when the user taps this notification.
  List<PageRouteInfo> buildNavigationStack(Map<String, dynamic> data);

  Future<void> handleNotificationAlert(RemoteMessage message);

  Future<void> handleAppUpdate(Map<String, dynamic> data);

  void handleNotificationNavigate(Map<String, dynamic> data);
}
