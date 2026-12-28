part of 'leaves_records_filter_screen.dart';

abstract class LeavesRecordsFilterPageBaseState
    extends State<LeavesRecordsFilterPage> {
  String? selectedStatus;
  int? selectedLeaveTypeId;
  int? selectedUserId;
  int? selectedBranchId;
  String? startDate;
  String? endDate;
  late final TextEditingController perPageController;

  static const List<String> statusOptions = [
    'pending',
    'approved',
    'rejected',
    'cancelled',
  ];

  @override
  void initState() {
    super.initState();
    final initial = widget.args.initialFilter;
    selectedStatus = initial.status;
    selectedLeaveTypeId = initial.leaveTypeId;
    selectedUserId = initial.userId;
    selectedBranchId = initial.branchId;
    startDate = initial.startDate;
    endDate = initial.endDate;
    perPageController = TextEditingController(
      text: (initial.perPage ?? 20).toString(),
    );

    context.read<BranchesCubit>().getListBranchesFunc(Init());
    context.read<EmployeesCubit>().getListEmployeesFunc(Init());
    context.read<RequestsCubit>().getLeaveTypesFunc(Init());
  }

  @override
  void dispose() {
    perPageController.dispose();
    super.dispose();
  }

  Future<void> pickDate({required bool isStart}) async {
    final currentText = isStart ? startDate : endDate;
    final parsedCurrent =
        currentText != null ? DateTime.tryParse(currentText) : null;
    final initialDate = parsedCurrent ?? DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked == null) return;

    final formatted = DateFormat('yyyy-MM-dd', 'en').format(picked);
    setState(() {
      if (isStart) {
        startDate = formatted;
      } else {
        endDate = formatted;
      }
    });
  }

  void onReset() {
    setState(() {
      selectedStatus = null;
      selectedLeaveTypeId = null;
      selectedUserId = null;
      selectedBranchId = null;
      startDate = null;
      endDate = null;
      perPageController.text = '20';
    });
  }

  void onApply() {
    if (startDate != null && endDate != null) {
      final start = DateTime.tryParse(startDate!);
      final end = DateTime.tryParse(endDate!);
      if (start != null && end != null && end.isBefore(start)) {
        context.showToast('invalid_date_range'.tr(), isSuccess: false);
        return;
      }
    }

    final parsedPerPage = int.tryParse(perPageController.text.trim()) ?? 20;
    final safePerPage = parsedPerPage.clamp(1, 100);

    final result = LeavesRecordsReqParam(
      status: selectedStatus,
      leaveTypeId: selectedLeaveTypeId,
      userId: selectedUserId,
      branchId: selectedBranchId,
      startDate: startDate,
      endDate: endDate,
      perPage: safePerPage,
    );

    context.router.maybePop(result);
  }
}
