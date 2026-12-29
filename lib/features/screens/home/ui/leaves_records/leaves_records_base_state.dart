part of 'leaves_records_screen.dart';

abstract class LeavesRecordsPageBaseState extends State<LeavesRecordsPage> {
  late final HomeCubit homeCubit;
  final RefreshController refreshController = RefreshController();
  final TextEditingController searchController = TextEditingController();
  final GlobalKey<FormState> searchFormKey = GlobalKey<FormState>();

  LeaveRecordSearchType selectedSearchType = LeaveRecordSearchType.name;
  LeavesRecordsReqParam activeFilter = const LeavesRecordsReqParam(perPage: 20);
  String? searchErrorText;

  @override
  void initState() {
    super.initState();
    homeCubit = HomeCubit.get(context: context);
    _loadData(Reload());
  }

  @override
  void dispose() {
    searchController.dispose();
    refreshController.dispose();
    super.dispose();
  }

  TextInputType get searchKeyboardType {
    switch (selectedSearchType) {
      case LeaveRecordSearchType.name:
        return TextInputType.name;
      case LeaveRecordSearchType.phone:
        return TextInputType.phone;
      case LeaveRecordSearchType.email:
        return TextInputType.emailAddress;
    }
  }

  String get searchHintText {
    switch (selectedSearchType) {
      case LeaveRecordSearchType.name:
        return 'search_by_name'.tr();
      case LeaveRecordSearchType.phone:
        return 'search_by_phone'.tr();
      case LeaveRecordSearchType.email:
        return 'search_by_email'.tr();
    }
  }

  Future<void> _loadData([BaseRequestBackType? requestType]) async {
    await homeCubit.getLeavesRecordsFunc(
      requestType ?? Init(),
      parameter: activeFilter.copyWith(clearPage: true),
    );
  }

  void onSearchTypeChanged(LeaveRecordSearchType? type) {
    if (type == null || type == selectedSearchType) return;
    setState(() {
      selectedSearchType = type;
      searchErrorText = null;
    });
    if (searchController.text.trim().isNotEmpty) {
      onSubmitSearch();
    }
  }

  Future<void> onSubmitSearch() async {
    final query = searchController.text.trim();
    if (query.isEmpty) {
      setState(() {
        searchErrorText = null;
        activeFilter = activeFilter.copyWith(clearSearch: true, clearPage: true);
      });
      refreshController.resetNoData();
      await _loadData(Reload());
      return;
    }

    if (!selectedSearchType.regex.hasMatch(query)) {
      setState(() {
        searchErrorText = selectedSearchType.invalidErrorKey.tr();
      });
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() {
      searchErrorText = null;
      activeFilter = activeFilter.copyWith(search: query, clearPage: true);
    });
    refreshController.resetNoData();
    await _loadData(Reload());
  }

  Future<void> onClearSearch() async {
    searchController.clear();
    setState(() {
      searchErrorText = null;
      activeFilter = activeFilter.copyWith(clearSearch: true, clearPage: true);
    });
    refreshController.resetNoData();
    await _loadData(Reload());
  }

  Future<void> onOpenFilters() async {
    final result = await Navigator.of(context).push<LeavesRecordsReqParam>(
      MaterialPageRoute<LeavesRecordsReqParam>(
        builder: (_) => LeavesRecordsFilterPage(
          args: LeavesRecordsFilterRouteArgs(initialFilter: activeFilter),
        ).wrappedRoute(context),
      ),
    );
    if (!mounted || result == null) return;
    final currentSearch = searchController.text.trim();
    final effectiveSearch =
        currentSearch.isNotEmpty ? currentSearch : result.search?.trim();
    setState(() {
      // Preserve current search query while applying filters
      activeFilter = result.copyWith(
        search: (effectiveSearch != null && effectiveSearch.isNotEmpty)
            ? effectiveSearch
            : null,
        clearSearch: effectiveSearch == null || effectiveSearch.isEmpty,
        clearPage: true,
      );
    });
    refreshController.resetNoData();
    await _loadData(Reload());
  }

  Future<void> onClearAllFilters() async {
    searchController.clear();
    setState(() {
      searchErrorText = null;
      activeFilter = const LeavesRecordsReqParam(perPage: 20);
    });
    refreshController.resetNoData();
    await _loadData(Reload());
  }

  void _listener(BuildContext context, HomeState state) {
    if (state is HomeLoaded && state.getLeavesRecordsState is ErrorState) {
      final err = state.getLeavesRecordsState as ErrorState;
      context.showToast(err.failure.message, isSuccess: false);
    }
  }
}
