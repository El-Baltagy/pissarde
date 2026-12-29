part of '../leaves_records_screen.dart';

class _LeavesRecordsErrorView extends StatelessWidget {
  const _LeavesRecordsErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppPadding.p16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSizes.s12,
                children: [
                  Text(
                    message,
                    style: AppTextStyles.font14Regular.copyWith(
                      color: AppColors.primaryActionRed,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  ElevatedButton.icon(
                    onPressed: onRetry,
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
    );
  }
}
