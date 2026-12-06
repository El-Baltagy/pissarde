import 'package:firebase_messaging/firebase_messaging.dart';

/// Pure strategy contract for handling a notification's alert, in-app update,
/// and navigation.
abstract class NotificationBase {
  int get targetTabIndex;

  bool matches(String type, Map<String, dynamic> data);

  Future<void> handleNotificationAlert(RemoteMessage message);

  Future<void> handleAppUpdate(Map<String, dynamic> data);

  void handleNotificationNavigate(Map<String, dynamic> data);
}
