import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/home/controller/home_cubit.dart';
import 'package:newf/features/screens/home/data/model/list_attendance_corrections_res/list_attendance_corrections_res.dart';
import 'package:newf/features/screens/home/data/model/corrections_pagination.dart';
import 'package:newf/features/screens/home/data/model/attendance_corrections_param.dart';
import 'package:newf/features/screens/home/data/model/review_attendance_correction_req_param.dart';
import 'package:newf/features/screens/home/data/model/review_attendance_correction_res.dart';

import '../../../notifications/controller/notifications_cubit.dart';

part 'attendance_corrections_base_state.dart';
part 'widgets/time_ship.dart';
part 'widgets/correction_card.dart';
part 'widgets/correction_filter_bar.dart';

@RoutePage()
class AttendanceCorrectionsPage extends StatefulWidget
    implements AutoRouteWrapper {
  const AttendanceCorrectionsPage({super.key, required this.args});
  final AttendanceCorrectionsRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider<HomeCubit>(create: (context) => AppLocator()()()),
      if(args.notificationsCubit!=null)
      BlocProvider<NotificationsCubit>.value(value: args.notificationsCubit!)
    ], child: this);
  }

  @override
  State<AttendanceCorrectionsPage> createState() =>
      _AttendanceCorrectionsPageState();
}

class _AttendanceCorrectionsPageState
    extends AttendanceCorrectionsPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      listener: _listener,
      child: Scaffold(
        backgroundColor: AppColors.lightSurface,
        appBar: CustomAppBar(title: 'list_attendance_corrections'.tr()),
        body: Semantics(
          label: 'Attendance corrections',
          child: SafeArea(
            child: Column(
              children: [
                CorrectionFilterBar(
                  selectedType: selectedType,
                  onTypeChanged: onTypeChanged,
                ),
                Expanded(
                  child: BlocSelector<HomeCubit, HomeState, BaseEmit?>(
                    selector: (state) => state is HomeLoaded
                        ? state.attendanceCorrectionsState
                        : null,
                    builder: (context, emit) {
                      ListAttendanceCorrectionsRes? data;
                      if (emit is Success<ListAttendanceCorrectionsRes>) {
                        data = emit.data;
                      } else if (emit is Loading<ListAttendanceCorrectionsRes>) {
                        data = emit.item;
                      }
                      final pagination = data?.pagination;
                      final items = data?.data ?? [];
                      final isInitialLoading = data == null;

                      return SmartRefresher(
                        controller: refreshController,
                        onRefresh: () async =>
                            await _loadData( ).whenComplete(() {
                          refreshController.loadComplete();
                          refreshController.refreshCompleted();
                        }),
                        onLoading: () async {
                          if (pagination == null) {
                            refreshController.loadComplete();
                            return;
                          }
                          await homeCubit.getAttendanceCorrectionsFunc(
                            pagination.toGetPaginationInfo(data),
                            parameter: AttendanceCorrectionsParam(
                              page: pagination.current_page,
                              type: selectedType,
                            ),
                          );
                          refreshController.loadComplete();
                        },
                        enablePullUp: (pagination != null &&
                            pagination.current_page < pagination.last_page),
                        footer: CustomFooter(
                          height: 50,
                          builder: (BuildContext context, LoadStatus? mode) {
                            if (mode == LoadStatus.loading) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                        child: isInitialLoading
                            ? const Center(child: CircularProgressIndicator())
                            : (emit is ErrorState)
                                ? Center(
                                    child: Text(
                                      (emit).failure.message,
                                      style: AppTextStyles.font14Regular.copyWith(
                                          color: AppColors.primaryActionRed),
                                      textAlign: TextAlign.center,
                                    ),
                                  )
                                : (items.isEmpty)
                                    ? Center(
                                        child: Text(
                                            'no_attendance_corrections'.tr(),
                                            style: AppTextStyles.font14Regular),
                                      )
                                    : ListView.separated(
                                        padding: const EdgeInsets.all(
                                            AppPadding.p16),
                                        itemCount: items.length,
                                        separatorBuilder: (_, __) =>
                                            const SizedBox(height: AppSizes.s12),
                                        itemBuilder: (_, i) => CorrectionCard(
                                          item: items[i],
                                          onApprove: () => _showReviewDialog(
                                              context, items[i], 'approved'),
                                          onReject: () => _showReviewDialog(
                                              context, items[i], 'rejected'),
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

  void _showReviewDialog(
    BuildContext context,
    DataItem item,
    String status,
  ) {
    final notesCtrl = TextEditingController();
    final isApprove = status == 'approved';
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text((isApprove ? 'confirm_approve' : 'confirm_reject').tr()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${item.user.name} • ${item.date}',
              style: AppTextStyles.font14Bold,
            ),
            const SizedBox(height: AppSizes.s12),
            TextField(
              controller: notesCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'review_notes'.tr(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'cancel'.tr(),
              style: AppTextStyles.font14Regular.copyWith(
                color: context.theme.colorScheme.onSurface,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              lastReviewedStatus = status;
              homeCubit.reviewAttendanceCorrectionFunc(
                parameter: ReviewAttendanceCorrectionReqParam(
                  id: item.id,
                  status: status,
                  reviewNotes: notesCtrl.text.trim(),
                ),
              );
             if(widget.args.notificationsCubit!=null){
               await widget.args.notificationsCubit?.getNotificationFunc(Reload());
             }
            },
            child: Text(
              (isApprove ? 'approve' : 'reject').tr(),
              style: AppTextStyles.font14SemiBold.copyWith(
                color: isApprove
                    ? AppColors.tagApprovedText
                    : AppColors.primaryActionRed,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
