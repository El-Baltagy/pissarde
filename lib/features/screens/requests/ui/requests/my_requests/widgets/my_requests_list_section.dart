part of '../requests_my_requests_tab_widget.dart';

/// Paginated pull-to-refresh list section for leave requests.
class _MyRequestsListSection extends StatelessWidget {
  const _MyRequestsListSection({
    required this.refreshController,
    required this.requestsCubit,
    required this.onRefresh,
    required this.onLoadMore,
  });

  final RefreshController refreshController;
  final RequestsCubit requestsCubit;
  final Future<void> Function() onRefresh;
  final Future<void> Function(
    GetMyLeavesRequestsRes? data,
      PaginationData? pagination,
  ) onLoadMore;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Leave requests list',
      child: BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
        bloc: requestsCubit,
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
            onRefresh: onRefresh,
            onLoading: () => onLoadMore(data, pagination),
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
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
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
