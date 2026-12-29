part of '../leaves_records_screen.dart';

class _LeavesRecordsLoadingView extends StatelessWidget {
  const _LeavesRecordsLoadingView();

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ],
    );
  }
}
