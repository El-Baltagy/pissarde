part of 'requests_my_requests_tab_widget.dart';

/// Base state encapsulating filter state, cubit resolution, and pagination
/// handlers for [RequestsMyRequestsTabWidget].
abstract class RequestsMyRequestsBaseState
    extends State<RequestsMyRequestsTabWidget> {
  static final DateFormat _apiDateFormat = DateFormat('yyyy-MM-dd', 'en');

  final ValueNotifier<List<int>> _selectedLeaveTypeNotifier =
      ValueNotifier<List<int>>([0]);
  final ValueNotifier<List<int>> _selectedEmployeeNotifier =
      ValueNotifier<List<int>>([0]);

  late final RefreshController _effectiveRefreshController;
  late final bool _ownsRefreshController;

  DateTime? _startDate;
  DateTime? _endDate;
  List<UIApiKeys<String>> _leaveTypeChoices = const [];
  List<UIApiKeys<String>> _employeeChoices = const [];
  bool _isFiltersExpanded = false;

  bool get _canFilterByEmployee => StorageHelper.isAdminOrHrOrSupervisor;

  RequestsCubit get _resolvedRequestsCubit =>
      widget.requestsCubit ?? context.read<RequestsCubit>();

  EmployeesCubit? get _resolvedEmployeesCubit {
    if (!_canFilterByEmployee) return null;
    if (widget.employeesCubit != null) return widget.employeesCubit;
    try {
      return context.read<EmployeesCubit>();
    } catch (_) {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    _ownsRefreshController = widget.refreshController == null;
    _effectiveRefreshController =
        widget.refreshController ?? RefreshController();
    _selectedLeaveTypeNotifier.addListener(_onFilterSelectionChanged);
    _selectedEmployeeNotifier.addListener(_onFilterSelectionChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadInitialDataIfNeeded();
      widget.onFilterChanged?.call(_buildParam());
    });
  }

  /// Ensures standalone usage loads requests, leave types, and employees on mount.
  void _loadInitialDataIfNeeded() {
    final requestsCubit = _resolvedRequestsCubit;
    final reqState = requestsCubit.state;
    if (reqState is! RequestsLoaded || reqState.getLeaveTypesState == null) {
      requestsCubit.getLeaveTypesFunc(Init());
    }
    if (reqState is! RequestsLoaded ||
        reqState.getMyLeaveRequestsState == null) {
      requestsCubit.getMyLeaveRequestsFunc(Init(), parameter: _buildParam());
    }

    final employeesCubit = _resolvedEmployeesCubit;
    if (employeesCubit == null) return;
    final empState = employeesCubit.state;
    if (empState is! EmployeesLoaded ||
        empState.getListEmployeesState == null) {
      employeesCubit.getListEmployeesFunc(Init());
    }
  }

  @override
  void dispose() {
    _selectedLeaveTypeNotifier.removeListener(_onFilterSelectionChanged);
    _selectedEmployeeNotifier.removeListener(_onFilterSelectionChanged);
    _selectedLeaveTypeNotifier.dispose();
    _selectedEmployeeNotifier.dispose();
    if (_ownsRefreshController) {
      _effectiveRefreshController.dispose();
    }
    super.dispose();
  }

  String? get _selectedLeaveId {
    final indexes = _selectedLeaveTypeNotifier.value;
    if (indexes.isEmpty) return 'all';
    final idx = indexes.first;
    if (idx < 0 || idx >= _leaveTypeChoices.length) return 'all';
    return _leaveTypeChoices[idx].apiValue;
  }

  String? get _selectedUserId {
    if (!_canFilterByEmployee) return null;
    final indexes = _selectedEmployeeNotifier.value;
    if (indexes.isEmpty) return 'all';
    final idx = indexes.first;
    if (idx < 0 || idx >= _employeeChoices.length) return 'all';
    return _employeeChoices[idx].apiValue;
  }

  bool get _hasActiveFilters =>
      _startDate != null ||
      _endDate != null ||
      (_selectedLeaveId != null && _selectedLeaveId != 'all') ||
      (_canFilterByEmployee &&
          _selectedUserId != null &&
          _selectedUserId != 'all');

  /// Builds the query parameter object reflecting all active filters.
  MyLeaveRequestsReqParam _buildParam({int? page}) {
    return MyLeaveRequestsReqParam(
      page: page,
      startDate:
          _startDate != null ? _apiDateFormat.format(_startDate!) : null,
      endDate: _endDate != null ? _apiDateFormat.format(_endDate!) : null,
      leaveId: _selectedLeaveId ?? 'all',
      userId: _canFilterByEmployee ? (_selectedUserId ?? 'all') : null,
    );
  }

  void _applyFilters() {
    final param = _buildParam();
    widget.onFilterChanged?.call(param);
    _resolvedRequestsCubit.getMyLeaveRequestsFunc(Reload(), parameter: param);
  }

  void _onFilterSelectionChanged() {
    if (!mounted) return;
    setState(() {});
    _applyFilters();
  }

  void _resetFilters() {
    _startDate = null;
    _endDate = null;
    _selectedLeaveTypeNotifier.removeListener(_onFilterSelectionChanged);
    _selectedEmployeeNotifier.removeListener(_onFilterSelectionChanged);
    _selectedLeaveTypeNotifier.value = [0];
    _selectedEmployeeNotifier.value = [0];
    _selectedLeaveTypeNotifier.addListener(_onFilterSelectionChanged);
    _selectedEmployeeNotifier.addListener(_onFilterSelectionChanged);
    setState(() {});
    _applyFilters();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final firstDate = isStart ? DateTime(2020) : (_startDate ?? DateTime(2020));
    final lastDate = DateTime(2035);
    DateTime initialDate = isStart
        ? (_startDate ?? _endDate ?? DateTime.now())
        : (_endDate ?? _startDate ?? DateTime.now());
    if (initialDate.isBefore(firstDate)) {
      initialDate = firstDate;
    } else if (initialDate.isAfter(lastDate)) {
      initialDate = lastDate;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null || !mounted) return;
    if (!isStart && _startDate != null && picked.isBefore(_startDate!)) {
      return;
    }

    setState(() {
      if (isStart) {
        _startDate = picked;
        if (_endDate != null && _endDate!.isBefore(picked)) {
          _endDate = null;
        }
      } else {
        _endDate = picked;
      }
    });
    _applyFilters();
  }

  void _clearDate({required bool isStart}) {
    setState(() {
      if (isStart) {
        _startDate = null;
      } else {
        _endDate = null;
      }
    });
    _applyFilters();
  }

  Future<void> _handleRefresh() async {
    final Future<void> task = widget.onRefresh != null
        ? widget.onRefresh!()
        : _resolvedRequestsCubit.getMyLeaveRequestsFunc(
            Reload(),
            parameter: _buildParam(),
          );
    await task.whenComplete(() {
      _effectiveRefreshController.loadComplete();
      _effectiveRefreshController.refreshCompleted();
    });
  }

  Future<void> _handleLoadMore(
    GetMyLeavesRequestsRes? data,
      PaginationData? pagination,
  ) async {
    if (pagination == null) {
      _effectiveRefreshController.loadComplete();
      return;
    }
    await _resolvedRequestsCubit.getMyLeaveRequestsFunc(
      pagination.toGetPaginationInfo(data),
      parameter: _buildParam(page: pagination.current_page),
    );
    _effectiveRefreshController.loadComplete();
  }
}
