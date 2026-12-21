part of 'employees_screen.dart';

abstract class EmployeesPageBaseState extends State<EmployeesPage> {
  static const String _searchDebounceTag = 'employees-search-debounce';
  static const Duration _searchDebounceDuration = Duration(milliseconds: 800);

  late final EmployeesCubit employeesCubit;
  RefreshController refreshController = RefreshController();
  final TextEditingController searchController = TextEditingController();

  String? get _currentSearchName {
    final trimmed = searchController.text.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  @override
  void initState() {
    super.initState();
    employeesCubit = EmployeesCubit.get(context: context);
    _loadData(Reload());
  }

  Future<void> _loadData([BaseRequestBackType? requestType]) async {
    await employeesCubit.getListEmployeesFunc(
      requestType ?? Init(),
      parameter: EmployeesListParam(name: _currentSearchName),
    );
  }

  void onSearchChanged(String _) {
    EasyDebounce.debounce(
      _searchDebounceTag,
      _searchDebounceDuration,
      () {
        if (!mounted) return;
        _loadData(Reload());
      },
    );
  }

  void clearSearch() {
    EasyDebounce.cancel(_searchDebounceTag);
    searchController.clear();
    _loadData(Reload());
  }

  @override
  void dispose() {
    EasyDebounce.cancel(_searchDebounceTag);
    searchController.dispose();
    refreshController.dispose();
    super.dispose();
  }

  void _listener(BuildContext context, EmployeesState state) {
    if (state is EmployeesLoaded) {
      // // ── Add / Edit Employee success ──
      if (state.addEditEmployeeState is Success) {
        employeesCubit.resetStateAfterSuccess();
        _loadData(Reload());
      }
      if (state.addEditEmployeeState is ErrorState) {
        final err = state.addEditEmployeeState as ErrorState;
        context.showToast(err.failure.message, isSuccess: false);
      }

      // ── Delete Employee listener ──
      if (state.deleteEmployeeState is Success) {
        employeesCubit.resetStateAfterSuccess();
        _loadData(Reload());
        context.showToast('employee_deleted_success'.tr());
      }
      if (state.deleteEmployeeState is ErrorState) {
        final err = state.deleteEmployeeState as ErrorState;
        context.showToast(err.failure.message, isSuccess: false);
      }
    }
  }
}
