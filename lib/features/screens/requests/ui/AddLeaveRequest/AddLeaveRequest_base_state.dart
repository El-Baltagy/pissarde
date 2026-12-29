part of 'AddLeaveRequest_screen.dart';

abstract class AddLeaveRequestPageBaseState extends State<AddLeaveRequestPage> {
  late final RequestsCubit requestsCubit;
  final formKey = GlobalKey<FormState>();

  int? selectedLeaveTypeId;
  bool isHourly = false;
  String? attachmentPath;
  String? attachmentName;

  bool get requiresAttachment {
    if (selectedLeaveTypeId == null) return false;
    for (final type in widget.args.leaveTypes) {
      if (type.id == selectedLeaveTypeId) {
        return type.requires_attachment || type.id == 8;
      }
    }
    return selectedLeaveTypeId == 8;
  }

  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldStartDate = (.new(), .new());
  (GlobalKey<FormFieldState<dynamic>>, FocusNode?) fieldEndDate = (.new(), .new());

  final TextEditingController controllerStartDate = TextEditingController();
  final TextEditingController controllerEndDate = TextEditingController();
  final TextEditingController controllerHours = TextEditingController(text: '1');
  final TextEditingController controllerReason = TextEditingController();
  final TextEditingController controllerEmergencyPhone = TextEditingController();

  bool _isSuccessHandled = false;

  @override
  void initState() {
    super.initState();
    requestsCubit = widget.args.requestsCubit;
    requestsCubit.resetCreateLeaveRequest();
  }

  @override
  void dispose() {
    fieldStartDate.$2?.dispose();
    fieldEndDate.$2?.dispose();
    controllerStartDate.dispose();
    controllerEndDate.dispose();
    controllerHours.dispose();
    controllerReason.dispose();
    controllerEmergencyPhone.dispose();
    super.dispose();
  }

  Future<void> _pickDate(
    BuildContext context,
    TextEditingController controller, {
    bool isEnd = false,
  }) async {
    if (isEnd && controllerStartDate.text.isEmpty) {
      context.showToast('select_start_date_first'.tr(), isSuccess: false);
      return;
    }

    final firstDate = isEnd && controllerStartDate.text.isNotEmpty
        ? DateTime.tryParse(controllerStartDate.text) ?? DateTime.now()
        : DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: firstDate,
      firstDate: firstDate,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      final formatted =
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      controller.text = formatted;
      if (!isEnd) {
        controllerEndDate.clear();
      }
      setState(() {});
    }
  }

  Future<void> _pickAttachmentFile() async {
    final files = await FilePicker.pickFiles(
      type: FileType.any,
    );

    if (files.isNotEmpty) {
      final file = files.first;
      if (file.path != null && file.path!.isNotEmpty) {
        setState(() {
          attachmentPath = file.path;
          attachmentName = file.name;
        });
      }
    }
  }

  void _removeAttachmentFile() {
    setState(() {
      attachmentPath = null;
      attachmentName = null;
    });
  }

  Future<void> _submit() async {
    final state = requestsCubit.state;
    if (state is RequestsLoaded && state.createLeaveRequestState is Loading) {
      return;
    }

    if (formKey.currentState?.validate() != true) return;
    // if (selectedLeaveTypeId == null) {
    //   context.showToast('leave_type_required'.tr(), isSuccess: false);
    //   return;
    // }

    // if (requiresAttachment && (attachmentPath == null || attachmentPath!.isEmpty)) {
    //   context.showToast('attachment_required'.tr(), isSuccess: false);
    //   return;
    // }

    final isAnnualHourly = selectedLeaveTypeId == 1 && isHourly;

    // Check date range when requesting in days mode
    if (!isAnnualHourly) {
      final start = DateTime.tryParse(controllerStartDate.text);
      final end = DateTime.tryParse(controllerEndDate.text);
      if (start != null && end != null && end.isBefore(start)) {
        context.showToast('invalid_date_range'.tr(), isSuccess: false);
        return;
      }
    }

    final param = CreateLeaveRequestReqParam(
      leave_type_id: selectedLeaveTypeId.toString(),
      start_date: controllerStartDate.text,
      end_date: isAnnualHourly ? null : controllerEndDate.text,
      // is_hourly: isAnnualHourly ? true : null,
      hours: isAnnualHourly
          ? int.tryParse(controllerHours.text.trim())
          : null,
      reason: controllerReason.text.trim(),
      emergency_phone: controllerEmergencyPhone.text.trim(),
      attachmentPath: attachmentPath,
    );
    await requestsCubit.createLeaveRequestFunc(Init(), parameter: param);
  }

  void _listener(BuildContext context, RequestsState state) {
    if (state is RequestsLoaded) {
      if (state.createLeaveRequestState is Success && !_isSuccessHandled) {
        _isSuccessHandled = true;
        requestsCubit.resetCreateLeaveRequest();
        context.showToast('request_sent_and_it_is_under_review_right_now'.tr());
        context.pop(true);
      } else if (state.createLeaveRequestState is ErrorState) {
        final err = state.createLeaveRequestState as ErrorState;
        context.showToast(err.failure.message, isSuccess: false);
      }
    }
  }
}
