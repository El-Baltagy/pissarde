part of '../send_notification_screen.dart';

/// Shift selector powered by [ShiftsCubit] using [BottomSheetSelector].
class NotificationShiftSelector extends StatelessWidget {
  const NotificationShiftSelector({
    super.key,
    required this.selectedNotifier,
    this.field,
  });

  final ValueNotifier<List<int>> selectedNotifier;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?)? field;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ShiftsCubit, ShiftsState, BaseEmit?>(
      selector: (state) =>
          state is ShiftsLoaded ? state.getListShiftsState : null,
      builder: (context, state) {
        final isLoading = state is! Success<GetAllShiftsRes>;
        final shifts = state is Success<GetAllShiftsRes>
            ? state.data?.data ?? []
            : const [];
        final list = List<UIApiKeys<String>>.generate(
          shifts.length,
          (i) => UIApiKeys(shifts[i].name, shifts[i].id.toString()),
        );

        return Skeletonizer(
          enabled: isLoading,
          child: BottomSheetSelector(
            listChoices: list,
            selectedNotifier: selectedNotifier,
            isMultiSelect: false,
            title: 'shift'.tr(),
            field: field,
          ),
        );
      },
    );
  }
}
