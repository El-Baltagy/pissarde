part of '../requests_screen.dart';

/// Leave balance tab section with filter and pull-to-refresh list.
class _RequestsLeaveBalanceTab extends StatelessWidget {
  const _RequestsLeaveBalanceTab({
    required this.refreshController,
    required this.onRefresh,
    required this.selectedYear,
    required this.fromMonth,
    required this.toMonth,
    required this.onYearChanged,
    required this.onFromMonthChanged,
    required this.onToMonthChanged,
  });

  final RefreshController refreshController;
  final Future<void> Function() onRefresh;
  final int? selectedYear;
  final int? fromMonth;
  final int? toMonth;
  final ValueChanged<int> onYearChanged;
  final ValueChanged<int> onFromMonthChanged;
  final ValueChanged<int> onToMonthChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Leave balance',
      child: BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
        selector: (state) =>
            state is RequestsLoaded ? state.getLeaveBalancesState : null,
        builder: (context, emit) => LeaveBalanceListWidget(
          emit: emit,
          refreshController: refreshController,
          onRefresh: onRefresh,
          selectedYear: selectedYear,
          fromMonth: fromMonth,
          toMonth: toMonth,
          onYearChanged: onYearChanged,
          onFromMonthChanged: onFromMonthChanged,
          onToMonthChanged: onToMonthChanged,
        ),
      ),
    );
  }
}
