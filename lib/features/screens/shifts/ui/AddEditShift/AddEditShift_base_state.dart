part of 'AddEditShift_screen.dart';

abstract class AddEditShiftPageBaseState extends State<AddEditShiftPage> {
  late final ShiftsCubit shiftsCubit;

  final formKey = GlobalKey<FormState>();

  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldName = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldCode = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldStartTime = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldEndTime = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldGrace = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldBreak = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldWindowStart = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldWindowEnd = (.new(), .new());

  final TextEditingController controllerName = .new();
  // final TextEditingController controllerCode = .new();
  final TextEditingController controllerStartTime = .new();
  final TextEditingController controllerEndTime = .new();
  final TextEditingController controllerGracePeriod = .new();
  final TextEditingController controllerBreakDuration = .new();
  final TextEditingController controllerWindowStart = .new();
  final TextEditingController controllerWindowEnd = .new();

  final ValueNotifier<Map<int, WeeklyScheduleDayParam>> weeklyScheduleNotifier =
      .new({
    for (final dayId in [0, 1, 2, 3, 4])
      dayId: const WeeklyScheduleDayParam(
        start_time: '08:00',
        end_time: '16:00',
      ),
  });
  final ValueNotifier<bool> isOvernightNotifier = .new(false);
  final ValueNotifier<bool> isActiveNotifier = .new(true);
  late final ValueNotifier<bool> isLoadingNotifier;

  bool _isSuccessHandled = false;

  /// Whether we're editing an existing shift (true) or creating new (false).
  bool get _isEditMode => widget.args.shiftItem != null;

  @override
  void initState() {
    super.initState();
    isLoadingNotifier = .new(false);
    shiftsCubit = ShiftsCubit.get(context: context);
    shiftsCubit.resetStateAfterSuccess();

    final shift = widget.args.shiftItem;
    if (shift != null) {
      final activeSchedule = shift.weekly_schedule
          .where((e) => e.start_time != null && e.end_time != null)
          .toList()
        ..sort((a, b) => a.id!.compareTo(b.id!));
      final firstSchedule =
          activeSchedule.isNotEmpty ? activeSchedule.first : null;

      controllerName.text = shift.name;
      controllerStartTime.text = firstSchedule != null
          ? DateTimeHelper.toHourMinute(firstSchedule.start_time!)
          : '08:00';
      controllerEndTime.text = firstSchedule != null
          ? DateTimeHelper.toHourMinute(firstSchedule.end_time!)
          : '16:00';
      controllerGracePeriod.text = shift.grace_period_minutes.toString();
      controllerBreakDuration.text =
          (shift.break_duration_minutes ?? 60).toString();
      controllerWindowStart.text =
          (shift.checkin_window_start_minutes ?? 30).toString();
      controllerWindowEnd.text =
          (shift.checkin_window_end_minutes ?? 30).toString();
      isOvernightNotifier.value = firstSchedule != null &&
          firstSchedule.end_time!.compareTo(firstSchedule.start_time!) < 0;
      isActiveNotifier.value = shift.is_active ?? true;
      if (activeSchedule.isNotEmpty) {
        weeklyScheduleNotifier.value = {
          for (final item in activeSchedule)
            item.id!: WeeklyScheduleDayParam(
              start_time: DateTimeHelper.toHourMinute(item.start_time!),
              end_time: DateTimeHelper.toHourMinute(item.end_time!),
            ),
        };
      }
    } else {
      controllerStartTime.text = '08:00';
      controllerEndTime.text = '16:00';
      controllerGracePeriod.text = '10';
      controllerBreakDuration.text = '60';
      controllerWindowStart.text = '30';
      controllerWindowEnd.text = '30';
    }
  }

