import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/employees/controller/employees_cubit.dart';
import 'package:newf/features/screens/requests/controller/requests_cubit.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_types_res/get_leaves_types_res.dart';
import 'package:newf/features/screens/requests/data/model/leave_balances_req_param.dart';
import 'package:newf/features/screens/requests/data/model/my_leave_requests_req_param.dart';
import 'package:newf/features/screens/requests/ui/requests/leave_balances/leave_balance_list_widget.dart';
import 'package:newf/features/screens/requests/ui/requests/my_requests/requests_my_requests_tab_widget.dart';

part 'requests_base_state.dart';
part 'my_requests/widgets/requests_fab.dart';
part 'leave_balances/requests_leave_balance_tab.dart';

@RoutePage()
class RequestsPage extends StatefulWidget implements AutoRouteWrapper {
  const RequestsPage({super.key, required this.args});
  final RequestsRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RequestsCubit>(
          create: (context) => AppLocator()()(),
        ),
        if (StorageHelper.isAdminOrHrOrSupervisor)
          BlocProvider<EmployeesCubit>(
            create: (context) => AppLocator()()(),
          ),
      ],
      child: this,
    );
  }

  @override
  State<RequestsPage> createState() => _RequestsPageState();
}

class _RequestsPageState extends RequestsPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<RequestsCubit, RequestsState>(
      listener: _listener,
      child: Scaffold(
        backgroundColor: AppColors.lightSurface,
        appBar: CustomAppBar(
          title: 'nav_requests'.tr(),
          actions: [
            if (StorageHelper.isAdminOrHrOrSupervisor)
              IconButton(
                icon: const Icon(
                  Icons.pending_actions_outlined,
                  color: AppColors.roleSwitchSelectedBg,
                ),
                tooltip: 'pending_approvals'.tr(),
                onPressed: () => context.push(
                  PendingApprovalsRoute(
                    args: PendingApprovalsRouteArgs(requestsCubit: requestsCubit),
                  ),
                ),
              ),
          ],
          bottom: TabBar(
            controller: tabController,
            labelColor: AppColors.roleSwitchSelectedBg,
            unselectedLabelColor: context.theme.scaffoldBackgroundColor.withOpacity(0.8),
            indicatorColor: AppColors.roleSwitchSelectedBg,
            labelStyle: AppTextStyles.font14Bold,
            unselectedLabelStyle: AppTextStyles.font14Regular,
            tabs: [
              Tab(text: 'my_leave_requests'.tr()),
              Tab(text: 'leave_balance'.tr()),
            ],
          ),
        ),
        floatingActionButton:
            BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
          selector: (state) =>
              state is RequestsLoaded ? state.getLeaveTypesState : null,
          builder: (context, typeState) => _RequestsFab(
            typeState: typeState,
            requestsCubit: requestsCubit,
            onRequestCreated: () {
              _loadMyRequests(Reload());
              _loadLeaveBalances(Reload());
            },
          ),
        ),
        body: SafeArea(
          child: Semantics(
            label: 'Requests and leave balances',
            child: TabBarView(
              controller: tabController,
              children: [
                RequestsMyRequestsTabWidget(
                  refreshController: myRequestsRefreshController,
                  requestsCubit: requestsCubit,
                  onRefresh: () => _loadMyRequests(Reload()),
                  onFilterChanged: (param) => myRequestsFilter = param,
                ),
                _RequestsLeaveBalanceTab(
                  refreshController: leaveBalancesRefreshController,
                  onRefresh: onRefreshLeaveBalances,
                  selectedYear: selectedBalanceYear,
                  fromMonth: fromBalanceMonth,
                  toMonth: toBalanceMonth,
                  onYearChanged: onBalanceYearChanged,
                  onFromMonthChanged: onBalanceFromMonthChanged,
                  onToMonthChanged: onBalanceToMonthChanged,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
