import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/shared/methods/date_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/notifications/data/model/get_notifications_res/get_notifications_res.dart';

class NotificationCardWidget extends StatelessWidget {
  const NotificationCardWidget({
    super.key,
    required this.item,
    this.onTap,
  });

  final NotificationItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final typeConfig = _getTypeConfig(item);
     final String? status = item.data.data.status;



    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.r16),
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r16),
          border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
          boxShadow: [
            BoxShadow(
              color: AppColors.lightBorder.withValues(alpha: 0.3),
              blurRadius: AppSizes.s8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSizes.s12,
          children: [
            Container(
              width: AppSizes.s48,
              height: AppSizes.s48,
              decoration: BoxDecoration(
                color: typeConfig.bgColor,
                borderRadius: BorderRadius.circular(AppSizes.r14),
              ),
              child: Icon(
                typeConfig.icon,
                color: typeConfig.iconColor,
                size: AppSizes.s24,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSizes.s6,
                children: [

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.data.title,
                          style: AppTextStyles.font14Bold.copyWith(
                            color: AppColors.lightTextPrimary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
//item.created_at
                      if (item.created_at.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p8,
                            vertical: AppPadding.p2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.roleSwitchBg,
                            borderRadius: BorderRadius.circular(AppSizes.r8),
                          ),
                          child: Text(

                            DateTimeHelper.formatDateTimeFromString(item.created_at,DateFormat(DateTimeHelper.formatDateOnly,'en')),
                            style: AppTextStyles.font10Regular.copyWith(
                              color: AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                    ],
                  ),

                  Text(
                    item.data.body,
                    style: AppTextStyles.font12Regular.copyWith(
                      color: AppColors.lightTextSecondary,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Wrap(
                    spacing: AppSizes.s6,
                    runSpacing: AppSizes.s4,
                    children: [
                      _buildChip(
                        label: typeConfig.typeKey.tr(),
                        bgColor: typeConfig.bgColor,
                        textColor: typeConfig.iconColor,
                      ),
                      if (status != null && status.isNotEmpty)
                        _buildStatusChip(status ),

                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip({
    required String label,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p8,
        vertical: AppPadding.p2,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSizes.r6),
      ),
      child: Text(
        label,
        style: AppTextStyles.font10SemiBold.copyWith(color: textColor),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color bg = AppColors.roleSwitchBg;
    Color text = AppColors.lightTextSecondary;
    String label = status;

    switch (status.toLowerCase()) {
      case 'approved':
        bg = AppColors.statusPresentBg;
        text = AppColors.statusPresentText;
        label = 'status_approved'.tr();
        break;
      case 'my_requests':
        bg = AppColors.statusLateBg;
        text = AppColors.statusLateText;
        label = 'status_under_review'.tr();
        break;
      case 'rejected':
      case 'cancelled':
        bg = AppColors.statusAbsentBg;
        text = AppColors.statusAbsentText;
        label = status;
        break;
    }

    return _buildChip(label: label.tr(), bgColor: bg, textColor: text);
  }



  _NotificationTypeConfig _getTypeConfig(NotificationItem item) {
    final meta = item.data.data is Map ? item.data.data as Map : null;
    final String type = (meta?['type'] ?? '').toString().toLowerCase();
    final String title = item.data.title.toLowerCase();

    if (type.contains('leave') || title.contains('إجازة') || title.contains('leave')) {
      final String status = (meta?['status'] ?? '').toString().toLowerCase();
      if (status == 'approved' || title.contains('موافقة')) {
        return const _NotificationTypeConfig(
          icon: Icons.check_circle_outline_rounded,
          bgColor: AppColors.statusPresentBg,
          iconColor: AppColors.statusPresentText,
          typeKey: 'notification_type_leave_review',
        );
      }
      return const _NotificationTypeConfig(
        icon: Icons.beach_access_rounded,
        bgColor: AppColors.statusLateBg,
        iconColor: AppColors.statusLateText,
        typeKey: 'notification_type_leave_request',
      );
    }

    if (type.contains('reminder') || title.contains('تذكير') || title.contains('reminder')) {
      return const _NotificationTypeConfig(
        icon: Icons.alarm_rounded,
        bgColor: AppColors.policyCardBg,
        iconColor: AppColors.headerBackground,
        typeKey: 'notification_type_reminder',
      );
    }

    if (title.contains('حضور') || title.contains('attendance') || title.contains('انصراف')) {
      return const _NotificationTypeConfig(
        icon: Icons.fingerprint_rounded,
        bgColor: AppColors.commitmentBadgeBg,
        iconColor: AppColors.commitmentBadgeText,
        typeKey: 'notifications_filter_attendance',
      );
    }

    return const _NotificationTypeConfig(
      icon: Icons.notifications_rounded,
      bgColor: AppColors.policyCardBg,
      iconColor: AppColors.headerBackground,
      typeKey: 'notification_type_general',
    );
  }
}

class _NotificationTypeConfig {
  const _NotificationTypeConfig({
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.typeKey,
  });

  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final String typeKey;
}
