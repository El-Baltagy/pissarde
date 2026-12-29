part of '../leaves_records_screen.dart';

class _LeavesRecordsListSection extends StatelessWidget {
  const _LeavesRecordsListSection({
    required this.refreshController,
    required this.activeFilter,
    required this.homeCubit,
    required this.onReload,
    required this.enableRefresh,
  });

  final RefreshController refreshController;
  final LeavesRecordsReqParam activeFilter;
  final HomeCubit homeCubit;
  final bool enableRefresh;
  final Future<void> Function() onReload;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeCubit, HomeState, BaseEmit?>(
      selector: (state) =>
          state is HomeLoaded ? state.getLeavesRecordsState : null,
      builder: (context, emit) {
        LeavesRecordRes? data;
        if (emit is Success<LeavesRecordRes>) {
          data = emit.data;
        } else if (emit is Loading<LeavesRecordRes>) {
          data = emit.item;
        }
        final pagination = data?.pagination;
        final items = data?.data ?? [];
        final isInitialLoading = data == null && emit is! ErrorState;

        return SmartRefresher(
          controller: refreshController,
          header: const MaterialClassicHeader(),
          onRefresh: () async => await onReload().whenComplete(() {
            refreshController.loadComplete();
            refreshController.refreshCompleted();
          }),
          onLoading: () async {
            if (pagination == null) {
              refreshController.loadComplete();
              return;
            }
            await homeCubit.getLeavesRecordsFunc(
              pagination.toGetPaginationInfo(data),
              parameter: activeFilter.copyWith(
                page: pagination.current_page,
              ),
            );
            refreshController.loadComplete();
          },
          enablePullDown:enableRefresh,
          enablePullUp:
              pagination != null && pagination.current_page < pagination.last_page,
          footer: CustomFooter(
            height: 50,
            builder: (BuildContext context, LoadStatus? mode) {
              if (mode == LoadStatus.loading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          child: isInitialLoading
              ? const _LeavesRecordsLoadingView()
              : (emit is ErrorState && data == null)
                  ? _LeavesRecordsErrorView(
                      message: emit.failure.message,
                      onRetry: onReload,
                    )
                  : items.isEmpty
                      ? const _LeavesRecordsEmptyView()
                      : ListView.separated(
                          padding: const EdgeInsets.all(AppPadding.p16),
                          itemCount: items.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: AppSizes.s12),
                          itemBuilder: (_, i) => LeaveRecordCardWidget(
                            item: items[i],
                          ),
                        ),
        );
      },
    );
  }
}
