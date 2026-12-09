part of 'shifts_screen.dart';

abstract class ShiftsPageBaseState extends State<ShiftsPage> {
  late final ShiftsCubit shiftsCubit;
  final RefreshController refreshController = RefreshController();

  @override
  void initState() {
    shiftsCubit = ShiftsCubit.get(context: context);
    super.initState();
    _loadData();
  }

  Future<void> _loadData([BaseRequestBackType? requestType]) async {
    await shiftsCubit.getListShiftsFunc(requestType ?? Init());
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  void _listener(BuildContext context, ShiftsState state) {
    if (state is ShiftsLoaded) {
      if (state.getListShiftsState is ErrorState) {
        final err = state.getListShiftsState as ErrorState;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err.failure.message),
            backgroundColor: AppColors.primaryActionRed,
          ),
        );
      }
      // Handle delete success
      if (state.deleteShiftState is Success) {
        shiftsCubit.resetStateAfterSuccess();
        shiftsCubit.getListShiftsFunc(Reload());
        context.showToast('shift_deleted_success'.tr());
      } else if (state.deleteShiftState is ErrorState) {
        final err = state.deleteShiftState as ErrorState;
        shiftsCubit.resetStateAfterSuccess();
        context.showToast(err.failure.message, isSuccess: false);
      }
    }
  }


}
