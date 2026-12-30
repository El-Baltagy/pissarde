part of 'create_attendance_correction_screen.dart';

abstract class CreateAttendanceCorrectionPageBaseState
    extends State<CreateAttendanceCorrectionPage> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController controllerDate = TextEditingController();
  final TextEditingController controllerCheckIn = TextEditingController();
  final TextEditingController controllerCheckOut = TextEditingController();
  final TextEditingController controllerReason = TextEditingController();

  TimeOfDay? _checkInTime;
  TimeOfDay? _checkOutTime;
  bool _isSuccessHandled = false;

  @override
  void dispose() {
    controllerDate.dispose();
    controllerCheckIn.dispose();
    controllerCheckOut.dispose();
    controllerReason.dispose();
    super.dispose();
  }

  /// Opens a date picker and formats the chosen date as `yyyy-MM-dd`.
  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final initial = DateTime.tryParse(controllerDate.text) ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
    );
    if (picked != null) {
      controllerDate.text =
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      setState(() {});
    }
  }

  String _formatTime12Hour(TimeOfDay time) {
    final dt = DateTime(2000, 1, 1, time.hour, time.minute);
    return DateFormat('h:mm a',context.locale.languageCode).format(dt);
  }

  String _formatTime24Hour(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

  int _toMinutes(TimeOfDay time) => time.hour * 60 + time.minute;

  /// Opens a time picker, displays 12-hour `h:mm a` in UI, and stores 24-hour [TimeOfDay].
  Future<void> _pickTime(
    BuildContext context,
    TextEditingController controller, {
    bool isCheckOut = false,
  }) async {
    final initialTime = (isCheckOut ? _checkOutTime : _checkInTime) ??
        (isCheckOut ? _checkInTime : null) ??
        TimeOfDay.now();

    final picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Localizations.override(
          context: context,
          delegates: const [Force12HourDelegate()],
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(
              alwaysUse24HourFormat: false,
            ),
            child: child!,
          ),
        );
      },
    );
    if (picked == null) return;

    if (isCheckOut &&
        _checkInTime != null &&
        _toMinutes(picked) <= _toMinutes(_checkInTime!)) {
      if (context.mounted) {
        context.showToast(
          'check_out_time_must_be_after_check_in_time'.tr(),
          isSuccess: false,
        );
      }
      return;
    }

    if (isCheckOut) {
      _checkOutTime = picked;
    } else {
      _checkInTime = picked;
      if (_checkOutTime != null &&
          _toMinutes(_checkOutTime!) <= _toMinutes(picked)) {
        _checkOutTime = null;
        controllerCheckOut.clear();
      }
    }

    controller.text = _formatTime12Hour(picked);
    setState(() {});
  }

  /// Validates the form and submits the attendance correction request.
  Future<void> _submit() async {
    final cubit = context.read<HomeCubit>();
    final state = cubit.state;
    if (state is HomeLoaded && state.createAttendanceCorrectionState is Loading) {
      return;
    }

    if (formKey.currentState?.validate() != true) return;
    if (_checkInTime == null && _checkOutTime == null) {
      context.showToast('check_in_or_out_required'.tr(), isSuccess: false);
      return;
    }
    final String date = controllerDate.text.trim();
    final param = CreateAttendanceCorrectionReqParam(
      date: date,
      requested_check_in_at: _checkInTime != null
          ? '$date ${_formatTime24Hour(_checkInTime!)}'
          : null,
      requested_check_out_at: _checkOutTime != null
          ? '$date ${_formatTime24Hour(_checkOutTime!)}'
          : null,
      reason: controllerReason.text.trim(),
    );
    await cubit.createAttendanceCorrectionFunc(  parameter: param);
  }

  /// Handles submission feedback and pops on success.
  void _listener(BuildContext context, HomeState state) {
    if (state is HomeLoaded) {
      if (state.createAttendanceCorrectionState is Success &&
          !_isSuccessHandled) {
        _isSuccessHandled = true;
        context.showToast('attendance_correction_sent_successfully'.tr());
        context.pop(true);
      } else if (state.createAttendanceCorrectionState is ErrorState) {
        final err = state.createAttendanceCorrectionState as ErrorState;
        context.showToast(err.failure.message, isSuccess: false);
      }
    }
  }
}
