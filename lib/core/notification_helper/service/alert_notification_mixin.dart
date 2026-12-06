import 'dart:developer' as dev;
import 'package:auto_route/auto_route.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:newf/core/app/app.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/notification_helper/local_notification_service.dart';
import 'package:newf/core/notification_helper/service/base_notification_type.dart';
import 'package:newf/features/screens/notifications/controller/notifications_cubit.dart';
import 'package:newf/main.dart';

/// Shared behavior mixin providing local alert presentation, foreground cubit
/// refresh, and stack-clearing navigation using each [NotificationBase]'s own
/// [buildNavigationStack].
mixin NotificationAlertMixin on NotificationBase {
  @override
  List<PageRouteInfo> buildNavigationStack(Map<String, dynamic> data) => [
        MainNavigationRoute(
          args: const MainNavigationRouteArgs(initialIndex: 1),
        ),
      ];

  @override
  Future<void> handleNotificationAlert(RemoteMessage message) =>
      sendNotificationAlert(message);

  @override
  Future<void> handleAppUpdate(Map<String, dynamic> data) async {
    try {
      final context = navigatorKey.currentContext;
      if (context != null) {
        NotificationsCubit.get(context: context).getNotificationFunc(Reload());
      }
    } catch (_) {
      // Ignored if cubit is not mounted in the current context tree.
    }
  }

  @override
  void handleNotificationNavigate(Map<String, dynamic> data) {
    final stack = buildNavigationStack(data);
    if (stack.isEmpty) return;

    _navigateWhenMounted(() {
      appRouter.replaceAll(stack, updateExistingRoutes: false);
    });
  }

  Future<void> sendNotificationAlert(RemoteMessage message) async {
    try {
      final Map<String, dynamic> data = message.data;
      final title = message.notification?.title ??
          data['title']?.toString() ??
          'Pissarde';
      final body = message.notification?.body ??
          data['body']?.toString() ??
          data['message']?.toString();

      if ((body == null || body.isEmpty) &&
          message.notification?.title == null &&
          data['title'] == null) {
        dev.log('Notification has neither title nor body, skipping alert.');
        return;
      }

      final int id = int.tryParse(data['id']?.toString() ?? '') ??
          (DateTime.now().millisecondsSinceEpoch ~/ 1000);

      await LocalNotificationService.instance.showNotification(
        id: id,
        title: title,
        body: body ?? '',
        payload: data,
      );
    } catch (e, stack) {
      dev.log('Error in sendNotificationAlert: $e', error: e, stackTrace: stack);
    }
  }

  void _navigateWhenMounted(
    void Function() navigationAction, [
    int attempts = 0,
  ]) {
    if (navigatorKey.currentContext != null) {
      navigationAction();
    } else if (attempts < 20) {
      Future.delayed(const Duration(milliseconds: 250), () {
        _navigateWhenMounted(navigationAction, attempts + 1);
      });
    } else {
      dev.log(
        'Failed to navigate: navigatorKey.currentContext remained null after 20 attempts.',
      );
    }
  }
}
