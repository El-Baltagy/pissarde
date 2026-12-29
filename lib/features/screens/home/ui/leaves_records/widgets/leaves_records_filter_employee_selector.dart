part of '../leaves_records_filter_screen.dart';

/// Paginated employee bottom-sheet selector powered by [EmployeesCubit] and [BottomSheetSelector].
class _LeavesRecordsFilterEmployeeSelector extends StatefulWidget {
  const _LeavesRecordsFilterEmployeeSelector({
    required this.selectedNotifier,
    required this.selectedId,
    required this.onSelected,
  });

  final ValueNotifier<List<int>> selectedNotifier;
  final int? selectedId;
  final void Function(int? id, String? name) onSelected;

  @override
  State<_LeavesRecordsFilterEmployeeSelector> createState() =>
      _LeavesRecordsFilterEmployeeSelectorState();
}

class _LeavesRecordsFilterEmployeeSelectorState
    extends State<_LeavesRecordsFilterEmployeeSelector> {
  List<emp_model.DataItem> _items = const [];

  @override
  void initState() {
    super.initState();
    widget.selectedNotifier.addListener(_onSelectionChanged);
  }

  @override
  void didUpdateWidget(
    covariant _LeavesRecordsFilterEmployeeSelector oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedNotifier != widget.selectedNotifier) {
      oldWidget.selectedNotifier.removeListener(_onSelectionChanged);
      widget.selectedNotifier.addListener(_onSelectionChanged);
    }
  }

  @override
  void dispose() {
    widget.selectedNotifier.removeListener(_onSelectionChanged);
    super.dispose();
  }

  void _onSelectionChanged() {
    final values = widget.selectedNotifier.value;
    if (values.isEmpty) return;
    final idx = values.first;
    if (idx <= 0 || idx > _items.length) {
      widget.onSelected(null, null);
    } else {
      final item = _items[idx - 1];
      widget.onSelected(item.id, item.name);
    }
  }

  void _syncInitialSelection(List<emp_model.DataItem> items) {
    if (widget.selectedId == null || widget.selectedNotifier.value.isNotEmpty) {
      return;
    }
    final matchIndex = items.indexWhere((e) => e.id == widget.selectedId);
    if (matchIndex == -1) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.selectedNotifier.value.isNotEmpty) return;
      widget.selectedNotifier.value = [matchIndex + 1];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Employee Filter Selector',
      child: BlocSelector<EmployeesCubit, EmployeesState, BaseEmit?>(
        selector: (state) =>
            state is EmployeesLoaded ? state.getListEmployeesState : null,
        builder: (context, state) {
          emp_model.GetAllEmployeesRes? data;
          if (state is Success<emp_model.GetAllEmployeesRes>) {
            data = state.data;
          } else if (state is Loading<emp_model.GetAllEmployeesRes>) {
            data = state.item;
          }

          final isInitialLoading = data == null;
          final isLoadingMore =
              data != null && state is Loading<emp_model.GetAllEmployeesRes>;
          final employees = data?.data ?? <emp_model.DataItem>[];
          final pagination = data?.pagination;
          final hasMore = pagination != null &&
              pagination.current_page < pagination.last_page;

          _items = employees;
          _syncInitialSelection(employees);

          final list = <UIApiKeys<int?>>[
            UIApiKeys('all_employees'.tr(), null),
            ...employees.map(
              (e) => UIApiKeys<int?>(
                e.name,
                e.id,
                secUiTxt: e.employee_code,
              ),
            ),
          ];

          final employeesCubit = context.read<EmployeesCubit>();

          return Skeletonizer(
            enabled: isInitialLoading,
            child: BottomSheetSelector(
              listChoices: list,
              selectedNotifier: widget.selectedNotifier,
              isMultiSelect: false,
              isRequired: false,
              title: 'employee'.tr(),
              footerBuilder: hasMore
                  ? (sheetContext) => Padding(
                        padding: const EdgeInsets.only(top: 12),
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
                                  width: 12,
                                  height: 12,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: sheetContext.theme.primaryColor,
                                  ),
                                ),
                                const SizedBox(width: 6),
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
