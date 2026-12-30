part of '../requests_my_requests_tab_widget.dart';

/// Leave type bottom sheet selector for filtering leave requests.
class _MyRequestsLeaveTypeSelector extends StatelessWidget {
  const _MyRequestsLeaveTypeSelector({
    required this.requestsCubit,
    required this.selectedNotifier,
    required this.onChoicesUpdated,
  });

  final RequestsCubit requestsCubit;
  final ValueNotifier<List<int>> selectedNotifier;
  final ValueChanged<List<UIApiKeys<String>>> onChoicesUpdated;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Leave type filter',
      child: BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
        bloc: requestsCubit,
        selector: (state) =>
            state is RequestsLoaded ? state.getLeaveTypesState : null,
        builder: (context, typeState) {
          final types = typeState is Success<GetLeavesTypesRes>
              ? (typeState.data?.leave_types ?? <LeaveTypeItem>[])
              : <LeaveTypeItem>[];
          final isInitialLoading = typeState == null || typeState is Loading;

          final choices = <UIApiKeys<String>>[
            UIApiKeys('all_leave_types'.tr(), 'all'),
            ...types.map(
              (item) => UIApiKeys(
                item.name,
                item.id.toString(),
                secUiTxt: item.is_paid ? null : 'unpaid'.tr(),
              ),
            ),
          ];
          onChoicesUpdated(choices);

          return Skeletonizer(
            enabled: isInitialLoading && types.isEmpty,
            child: BottomSheetSelector(
              listChoices: choices,
              selectedNotifier: selectedNotifier,
              isMultiSelect: false,
              isRequired: false,
              title: 'leave_type'.tr(),
            ),
          );
        },
      ),
    );
  }
}
