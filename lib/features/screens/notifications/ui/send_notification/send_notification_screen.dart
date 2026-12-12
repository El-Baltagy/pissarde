import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/extension/form_auto_scroll.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/shared/widgets/text_inputs/name_text_input_data.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/branches/controller/branches_cubit.dart';
import 'package:newf/features/screens/branches/data/model/branches/get_branches_list/branches_list.dart'
    as branches_model;
import 'package:newf/features/screens/employees/controller/employees_cubit.dart';
import 'package:newf/features/screens/employees/data/model/employees/get_all_employees_res/get_all_employees_res.dart'
    as employees_model;
import 'package:newf/features/screens/employees/data/model/list_employees_param.dart';
import 'package:newf/features/screens/employees/data/model/pagination.dart';
import 'package:newf/features/screens/employees/ui/AddEditEmloyee/widgets/BottomSheetSelector.dart';
import 'package:newf/features/screens/notifications/controller/notifications_cubit.dart';
import 'package:newf/features/screens/notifications/data/model/send_notification_req_param.dart';
import 'package:newf/features/screens/notifications/data/model/send_notification_res.dart';
import 'package:newf/features/screens/shifts/controller/shifts_cubit.dart';
import 'package:newf/features/screens/shifts/data/model/shifts/get_all_shifts_res/get_all_shifts_res.dart';
import 'package:newf/features/screens/shifts/ui/AddEditShift/widgets/title_with_input.dart';
import 'package:skeletonizer/skeletonizer.dart';

part 'send_notification_base_state.dart';
part 'widgets/notification_branch_selector.dart';
part 'widgets/notification_employee_selector.dart';
part 'widgets/notification_shift_selector.dart';
part 'widgets/send_notification_submit_button.dart';
part 'widgets/target_type_selector_widget.dart';

@RoutePage()
class SendNotificationPage extends StatefulWidget implements AutoRouteWrapper {
  const SendNotificationPage({super.key, required this.args});

  final SendNotificationRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NotificationsCubit>(
          lazy: false,
          create: (context) => AppLocator()()(),
        ),
        BlocProvider<BranchesCubit>(create: (context) => AppLocator()()()),
        BlocProvider<ShiftsCubit>(create: (context) => AppLocator()()()),
        BlocProvider<EmployeesCubit>(create: (context) => AppLocator()()()),
      ],
      child: this,
    );
  }

  @override
  State<SendNotificationPage> createState() => _SendNotificationPageState();
}

class _SendNotificationPageState extends SendNotificationPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationsCubit, NotificationsState>(
      listenWhen: (previous, current) =>
          previous is NotificationsLoaded &&
          current is NotificationsLoaded &&
          previous.sendNotificationState != current.sendNotificationState,
      listener: sendNotificationListener,
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        appBar: CustomAppBar(title: 'send_notification'.tr()),
        body: Semantics(
          label: 'Send Notification Form',
          child: SafeArea(
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppPadding.p16),
                child: Column(
                  spacing: AppSizes.s20,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TargetTypeSelectorWidget(
                      selectedNotifier: selectedTargetTypeNotifier,
                      field: listFields[0],
                    ),
                    ValueListenableBuilder<List<int>>(
                      valueListenable: selectedTargetTypeNotifier,
                      builder: (context, _, _) {
                        return switch (currentTargetType) {
                          'branch' => NotificationBranchSelector(
                            selectedNotifier: selectedBranchNotifier,
                            field: listFields[1],
                          ),
                          'shift' => NotificationShiftSelector(
                            selectedNotifier: selectedShiftNotifier,
                            field: listFields[2],
                          ),
                          'user' => NotificationEmployeeSelector(
                            selectedNotifier: selectedEmployeeNotifier,
                            field: listFields[3],
                          ),
                          _ => const SizedBox.shrink(),
                        };
                      },
                    ),
                    TitleWithInputField(
                      'notification_title'.tr(),
                      NameInputData(
                        isLabel: false,
                        widgetPrefix: const SizedBox.shrink(),
                        field: listFields[4],
                        labelText: 'notification_title'.tr(),
                        controller: titleController,
                      ),
                    ),
                    TitleWithInputField(
                      'notification_body'.tr(),
                      NameInputData(
                        isLabel: false,
                        widgetPrefix: const SizedBox.shrink(),
                        field: listFields[5],
                        labelText: 'notification_body'.tr(),
                        controller: bodyController,
                        maxLines: 4,
                      ),
                    ),
                    SendNotificationSubmitButton(onPress: sendNotification),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
