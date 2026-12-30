import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/requests/controller/requests_cubit.dart';
import 'package:newf/features/screens/requests/data/model/get_my_leaves_requests_res/get_my_leaves_requests_res.dart';
import 'package:newf/features/screens/requests/data/model/my_leave_requests_req_param.dart';
import 'package:newf/features/screens/requests/data/model/pagination.dart';
import 'package:newf/features/screens/requests/ui/requests/widgets/leave_request_card_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

/// Standalone reusable widget displaying the user's leave requests
/// with pull-to-refresh and pagination.
///
/// Can be embedded in [RequestsPage] or any other screen that provides a
/// [RequestsCubit].
class RequestsMyRequestsTabWidget extends StatelessWidget {
  const RequestsMyRequestsTabWidget({
    super.key,
    required this.refreshController,
    required this.requestsCubit,
    required this.onRefresh,
  });

  final RefreshController refreshController;
  final RequestsCubit requestsCubit;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'My leave requests',
      child: BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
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
            controller: refreshController,
            onRefresh: () async => await onRefresh().whenComplete(() {
              refreshController.loadComplete();
              refreshController.refreshCompleted();
            }),
            onLoading: () async {
              if (pagination == null) {
                refreshController.loadComplete();
                return;
              }
              await requestsCubit.getMyLeaveRequestsFunc(
                pagination.toGetPaginationInfo(data),
                parameter: MyLeaveRequestsReqParam(
                  page: pagination.current_page,
                ),
              );
              refreshController.loadComplete();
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
                    Semantics(
                      label: 'Leave requests error',
                      child: Text(
                        emit.failure.message,
                        style: AppTextStyles.font14Regular.copyWith(
                          color: AppColors.primaryActionRed,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : isInitialLoading
                    ? Semantics(
                        label: 'Loading leave requests',
                        child: const Center(child: CircularProgressIndicator()),
                      )
                    : (items.isEmpty)
                        ? _scrollableMessage(
                            Semantics(
                              label: 'No leave requests',
                              child: Column(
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
