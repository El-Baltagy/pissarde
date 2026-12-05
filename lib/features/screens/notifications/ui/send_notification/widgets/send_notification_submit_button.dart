part of '../send_notification_screen.dart';

/// Submit button for sending a notification, observing [NotificationsCubit].
class SendNotificationSubmitButton extends StatelessWidget {
  const SendNotificationSubmitButton({super.key, required this.onPress});

  final Future<void> Function() onPress;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<NotificationsCubit, NotificationsState, BaseEmit?>(
      selector: (state) =>
          state is NotificationsLoaded ? state.sendNotificationState : null,
      builder: (context, sendState) {
        final isLoading = sendState is Loading;
        return Container(
          margin: const EdgeInsets.only(top: AppSizes.s16),
          width: double.infinity,
          height: AppSizes.s48,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPress,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.theme.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.s8),
              ),
            ),
            child: isLoading
                ? CircularProgressIndicator(
                    color: context.theme.scaffoldBackgroundColor,
                  )
                : Text(
                    'send'.tr(),
                    style: AppTextStyles.font16SemiBold.copyWith(
                      color: context.theme.scaffoldBackgroundColor,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
