part of '../leaves_records_screen.dart';

class _LeavesRecordsEmptyView extends StatelessWidget {
  const _LeavesRecordsEmptyView();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: AppSizes.s12,
              children: [
                const Icon(
                  Icons.event_busy_outlined,
                  size: 64,
                  color: AppColors.contractorGreyText,
                ),
                Text(
                  'no_leave_records'.tr(),
                  style: AppTextStyles.font14Regular.copyWith(
                    color: AppColors.contractorGreyText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
