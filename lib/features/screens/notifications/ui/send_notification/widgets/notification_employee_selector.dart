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
        GetAllEmployeesRes? data;
        if (state is Success<GetAllEmployeesRes>) {
          data = state.data;
        } else if (state is Loading<GetAllEmployeesRes>) {
          data = state.item;
        }

        final isInitialLoading = data == null;
        final isLoadingMore = data != null && state is Loading<GetAllEmployeesRes>;
        final employees = data?.data ?? <DataItemEmployee>[];
        final pagination = data?.pagination;
        final hasMore =
            pagination != null && pagination.current_page < pagination.last_page;

        final list = List<UIApiKeys<String>>.generate(
          employees.length,
          (i) => UIApiKeys(
            employees[i].name,
            employees[i].id.toString(),
            secUiTxt: employees[i].employee_code,
          ),
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Skeletonizer(
              enabled: isInitialLoading,
              child: BottomSheetSelector(
                listChoices: list,
                selectedNotifier: selectedNotifier,
                isMultiSelect: false,
                title: 'employee'.tr(),
                field: field,
              ),
            ),
            if (hasMore)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: GestureDetector(
                  onTap: isLoadingMore
                      ? null
                      : () {
                          context.read<EmployeesCubit>().getListEmployeesFunc(
                                pagination.toGetPaginationInfo(data),
                                parameter: EmployeesListParam(
                                  page: pagination.current_page,
                                ),
                              );
                        },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isLoadingMore) ...[
                          SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: context.theme.primaryColor,
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          'load_more_data'.tr(),
                          style: AppTextStyles.font12Medium.copyWith(
                            color: context.theme.primaryColor,
                            decoration: TextDecoration.underline,
                            decorationColor: context.theme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
