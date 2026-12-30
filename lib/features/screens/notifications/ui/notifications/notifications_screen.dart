import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/features/screens/notifications/controller/notifications_cubit.dart';
import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/notifications/data/model/get_notifications_res/get_notifications_res.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/main.dart';
import 'package:newf/core/extension/double.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:newf/features/screens/notifications/data/model/pagination.dart';
import 'package:newf/features/screens/notifications/data/model/notifications_list_param.dart';
part 'notifications_base_state.dart';
part 'widgets/notification_card_widget.dart';
part 'widgets/notification_detail_bottom_sheet.dart';
part 'widgets/notifications_empty_widget.dart';
part 'widgets/notifications_error_widget.dart';
part 'widgets/notifications_filter_chips_widget.dart';
part 'widgets/notifications_list_widget.dart';
part 'widgets/notifications_loading_widget.dart';
part 'widgets/notifications_summary_header_widget.dart';


@RoutePage()
class NotificationsPage extends StatefulWidget implements AutoRouteWrapper {
  const NotificationsPage({super.key, required this.args});
  final NotificationsRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider<NotificationsCubit>(create: (context) => AppLocator()()(), child: this);

  }

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends NotificationsPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationsCubit, NotificationsState>(
      listener: (context, state) {
        if (state is NotificationsLoaded && state.getNotificationState is ErrorState) {
          final error = state.getNotificationState as ErrorState;
          context.showToast(error.failure.message, isSuccess: false);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.lightSurface,
        appBar: CustomAppBar(
          title: 'notifications_title'.tr(),
          actions: [

          ],
        ),
        body: Semantics(
          label: 'Notifications screen list',
          child: SafeArea(
            child: BlocSelector<NotificationsCubit, NotificationsState, BaseEmit?>(
              selector: (state) =>
                  state is NotificationsLoaded ? state.getNotificationState : null,
              builder: (context, emit) {
                return NotificationsListWidget(
                  emit: emit,
                    notificationsCubit: notificationsCubit ,
                    onRefresh: () =>  notificationsCubit.getNotificationFunc(Reload()),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
