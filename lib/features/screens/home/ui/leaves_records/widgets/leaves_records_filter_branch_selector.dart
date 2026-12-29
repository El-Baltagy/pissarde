part of '../leaves_records_filter_screen.dart';

/// Branch bottom-sheet selector powered by [BranchesCubit] and [BottomSheetSelector].
class _LeavesRecordsFilterBranchSelector extends StatefulWidget {
  const _LeavesRecordsFilterBranchSelector({
    required this.selectedNotifier,
    required this.selectedId,
    required this.onSelected,
  });

  final ValueNotifier<List<int>> selectedNotifier;
  final int? selectedId;
  final void Function(int? id, String? name) onSelected;

  @override
  State<_LeavesRecordsFilterBranchSelector> createState() =>
      _LeavesRecordsFilterBranchSelectorState();
}

class _LeavesRecordsFilterBranchSelectorState
    extends State<_LeavesRecordsFilterBranchSelector> {
  List<branch_model.DataItem> _items = const [];

  @override
  void initState() {
    super.initState();
    widget.selectedNotifier.addListener(_onSelectionChanged);
  }

  @override
  void didUpdateWidget(covariant _LeavesRecordsFilterBranchSelector oldWidget) {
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

  void _syncInitialSelection(List<branch_model.DataItem> items) {
    if (widget.selectedId == null || widget.selectedNotifier.value.isNotEmpty) {
      return;
    }
    final matchIndex = items.indexWhere((b) => b.id == widget.selectedId);
    if (matchIndex == -1) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.selectedNotifier.value.isNotEmpty) return;
      widget.selectedNotifier.value = [matchIndex + 1];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Branch Filter Selector',
      child: BlocSelector<BranchesCubit, BranchesState, BaseEmit?>(
        selector: (state) =>
            state is BranchesLoaded ? state.getListBranchesState : null,
        builder: (context, branchState) {
          final isLoading = branchState is! Success<branch_model.BranchesList>;
          final branches = branchState is Success<branch_model.BranchesList>
              ? branchState.data?.data ?? <branch_model.DataItem>[]
              : <branch_model.DataItem>[];
          _items = branches;
          _syncInitialSelection(branches);

          final list = <UIApiKeys<int?>>[
            UIApiKeys('all_branches'.tr(), null),
            ...branches.map((b) => UIApiKeys<int?>(b.name, b.id)),
          ];

          return Skeletonizer(
            enabled: isLoading,
            child: BottomSheetSelector(
              listChoices: list,
              selectedNotifier: widget.selectedNotifier,
              isMultiSelect: false,
              isRequired: false,
              title: 'branch'.tr(),
            ),
          );
        },
      ),
    );
  }
}
