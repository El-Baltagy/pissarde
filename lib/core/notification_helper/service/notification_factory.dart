import 'dart:convert';
import 'dart:developer' as dev;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';
import 'package:newf/core/notification_helper/service/notification_types/attendance_notification.dart';
import 'package:newf/core/notification_helper/service/notification_types/default_notification.dart';
import 'package:newf/core/notification_helper/service/notification_types/leave_notification.dart';
import 'package:newf/core/notification_helper/service/notification_types/shift_notification.dart';

/// Creational factory and payload facade for resolving [NotificationBase] strategies.
class NotificationFactory {
  NotificationFactory._();
  static final NotificationFactory instance = NotificationFactory._();
  factory NotificationFactory() => instance;

  final List<NotificationBase Function()> _creators = [
    LeaveNotification.new,
    AttendanceNotification.new,
    ShiftNotification.new,
  ];

  /// Resolves the matching [NotificationBase] strategy from a [RemoteMessage].
  NotificationBase fromMessage(RemoteMessage message) => fromData(message.data);

  /// Resolves the matching [NotificationBase] strategy from raw payload [data].
  NotificationBase fromData(Map<String, dynamic> data) {
    final String type =
        (data['type'] ?? data['notification_type'] ?? data['action'] ?? '')
            .toString()
            .toLowerCase();

    for (final create in _creators) {
      final candidate = create();
      if (candidate.matches(type, data)) return candidate;
    }
    return DefaultNotification.instance;
  }

  /// Parses a serialized notification [payload] and delegates navigation.
  void handleNavigationFromPayload(String? payload) {
    if (payload == null || payload.isEmpty) {
      DefaultNotification.instance.handleNotificationNavigate(const {});
      return;
    }

    try {
      final decoded = jsonDecode(payload);
      final Map<String, dynamic> data = decoded is Map<String, dynamic>
          ? decoded
          : {'raw_payload': payload};
      fromData(data).handleNotificationNavigate(data);
    } catch (e, stack) {
      dev.log(
        'Error parsing notification payload: $e',
        error: e,
        stackTrace: stack,
      );
      DefaultNotification.instance.handleNotificationNavigate(const {});
    }
  }
}
