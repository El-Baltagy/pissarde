import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/notifications/data/model/get_notifications_res/get_notifications_res.dart';

import '../../../../../../core/app/route.dart';
import '../../../../../../core/extension/double.dart';
import '../../../../../../core/shared/widgets/ticker_text.dart';

class NotificationDetailBottomSheet extends StatelessWidget {
  const NotificationDetailBottomSheet({
    super.key,
    required this.item,
  });

  final NotificationItem item;

  static Future<void> show(BuildContext context, NotificationItem item) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => NotificationDetailBottomSheet(item: item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final meta = item.data.data is Map ? item.data.data as Map : null;
    final String? status = meta?['status']?.toString();

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSizes.r24)),
      ),
      padding: const EdgeInsets.all(AppPadding.p20),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSizes.s16,
          children: [
            Center(
              child: Container(
                width: AppSizes.s40,
                height: AppSizes.s4,
                decoration: BoxDecoration(
                  color: AppColors.lightBorder,
                  borderRadius: BorderRadius.circular(AppSizes.r4),
                ),
              ),
            ),
            Row(
              spacing: AppSizes.s12,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppPadding.p10),
                  decoration: BoxDecoration(
                    color: AppColors.policyCardBg,
                    borderRadius: BorderRadius.circular(AppSizes.r12),
                  ),
                  child: const Icon(
                    Icons.notifications_active_rounded,
                    color: AppColors.headerBackground,
                    size: AppSizes.s24,
                  ),
                ),
                Expanded(
                  child: Text(
                    item.data.title,
                    style: AppTextStyles.font16Bold.copyWith(
                      color: AppColors.lightTextPrimary,
                    ),
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(AppPadding.p14),
              decoration: BoxDecoration(
                color: AppColors.metricContainerBg,
                borderRadius: BorderRadius.circular(AppSizes.r12),
                border: Border.all(color: AppColors.metricBorder, width: AppSizes.s1),
              ),
              child: Text(
                item.data.body,
                style: AppTextStyles.font14Regular.copyWith(
                  color: AppColors.lightTextPrimary,
                  height: 1.5,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(AppPadding.p12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(AppSizes.r12),
                border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
              ),
              child: Column(
                spacing: AppSizes.s8,
                children: [
                  _buildInfoRow(
                    context,
                    label: 'date'.tr() ,
                    value: _formatFullDate(item.created_at),
                    icon: Icons.calendar_today_rounded,
                  ),
                  if (status != null && status.isNotEmpty)
                    _buildInfoRow(
                      context,
                      label: 'status'.tr() ,
                      value: status,
                      icon: Icons.info_outline_rounded,
                    ),
                  // if (leaveId != null)
                  //   _buildInfoRow(
                  //     context,
                  //     label: 'رقم الإجازة',
                  //     value: '#$leaveId',
                  //     icon: Icons.confirmation_number_outlined,
                  //   ),
                  _buildInfoRow(
                    context,
                    label: 'notification_id'.tr(),
                    value: item.id,
                    icon: Icons.tag_rounded,
                  ),
                ],
              ),
            ),
            Row(
              spacing:AppPadding.p10 ,
              children: [

                Expanded(
                  child: buildClosedButton(() => Navigator.of(context).pop(),'close'.tr()),
                ),
                if(StorageHelper.isAdminOrHrOrSupervisor&&[
                  'leave_request',
                  'attendance_correction',
                ].contains(item.data.data.type))
                Expanded(
                  child: buildClosedButton((){
                    Navigator.of(context).pop();
                    context.push(
                        item.data.data.type=='leave_request'?
                        PendingApprovalsRoute(args: .new()):
                        AttendanceCorrectionsRoute(args: .new( ))
                    );
                  },'take_action'.tr(),true),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ElevatedButton buildClosedButton(void Function()? onPressed,String txt,[bool reverse=false]  ) {
    return ElevatedButton(
                  onPressed:onPressed  ,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:reverse ? AppColors.roleSwitchSelectedBg : AppColors.headerBackground,
                    foregroundColor: !reverse ? AppColors.roleSwitchSelectedBg : AppColors.headerBackground  ,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.r12),
                      side: .new(
                        color: AppColors.headerBackground
                      )
                    ),
                    padding: const EdgeInsets.symmetric(vertical: AppPadding.p12),
                  ),
                  child: Text(
                    txt ,
                    style: AppTextStyles.font14Bold.copyWith(
                      color: !reverse ? AppColors.roleSwitchSelectedBg : AppColors.headerBackground

                    ),
                  ),
                );
  }

  Widget _buildInfoRow(BuildContext cont,{
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          spacing: AppSizes.s6,
          children: [
            Icon(icon, size: AppSizes.s16, color: AppColors.contractorGreyText),
            Text(
              label,
              style: AppTextStyles.font12Regular.copyWith(
                color: AppColors.contractorGreyText,
              ),
            ),
          ],
        ),
        Container(
          constraints:   BoxConstraints(maxWidth: cont.width*0.5),
          child: TickerText(
            child: Text(
              value,
              style: AppTextStyles.font12Medium.copyWith(
                color: AppColors.lightTextPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatFullDate(String rawDate) {
    if (rawDate.isEmpty) return '';
    try {
      final dt = DateTime.parse(rawDate).toLocal();
      return DateFormat('yyyy/MM/dd • hh:mm a').format(dt);
    } catch (_) {
      return rawDate;
    }
  }
}
