import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_balance_res/get_leaves_balance_res.dart';
import 'package:newf/features/screens/requests/ui/requests/widgets/leave_balance_card_widget.dart';
import 'package:newf/features/screens/requests/ui/requests/widgets/leave_balance_filter_widget.dart';

/// Displays the month/year filter and pull-to-refresh list of leave balances.
class LeaveBalanceListWidget extends StatelessWidget {
  const LeaveBalanceListWidget({
    super.key,
    required this.emit,
    required this.refreshController,
    required this.onRefresh,
    required this.selectedYear,
    required this.fromMonth,
    required this.toMonth,
    required this.onYearChanged,
    required this.onFromMonthChanged,
    required this.onToMonthChanged,
  });

  final BaseEmit? emit;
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
    return Column(
      children: [
        LeaveBalanceFilterWidget(
          selectedYear: selectedYear,
          fromMonth: fromMonth,
          toMonth: toMonth,
          onYearChanged: onYearChanged,
          onFromMonthChanged: onFromMonthChanged,
          onToMonthChanged: onToMonthChanged,
        ),
        Expanded(
          child: SmartRefresher(
            controller: refreshController,
            onRefresh: onRefresh,
            enablePullUp: false,
            child: _buildScrollableBody(),
          ),
        ),
      ],
    );
  }

  /// Returns a direct scrollable child for [SmartRefresher] across all states.
  Widget _buildScrollableBody() {
    if (emit == null || emit is Loading) {
      return _scrollableCenter(
        const CircularProgressIndicator(),
      );
    }
    if (emit is ErrorState) {
      final err = emit as ErrorState;
      return _scrollableCenter(
        Padding(
          padding: const EdgeInsets.all(AppPadding.p16),
          child: Text(
            err.failure.message,
            style: AppTextStyles.font14Regular.copyWith(
              color: AppColors.primaryActionRed,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    if (emit is Success) {
      final data = (emit as Success).data;
      if (data is GetLeavesBalanceRes) {
        final list = data.balances;
        if (list.isEmpty) {
          return _scrollableCenter(
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: AppSizes.s12,
              children: [
                const Icon(
                  Icons.account_balance_wallet_outlined,
                  size: AppSizes.s60,
                  color: AppColors.contractorGreyText,
                ),
                Text(
                  'no_leave_balances'.tr(),
                  style: AppTextStyles.font14Regular.copyWith(
                    color: AppColors.contractorGreyText,
                  ),
                ),
              ],
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(AppPadding.p16),
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: AppSizes.s12),
          itemBuilder: (_, index) => LeaveBalanceCardWidget(item: list[index]),
        );
      }
    }
    return _scrollableCenter(const SizedBox.shrink());
  }

  /// Wraps non-list states in a scrollable container so pull-to-refresh stays active.
  Widget _scrollableCenter(Widget child) {
    return LayoutBuilder(
      builder: (_, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}
