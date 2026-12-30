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
                _CorrectionFilterBar(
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
                                        itemBuilder: (_, i) => _CorrectionCard(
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

class _CorrectionFilterBar extends StatelessWidget {
  const _CorrectionFilterBar({
    required this.selectedType,
    required this.onTypeChanged,
  });

  final String selectedType;
  final ValueChanged<String> onTypeChanged;

  static const List<({String key, String labelKey})> _filters = [
    (key: 'my_requests', labelKey: 'my_requests'),
    (key: 'completed', labelKey: 'completed'),
    (key: 'rejected', labelKey: 'rejected'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppPadding.p16,
        AppPadding.p12,
        AppPadding.p16,
        AppPadding.p4,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p4),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r10),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: _filters.map((filter) {
            final isSelected = selectedType == filter.key;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTypeChanged(filter.key),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: AppPadding.p10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.headerBackground
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppSizes.r8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    filter.labelKey.tr(),
                    style: AppTextStyles.font12Medium.copyWith(
                      color: isSelected
                          ? AppColors.roleSwitchSelectedBg
                          : AppColors.lightTextSecondary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _CorrectionCard extends StatelessWidget {
  const _CorrectionCard({
    required this.item,
    required this.onApprove,
    required this.onReject,
  });

  final DataItem item;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final isPending = item.status.value == 'my_requests';
    final canReview = isPending && StorageHelper.isAdminOrHrOrSupervisor;
    final statusColor = item.status.value == 'approved'
        ? AppColors.contractorGreen
        : (item.status.value == 'rejected'
            ? AppColors.primaryActionRed
            : AppColors.contractorGreyText);
    final reviewNotes = item.review_notes?.toString().trim() ?? '';

    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.r14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.s12,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppPadding.p8),
                decoration: BoxDecoration(
                  color: AppColors.roleSwitchBg,
                  borderRadius: BorderRadius.circular(AppSizes.r10),
                ),
                child: Icon(
                  Icons.person_outline,
                  color: context.theme.primaryColor,
                  size: AppSizes.s20,
                ),
              ),
              const SizedBox(width: AppSizes.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.user.name,
                      style: AppTextStyles.font14Bold.copyWith(
                        color: context.theme.colorScheme.onSurface,
                      ),
                    ),
                    if (item.user.employee_code.isNotEmpty) ...[
                      const SizedBox(height: AppSizes.s2),
                      Text(
                        item.user.employee_code,
                        style: AppTextStyles.font11Regular.copyWith(
                          color: AppColors.contractorGreyText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p10,
                  vertical: AppPadding.p4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSizes.r20),
                ),
                child: Text(
                  item.status.label,
                  style: AppTextStyles.font12Medium.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
          Row(
            spacing: AppSizes.s6,
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: AppSizes.s14,
                color: AppColors.contractorGreyText,
              ),
              Text(
                item.date,
                style: AppTextStyles.font12Medium.copyWith(
                  color: context.theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(AppPadding.p10),
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(AppSizes.r10),
            ),
            child: Row(
              spacing: AppSizes.s12,
              children: [
                _TimeChip(
                  icon: Icons.login_rounded,
                  label: 'check_in_date'.tr(),
                  value: DateTimeHelper.formatDateTimeFromString(
                    item.requested_check_in_at,
                    DateFormat(DateTimeHelper.formatTimeOnly,'en'),
                  ),
                ),
                _TimeChip(
                  icon: Icons.logout_rounded,
                  label: 'check_out_date'.tr(),
                  value: DateTimeHelper.formatDateTimeFromString(
                    item.requested_check_out_at,
                    DateFormat(DateTimeHelper.formatTimeOnly,'en'),
                  ),
                ),
              ],
            ),
          ),
          if (item.reason.isNotEmpty)
            Text(
              item.reason,
              style: AppTextStyles.font12Regular.copyWith(
                color: AppColors.contractorGreyText,
              ),
            ),
          if (reviewNotes.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppPadding.p10),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppSizes.r8),
              ),
              child: Text(
                reviewNotes,
                style: AppTextStyles.font12Regular.copyWith(
                  color: statusColor,
                ),
              ),
            ),
          if (canReview)
            Row(
              spacing: AppSizes.s10,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onReject,
                    icon: const Icon(
                      Icons.close_rounded,
                      size: AppSizes.s16,
                      color: AppColors.primaryActionRed,
                    ),
                    label: Text(
                      'reject'.tr(),
                      style: AppTextStyles.font12Medium.copyWith(
                        color: AppColors.primaryActionRed,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p10,
                      ),
                      side: const BorderSide(
                        color: AppColors.primaryActionRed,
                        width: AppSizes.s1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.r8),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onApprove,
                    icon: const Icon(
                      Icons.check_rounded,
                      size: AppSizes.s16,
                      color: AppColors.tagApprovedText,
                    ),
                    label: Text(
                      'approve'.tr(),
                      style: AppTextStyles.font12Medium.copyWith(
                        color: AppColors.tagApprovedText,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p10,
                      ),
                      side: const BorderSide(
                        color: AppColors.tagApprovedText,
                        width: AppSizes.s1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.r8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  const _TimeChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        spacing: AppSizes.s6,
        children: [
          Icon(icon, size: AppSizes.s16, color: AppColors.contractorGreyText),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.font11Regular.copyWith(
                    color: AppColors.contractorGreyText,
                  ),
                ),
                Text(
                  value,
                  style: AppTextStyles.font12Medium.copyWith(
                    color: context.theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
