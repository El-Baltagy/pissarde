part of '../send_notification_screen.dart';

/// Employee selector powered by [EmployeesCubit] using [BottomSheetSelector].
class NotificationEmployeeSelector extends StatelessWidget {
  const NotificationEmployeeSelector({
    super.key,
    required this.selectedNotifier,
    this.field,
  });

  final ValueNotifier<List<int>> selectedNotifier;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?)? field;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<EmployeesCubit, EmployeesState, BaseEmit?>(
      selector: (state) =>
          state is EmployeesLoaded ? state.getListEmployeesState : null,
      builder: (context, state) {
        final isLoading = state is! Success<GetAllEmployeesRes>;
        final employees = state is Success<GetAllEmployeesRes>
            ? state.data?.data ?? []
            : <DataItemEmployee>[];
        final list = List<UIApiKeys<String>>.generate(
          employees.length,
          (i) => UIApiKeys(
            employees[i].name,
            employees[i].id.toString(),
            secUiTxt: employees[i].employee_code,
          ),
        );

        return Skeletonizer(
          enabled: isLoading,
          child: BottomSheetSelector(
            listChoices: list,
            selectedNotifier: selectedNotifier,
            isMultiSelect: false,
            title: 'employee'.tr(),
            field: field,
          ),
        );
      },
    );
  }
}
