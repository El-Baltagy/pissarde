part of '../requests_my_requests_tab_widget.dart';

/// Employee bottom sheet selector powered by [EmployeesCubit], matching
/// `NotificationEmployeeSelector` in `send_notification_screen.dart`.
class _MyRequestsEmployeeSelector extends StatelessWidget {
  const _MyRequestsEmployeeSelector({
    required this.employeesCubit,
    required this.selectedNotifier,
    required this.onChoicesUpdated,
  });

  final EmployeesCubit employeesCubit;
  final ValueNotifier<List<int>> selectedNotifier;
  final ValueChanged<List<UIApiKeys<String>>> onChoicesUpdated;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Employee filter',
      child: BlocSelector<EmployeesCubit, EmployeesState, BaseEmit?>(
        bloc: employeesCubit,
        selector: (state) =>
            state is EmployeesLoaded ? state.getListEmployeesState : null,
        builder: (context, state) {
          employees_model.GetAllEmployeesRes? data;
          if (state is Success<employees_model.GetAllEmployeesRes>) {
            data = state.data;
          } else if (state is Loading<employees_model.GetAllEmployeesRes>) {
            data = state.item;
          }

          final isInitialLoading = data == null;
          final isLoadingMore = data != null &&
              state is Loading<employees_model.GetAllEmployeesRes>;
          final employees = data?.data ?? const [];
          final pagination = data?.pagination;
          final hasMore = pagination != null &&
              pagination.current_page < pagination.last_page;

          final currentUser = StorageHelper.userData;
          final showMyLeavesChoice =
              StorageHelper.isHrOrSupervisor && currentUser != null;

          final choices = <UIApiKeys<String>>[
            UIApiKeys('all_employees'.tr(), 'all'),
            if (showMyLeavesChoice)
              UIApiKeys('my_leaves'.tr(), currentUser.id.toString()),

            ...employees.where((e) =>
            e.role.value!='admin'&&e.id.toString()!= currentUser?.id.toString()   ).map( (e) => UIApiKeys(
                e.name,
                e.id.toString(),
                secUiTxt: e.employee_code,
              ),
            ),
          ];
          onChoicesUpdated(choices);

          return Skeletonizer(
            enabled: isInitialLoading,
            child: BottomSheetSelector(
              listChoices: choices,
              selectedNotifier: selectedNotifier,
              isMultiSelect: false,
              isRequired: false,
              title: 'employee'.tr(),
              footerBuilder: hasMore
                  ? (sheetContext) => Padding(
                        padding: const EdgeInsets.only(top: AppPadding.p12),
                        child: GestureDetector(
                          onTap: isLoadingMore
                              ? null
                              : () {
                                  employeesCubit.getListEmployeesFunc(
                                    pagination.toGetPaginationInfo(data),
                                    parameter: EmployeesListParam(
                                      page: pagination.current_page,
                                    ),
                                  );
                                },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isLoadingMore) ...[
                                SizedBox(
                                  width: AppSizes.s12,
                                  height: AppSizes.s12,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: sheetContext.theme.primaryColor,
                                  ),
                                ),
                                const SizedBox(width: AppSizes.s6),
                              ],
                              Text(
                                'load_more_data'.tr(),
                                style: AppTextStyles.font12Medium.copyWith(
                                  color: sheetContext.theme.primaryColor,
                                  decoration: TextDecoration.underline,
                                  decorationColor:
                                      sheetContext.theme.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                  : null,
            ),
          );
        },
      ),
    );
  }
}
