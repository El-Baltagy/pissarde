import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/home/controller/home_cubit.dart';
import 'package:newf/features/screens/home/data/model/attendance_history_req_param.dart';
import 'package:newf/features/screens/home/data/model/history_attendacne_res/history_attendacne_res.dart';
import 'package:newf/features/screens/home/data/model/history_pagination.dart';
import 'package:newf/features/screens/home/ui/attendance_history/widgets/attendance_history_card_widget.dart';
import 'package:newf/features/screens/home/ui/attendance_history/widgets/attendance_history_month_filter_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

part 'attendance_history_base_state.dart';

@RoutePage()
class AttendanceHistoryPage extends StatefulWidget implements AutoRouteWrapper {
  const AttendanceHistoryPage({super.key, required this.args});
  final AttendanceHistoryRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) => AppLocator()()(),
      child: this,
    );
  }

  @override
  State<AttendanceHistoryPage> createState() => _AttendanceHistoryPageState();
}

class _AttendanceHistoryPageState extends AttendanceHistoryPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listener: (context, state) {},
      child: Scaffold(
        backgroundColor: AppColors.lightSurface,
        appBar: CustomAppBar(
          title: 'attendance_history'.tr(),
        ),
        body: Semantics(
          label: 'Attendance History Screen',
          child: SafeArea(
            child: Column(
              children: [
                AttendanceHistoryMonthFilterWidget(
                  selectedMonth: selectedMonth,
                  onPreviousMonth: canGoPrevious ? onPreviousMonth : null,
                  onNextMonth: canGoNext ? onNextMonth : null,
                ),
                Expanded(
                  child: BlocSelector<HomeCubit, HomeState, BaseEmit?>(
                    selector: (state) =>
                        state is HomeLoaded ? state.attendanceHistoryState : null,
                    builder: (context, emit) {
                      HistoryAttendacneRes? data;
                      if (emit is Success<HistoryAttendacneRes>) {
                        data = emit.data;
                      } else if (emit is Loading<HistoryAttendacneRes>) {
                        data = emit.item;
                      }
                      final pagination = data?.pagination;
                      final items = data?.data ?? [];
                      final isInitialLoading = data == null && emit is! ErrorState;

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
                          await context
                              .read<HomeCubit>()
                              .getAttendanceHistoryFunc(
                                pagination.toGetPaginationInfo(data),
                                parameter: AttendanceHistoryReqParam(
                                  month: selectedMonth.month.toString(),
                                  year: selectedMonth.year.toString(),
                                  per_page: '20',
                                  page: pagination.current_page,
                                ),
                              );
                          refreshController.loadComplete();
                        },
                        enablePullUp: pagination != null &&
                            pagination.current_page < pagination.last_page,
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
                            ? const CustomScrollView(
                                slivers: [
                                  SliverFillRemaining(
                                    hasScrollBody: false,
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                ],
                              )
                            : (emit is ErrorState && data == null)
                                ? CustomScrollView(
                                    slivers: [
                                      SliverFillRemaining(
                                        hasScrollBody: false,
                                        child: Center(
                                          child: Padding(
                                            padding: const EdgeInsets.all(
                                                AppPadding.p16),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              spacing: AppSizes.s12,
                                              children: [
                                                Text(
                                                  emit.failure.message,
                                                  style: AppTextStyles
                                                      .font14Regular
                                                      .copyWith(
                                                    color: AppColors
                                                        .primaryActionRed,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                ElevatedButton.icon(
                                                  onPressed: onRefresh,
                                                  icon: const Icon(
                                                    Icons.refresh_rounded,
                                                    size: AppSizes.s18,
                                                  ),
                                                  label: Text('retry'.tr()),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : items.isEmpty
                                    ? CustomScrollView(
                                        slivers: [
                                          SliverFillRemaining(
                                            hasScrollBody: false,
                                            child: Center(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                spacing: AppSizes.s12,
                                                children: [
                                                  const Icon(
                                                    Icons
                                                        .history_toggle_off_outlined,
                                                    size: 64,
                                                    color: AppColors
                                                        .contractorGreyText,
                                                  ),
                                                  Text(
                                                    'no_attendance_history'.tr(),
                                                    style: AppTextStyles
                                                        .font14Regular
                                                        .copyWith(
                                                      color: AppColors
                                                          .contractorGreyText,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : ListView.separated(
                                        padding:
                                            const EdgeInsets.all(AppPadding.p16),
                                        itemCount: items.length,
                                        separatorBuilder: (_, __) =>
                                            const SizedBox(height: AppSizes.s12),
                                        itemBuilder: (context, index) =>
                                            AttendanceHistoryCardWidget(
                                          item: items[index],
                                        ),
                                      ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
