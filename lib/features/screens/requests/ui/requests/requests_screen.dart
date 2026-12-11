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
import 'package:newf/features/screens/requests/controller/requests_cubit.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_types_res/get_leaves_types_res.dart';
import 'package:newf/features/screens/requests/data/model/get_my_leaves_requests_res/get_my_leaves_requests_res.dart';
import 'package:newf/features/screens/requests/data/model/leave_balances_req_param.dart';
import 'package:newf/features/screens/requests/data/model/my_leave_requests_req_param.dart';
import 'package:newf/features/screens/requests/data/model/pagination.dart';
import 'package:newf/features/screens/requests/ui/requests/widgets/leave_balance_list_widget.dart';
import 'package:newf/features/screens/requests/ui/requests/widgets/leave_request_card_widget.dart';

part 'requests_base_state.dart';

@RoutePage()
class RequestsPage extends StatefulWidget implements AutoRouteWrapper {
  const RequestsPage({super.key, required this.args});
  final RequestsRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider<RequestsCubit>(
      create: (context) => AppLocator()()(),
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
          builder: (context, typeState) => _buildFab(context, typeState),
        ),
        body: SafeArea(
          child: Semantics(
            label: 'Requests and leave balances',
            child: TabBarView(
              controller: tabController,
              children:
              [
                _buildMyRequestsTab(),
                _buildLeaveBalanceTab(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the floating action button for submitting a new leave request.
  Widget _buildFab(BuildContext context, BaseEmit? typeState) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.bottomPadding + AppSizes.s120),
      child: FloatingActionButton(
        heroTag: null,
        backgroundColor: context.theme.primaryColor,
        onPressed: () async {
          final types = typeState is Success
              ? (typeState.data as GetLeavesTypesRes).leave_types
              : <LeaveTypeItem>[];
          final res = await context.push(
            AddLeaveRequestRoute(
              args: AddLeaveRequestRouteArgs(
                requestsCubit: requestsCubit,
                leaveTypes: types,
              ),
            ),
          );
          if (res == true) {
            _loadMyRequests(Reload());
            _loadLeaveBalances(Reload());
          }
        },
        child: const Icon(
          Icons.add,
          color: AppColors.roleSwitchSelectedBg,
        ),
      ),
    );
  }

  /// Tab 1: My leave requests with SmartRefresher pull-to-refresh and pagination.
  Widget _buildMyRequestsTab() {
    return BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
      selector: (state) =>
          state is RequestsLoaded ? state.getMyLeaveRequestsState : null,
      builder: (context, emit) {
        GetMyLeavesRequestsRes? data;
        if (emit is Success<GetMyLeavesRequestsRes>) {
          data = emit.data;
        } else if (emit is Loading<GetMyLeavesRequestsRes>) {
          data = emit.item;
        }
        final pagination = data?.pagination;
        final items = data?.data ?? [];
        final isInitialLoading = data == null;

        return SmartRefresher(
          controller: myRequestsRefreshController,
          onRefresh: () async => await _loadMyRequests(Reload()).whenComplete(() {
            myRequestsRefreshController.loadComplete();
            myRequestsRefreshController.refreshCompleted();
          }),
          onLoading: () async {
            if (pagination == null) {
              myRequestsRefreshController.loadComplete();
              return;
            }
            await requestsCubit.getMyLeaveRequestsFunc(
              pagination.toGetPaginationInfo(data),
              parameter: MyLeaveRequestsReqParam(page: pagination.current_page),
            );
            myRequestsRefreshController.loadComplete();
          },
          enablePullUp: (pagination != null &&
              pagination.current_page < pagination.last_page),
          enablePullDown: true,
          footer: CustomFooter(
            height: AppSizes.s50,
            builder: (BuildContext context, LoadStatus? mode) {
              if (mode == LoadStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              return const SizedBox.shrink();
            },
          ),
          child: (emit is ErrorState)
              ? _scrollableMessage(
                  Text(
                    emit.failure.message,
                    style: AppTextStyles.font14Regular.copyWith(
                      color: AppColors.primaryActionRed,
                    ),
                    textAlign: TextAlign.center,
                  ),
                )
              : isInitialLoading
                  ? const Center(child: CircularProgressIndicator())
                  : (items.isEmpty)
                      ? _scrollableMessage(
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: AppSizes.s12,
                            children: [
                              const Icon(
                                Icons.event_busy_outlined,
                                size: AppSizes.s60,
                                color: AppColors.contractorGreyText,
                              ),
                              Text(
                                'no_leave_requests'.tr(),
                                style: AppTextStyles.font14Regular.copyWith(
                                  color: AppColors.contractorGreyText,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.all(AppPadding.p16),
                          itemCount: items.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: AppSizes.s12),
                          itemBuilder: (_, index) => LeaveRequestCardWidget(
                            request: items[index],
                            requestsCubit: requestsCubit,
                          ),
                        ),
        );
      },
    );
  }

  /// Tab 2: Leave balance filter and pull-to-refresh list.
  Widget _buildLeaveBalanceTab() {
    return BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
      selector: (state) =>
          state is RequestsLoaded ? state.getLeaveBalancesState : null,
      builder: (context, emit) => LeaveBalanceListWidget(
        emit: emit,
        refreshController: leaveBalancesRefreshController,
        onRefresh: onRefreshLeaveBalances,
        selectedYear: selectedBalanceYear,
        fromMonth: fromBalanceMonth,
        toMonth: toBalanceMonth,
        onYearChanged: onBalanceYearChanged,
        onFromMonthChanged: onBalanceFromMonthChanged,
        onToMonthChanged: onBalanceToMonthChanged,
      ),
    );
  }

  /// Wraps non-list states in a scrollable container so pull-to-refresh stays active.
  Widget _scrollableMessage(Widget child) {
    return LayoutBuilder(
      builder: (_, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.p16),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}
