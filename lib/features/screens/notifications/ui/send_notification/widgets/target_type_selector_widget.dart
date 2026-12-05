part of '../send_notification_screen.dart';

/// Selector for notification `target_type` (`all`, `branch`, `shift`, `user`).
class TargetTypeSelectorWidget extends StatelessWidget {
  const TargetTypeSelectorWidget({
    super.key,
    required this.selectedNotifier,
    this.field,
  });

  final ValueNotifier<List<int>> selectedNotifier;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?)? field;

  static List<UIApiKeys<String>> get options => [
    UIApiKeys('all'.tr(), 'all'),
    UIApiKeys('branch'.tr(), 'branch'),
    UIApiKeys('shift'.tr(), 'shift'),
    UIApiKeys('employee'.tr(), 'user'),
  ];

  @override
  Widget build(BuildContext context) {
    return BottomSheetSelector(
      listChoices: options,
      selectedNotifier: selectedNotifier,
      isMultiSelect: false,
      title: 'target_type'.tr(),
      field: field,
    );
  }
}