  @override
  void dispose() {
    fieldName.$2?.dispose();
    fieldCode.$2?.dispose();
    fieldStartTime.$2?.dispose();
    fieldEndTime.$2?.dispose();
    fieldGrace.$2?.dispose();
    fieldBreak.$2?.dispose();
    fieldWindowStart.$2?.dispose();
    fieldWindowEnd.$2?.dispose();

    controllerName.dispose();
    controllerStartTime.dispose();
    controllerEndTime.dispose();
    controllerGracePeriod.dispose();
    controllerBreakDuration.dispose();
    controllerWindowStart.dispose();
    controllerWindowEnd.dispose();

    weeklyScheduleNotifier.dispose();
    isOvernightNotifier.dispose();
    isActiveNotifier.dispose();
    isLoadingNotifier.dispose();

    super.dispose();
  }

  Future<void> createOrUpdateShift(bool isLoading) async {
    if (isLoading) return;

    if (await formKey.validateAndScroll(
      context,
      listRecorder: [fieldName, fieldCode, fieldStartTime, fieldEndTime],
    )) {
      if (weeklyScheduleNotifier.value.length <
          WorkingDaysSelector.minSelectedDays) {
        return;
      }

      final sortedEntries = weeklyScheduleNotifier.value.entries.toList()
        ..sort((a, b) => a.key.compareTo(b.key));
      final weeklyScheduleMap = {
        for (final entry in sortedEntries) entry.key.toString(): entry.value,
      };

      final param = AddEditShiftReqParam(
        id: widget.args.shiftItem?.id,
        name: controllerName.text.trim(),
        start_time: DateTimeHelper.toHourMinute(controllerStartTime.text.trim()),
        end_time: DateTimeHelper.toHourMinute(controllerEndTime.text.trim()),
        is_overnight: isOvernightNotifier.value ? '1' : '0',
        grace_period_minutes: controllerGracePeriod.text.trim().isEmpty
            ? '10'
            : controllerGracePeriod.text.trim(),
        checkin_window_start_minutes: controllerWindowStart.text.trim().isEmpty
            ? '30'
            : controllerWindowStart.text.trim(),
        checkin_window_end_minutes: controllerWindowEnd.text.trim().isEmpty
            ? '30'
            : controllerWindowEnd.text.trim(),
        break_duration_minutes: controllerBreakDuration.text.trim().isEmpty
            ? '60'
            : controllerBreakDuration.text.trim(),
        weekly_schedule: weeklyScheduleMap,
        is_active: isActiveNotifier.value ? '1' : '0',
      );

      await shiftsCubit.addEditShiftFunc(Init(), parameter: param);
    }
  }

  void createShiftListener(BuildContext context, ShiftsState state) {
    if (state is ShiftsLoaded) {
      // ── Create success ───────────────────────────────────────────────
      if ( state.addEditShiftState is Success &&
          !_isSuccessHandled) {
        _isSuccessHandled = true;
        final res = (state.addEditShiftState as Success).data;
        final message = res is ShiftCreatingRes
            ? res.message
            : (!_isEditMode?'shift_created_success'.tr():'shift_created_success'.tr());
        context.showToast(message);
        shiftsCubit.resetStateAfterSuccess();
        context.pop(true);
      } else if (  state.addEditShiftState is ErrorState) {
        final err = state.addEditShiftState as ErrorState;
        context.showToast(err.failure.message, isSuccess: false);
      }

      // // ── Update success ───────────────────────────────────────────────
      // if (_isEditMode &&
      //     state.updateShiftState is Success &&
      //     !_isSuccessHandled) {
      //   _isSuccessHandled = true;
      //   final res = (state.updateShiftState as Success).data;
      //   final message = res is ShiftCreatingRes
      //       ? res.message
      //       : 'shift_updated_success'.tr();
      //   context.showToast(message);
      //   shiftsCubit.resetStateAfterSuccess();
      //   context.pop(true);
      // } else if (_isEditMode && state.updateShiftState is ErrorState) {
      //   final err = state.updateShiftState as ErrorState;
      //   context.showToast(err.failure.message, isSuccess: false);
      // }
    }
  }
}

