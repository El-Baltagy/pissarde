part of 'leaves_records_filter_screen.dart';

abstract class LeavesRecordsFilterPageBaseState
    extends State<LeavesRecordsFilterPage> {
  String? selectedStatus;
  int? selectedLeaveTypeId;
  String? selectedLeaveTypeName;
  int? selectedUserId;
  String? selectedUserName;
  int? selectedBranchId;
  String? selectedBranchName;
  String? startDate;
  String? endDate;

  late final BranchesCubit branchesCubit;
  late final EmployeesCubit employeesCubit;
  late final RequestsCubit requestsCubit;
   late final ValueNotifier<List<int>> selectedLeaveTypeNotifier;
  late final ValueNotifier<List<int>> selectedBranchNotifier;
  late final ValueNotifier<List<int>> selectedEmployeeNotifier;

  static const List<String> statusOptions = [
    'my_requests',
    'approved',
    'rejected',
    'cancelled',
  ];

  @override
  void initState() {
    super.initState();
    branchesCubit = BranchesCubit.get(context: context);
    employeesCubit = EmployeesCubit.get(context: context);
    requestsCubit = RequestsCubit.get(context: context);
    final initial = widget.args.initialFilter;
    selectedStatus = initial.status;
    selectedLeaveTypeId = initial.leaveTypeId;
    selectedLeaveTypeName = initial.leaveTypeName;
    selectedUserId = initial.userId;
    selectedUserName = initial.userName;
    selectedBranchId = initial.branchId;
    selectedBranchName = initial.branchName;
    startDate = initial.startDate;
    endDate = initial.endDate;

    selectedLeaveTypeNotifier =
        ValueNotifier<List<int>>(selectedLeaveTypeId == null ? [0] : []);
    selectedBranchNotifier =
        ValueNotifier<List<int>>(selectedBranchId == null ? [0] : []);
    selectedEmployeeNotifier =
        ValueNotifier<List<int>>(selectedUserId == null ? [0] : []);

    branchesCubit.getListBranchesFunc(Init());
    employeesCubit.getListEmployeesFunc(Init());
    requestsCubit.getLeaveTypesFunc(Init());
  }

  @override
  void dispose() {
    selectedLeaveTypeNotifier.dispose();
    selectedBranchNotifier.dispose();
    selectedEmployeeNotifier.dispose();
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
      selectedLeaveTypeName = null;
      selectedUserId = null;
      selectedUserName = null;
      selectedBranchId = null;
      selectedBranchName = null;
      startDate = null;
      endDate = null;
    });
    selectedLeaveTypeNotifier.value = [0];
    selectedBranchNotifier.value = [0];
    selectedEmployeeNotifier.value = [0];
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

    final result = LeavesRecordsReqParam(
      status: selectedStatus,
      leaveTypeId: selectedLeaveTypeId,
      leaveTypeName: selectedLeaveTypeName,
      userId: selectedUserId,
      userName: selectedUserName,
      branchId: selectedBranchId,
      branchName: selectedBranchName,
      startDate: startDate,
      endDate: endDate,
      search: widget.args.initialFilter.search,
      perPage: widget.args.initialFilter.perPage ?? 20,
    );

    Navigator.of(context).pop(result);
  }
}
