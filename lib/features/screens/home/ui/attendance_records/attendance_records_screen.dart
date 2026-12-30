import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/branches/controller/branches_cubit.dart';
import 'package:newf/features/screens/home/controller/home_cubit.dart';
import 'package:newf/features/screens/home/data/model/attendance_records_param.dart';
import 'package:newf/features/screens/home/data/model/current_attendance_pagination.dart';
import 'package:newf/features/screens/home/data/model/get_currenttendance_users/get_currenttendance_users.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/features/screens/branches/data/model/branches/get_branches_list/branches_list.dart';
part 'attendance_records_base_state.dart';
part 'widgets/attendance_record_card_widget.dart';
part 'widgets/attendance_records_date_filter_widget.dart';
part 'widgets/attendance_records_filters_widget.dart';


@RoutePage()
class AttendanceRecordsPage extends StatefulWidget implements AutoRouteWrapper {
  const AttendanceRecordsPage({super.key, required this.args});

  final AttendanceRecordsRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider.value(value: args.homeCubit),
        BlocProvider<BranchesCubit>(create: (context) => AppLocator()()()),
        BlocProvider<HomeCubit>(create: (context) => AppLocator()()()),
      ],
      child: this,
    );
  }

  @override
  State<AttendanceRecordsPage> createState() => _AttendanceRecordsPageState();
}

class _AttendanceRecordsPageState extends AttendanceRecordsPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listener: _listener,
      child: Scaffold(
        backgroundColor: AppColors.lightSurface,
        appBar: CustomAppBar(title: 'attendance_records'.tr()),
        body: Semantics(
          label: 'Attendance Records Screen',
          child: SafeArea(
            child: Column(
              children: [
                AttendanceRecordsDateFilterWidget(
                  startDate: startDate,
                  endDate: endDate,
                  onPickDateRange: onPickDateRange,
                ),
                AttendanceRecordsFiltersWidget(
                  selectedBranchId: selectedBranchId,
                  selectedType: selectedType,
                  onBranchChanged: onBranchChanged,
                  onTypeChanged: onTypeChanged,
                ),
                Expanded(
                  child: BlocSelector<HomeCubit, HomeState, BaseEmit?>(
                    selector: (state) => state is HomeLoaded
                        ? state.getAttendanceRecordsState
                        : null,
                    builder: (context, emit) {
                      GetCurrenttendanceUsers? data;
                      if (emit is Success<GetCurrenttendanceUsers>) {
                        data = emit.data;
                      } else if (emit is Loading<GetCurrenttendanceUsers>) {
                        data = emit.item;
                      }
                      final pagination = data?.pagination;
                      final items = data?.data ?? [];
                      final isInitialLoading =
                          data == null && emit is! ErrorState;

                      return SmartRefresher(
                        controller: refreshController,
                        header: const MaterialClassicHeader(),
                        onRefresh: () async =>
                            await _loadData(Reload()).whenComplete(() {
                              refreshController.loadComplete();
                              refreshController.refreshCompleted();
                            }),
                        onLoading: () async {
                          if (pagination == null) {
                            refreshController.loadComplete();
                            return;
                          }
                          await homeCubit.getAttendanceRecordsFunc(
                            pagination.toGetPaginationInfo(data),
                            parameter: AttendanceRecordsParam(
                              page: pagination.current_page,
                              startDate: _formattedStartDate,
                              endDate: _formattedEndDate,
                              branchId: selectedBranchId,
                              type: selectedType,
                            ),
                          );
                          refreshController.loadComplete();
                        },
                        enablePullUp:
                            pagination != null &&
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
                                          AppPadding.p16,
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          spacing: AppSizes.s12,
                                          children: [
                                            Text(
                                              emit.failure.message,
                                              style: AppTextStyles.font14Regular
                                                  .copyWith(
                                                color:
                                                    AppColors.primaryActionRed,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                            ElevatedButton.icon(
                                              onPressed: () =>
                                                  _loadData(Reload()),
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
                                      child: Text(
                                        'no_attendance_records'.tr(),
                                        style: AppTextStyles.font14Regular
                                            .copyWith(
                                          color: AppColors.contractorGreyText,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : ListView.separated(
                                padding: const EdgeInsets.all(AppPadding.p16),
                                itemCount: items.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: AppSizes.s12),
                                itemBuilder: (_, i) =>
                                    AttendanceRecordCardWidget(item: items[i]),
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
