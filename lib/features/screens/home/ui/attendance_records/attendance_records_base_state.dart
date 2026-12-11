part of 'attendance_records_screen.dart';

abstract class AttendanceRecordsPageBaseState
    extends State<AttendanceRecordsPage> {
  late final HomeCubit homeCubit;
  final RefreshController refreshController = RefreshController();

  DateTime endDate = DateTime.now();
  late DateTime startDate = endDate.subtract(const Duration(days: 7));
  int? selectedBranchId;
  String? selectedType;

  String get _formattedStartDate =>
      DateFormat('yyyy-MM-dd', 'en').format(startDate);
  String get _formattedEndDate =>
      DateFormat('yyyy-MM-dd', 'en').format(endDate);

  @override
  void initState() {
    super.initState();
    homeCubit = HomeCubit.get(context: context);
    selectedType = widget.args.initialType;
    context.read<BranchesCubit>().getListBranchesFunc(Init());
    _loadData(Reload());
  }

  /// Fetches attendance records for the active date range and filters.
  Future<void> _loadData([BaseRequestBackType? requestType]) async {
    await homeCubit.getAttendanceRecordsFunc(
      requestType ?? Init(),
      parameter: AttendanceRecordsParam(
        startDate: _formattedStartDate,
        endDate: _formattedEndDate,
        branchId: selectedBranchId,
        type: selectedType,
      ),
    );
  }

  /// Updates the selected branch filter and reloads attendance records.
  Future<void> onBranchChanged(int? branchId) async {
    if (selectedBranchId == branchId) return;
    setState(() => selectedBranchId = branchId);
    refreshController.resetNoData();
    await _loadData(Reload());
  }

  /// Updates the selected attendance type filter and reloads attendance records.
  Future<void> onTypeChanged(String? type) async {
    if (selectedType == type) return;
    setState(() => selectedType = type);
    refreshController.resetNoData();
    await _loadData(Reload());
  }

  /// Opens a date range picker and reloads records when the range changes.
  Future<void> onPickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: DateTimeRange(start: startDate, end: endDate),
      helpText: 'select_date_range'.tr(),
    );
    if (picked == null) return;
    setState(() {
      startDate = picked.start;
      endDate = picked.end;
    });
    refreshController.resetNoData();
    await _loadData(Reload());
  }

  void _listener(BuildContext context, HomeState state) {
    if (state is HomeLoaded && state.getAttendanceRecordsState is ErrorState) {
      final err = state.getAttendanceRecordsState as ErrorState;
      context.showToast(err.failure.message, isSuccess: false);
    }
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }
}
