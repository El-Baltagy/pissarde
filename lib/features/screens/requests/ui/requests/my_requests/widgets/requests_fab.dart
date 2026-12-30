part of '../../requests_screen.dart';

/// Floating action button for submitting a new leave request.
class _RequestsFab extends StatelessWidget {
  const _RequestsFab({
    required this.typeState,
    required this.requestsCubit,
    required this.onRequestCreated,
  });

  final BaseEmit? typeState;
  final RequestsCubit requestsCubit;
  final VoidCallback onRequestCreated;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Add leave request',
      button: true,
      child: Padding(
        padding: EdgeInsets.only(bottom: context.bottomPadding + AppSizes.s120),
        child: FloatingActionButton(
          heroTag: null,
          backgroundColor: context.theme.primaryColor,
          onPressed: () async {
            final state = typeState;
            final types = state is Success<GetLeavesTypesRes>
                ? (state.data?.leave_types ?? <LeaveTypeItem>[])
                : <LeaveTypeItem>[];
            final res = await context.push(
              AddLeaveRequestRoute(
                args: AddLeaveRequestRouteArgs(
                  requestsCubit: requestsCubit,
                  leaveTypes: types,
                ),
              ),
            );
            if (res == true) {
              onRequestCreated();
            }
          },
          child: const Icon(
            Icons.add,
            color: AppColors.roleSwitchSelectedBg,
          ),
        ),
      ),
    );
  }
}
