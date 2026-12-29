part of '../leaves_records_filter_screen.dart';

/// Leave type bottom-sheet selector powered by [RequestsCubit] and [BottomSheetSelector].
class _LeavesRecordsFilterLeaveTypeSelector extends StatefulWidget {
  const _LeavesRecordsFilterLeaveTypeSelector({
    required this.selectedNotifier,
    required this.selectedId,
    required this.onSelected,
  });

  final ValueNotifier<List<int>> selectedNotifier;
  final int? selectedId;
  final void Function(int? id, String? name) onSelected;

  @override
  State<_LeavesRecordsFilterLeaveTypeSelector> createState() =>
      _LeavesRecordsFilterLeaveTypeSelectorState();
}

class _LeavesRecordsFilterLeaveTypeSelectorState
    extends State<_LeavesRecordsFilterLeaveTypeSelector> {
  List<LeaveTypeItem> _items = const [];

  @override
  void initState() {
    super.initState();
    widget.selectedNotifier.addListener(_onSelectionChanged);
  }

  @override
  void didUpdateWidget(covariant _LeavesRecordsFilterLeaveTypeSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedNotifier != widget.selectedNotifier) {
      oldWidget.selectedNotifier.removeListener(_onSelectionChanged);
      widget.selectedNotifier.addListener(_onSelectionChanged);
    }
  }

  @override
  void dispose() {
    widget.selectedNotifier.removeListener(_onSelectionChanged);
    super.dispose();
  }

  void _onSelectionChanged() {
    final values = widget.selectedNotifier.value;
    if (values.isEmpty) return;
    final idx = values.first;
    if (idx <= 0 || idx > _items.length) {
      widget.onSelected(null, null);
    } else {
      final item = _items[idx - 1];
      widget.onSelected(item.id, item.name);
    }
  }

  void _syncInitialSelection(List<LeaveTypeItem> items) {
    if (widget.selectedId == null || widget.selectedNotifier.value.isNotEmpty) {
      return;
    }
    final matchIndex = items.indexWhere((t) => t.id == widget.selectedId);
    if (matchIndex == -1) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.selectedNotifier.value.isNotEmpty) return;
      widget.selectedNotifier.value = [matchIndex + 1];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Leave Type Filter Selector',
      child: BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
        selector: (state) =>
            state is RequestsLoaded ? state.getLeaveTypesState : null,
        builder: (context, typeState) {
          final isLoading = typeState is! Success<GetLeavesTypesRes>;
          final types = typeState is Success<GetLeavesTypesRes>
              ? typeState.data?.leave_types ?? <LeaveTypeItem>[]
              : <LeaveTypeItem>[];
          _items = types;
          _syncInitialSelection(types);

          final list = <UIApiKeys<int?>>[
            UIApiKeys('all_leave_types'.tr(), null),
            ...types.map((t) => UIApiKeys<int?>(t.name, t.id)),
          ];

          return Skeletonizer(
            enabled: isLoading,
            child: BottomSheetSelector(
              listChoices: list,
              selectedNotifier: widget.selectedNotifier,
              isMultiSelect: false,
              isRequired: false,
              title: 'leave_type'.tr(),
            ),
          );
        },
      ),
    );
  }
}
