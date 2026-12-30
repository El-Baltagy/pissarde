part of '../rotate_branch_qr_screen.dart';

/// Branch selector card styled with [BottomSheetSelector] and [Skeletonizer].
class RotateQrBranchSelectorWidget extends StatelessWidget {
  const RotateQrBranchSelectorWidget({
    super.key,
    required this.selectedNotifier,
  });

  final ValueNotifier<List<int>> selectedNotifier;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.r14),
        border: Border.all(color: AppColors.cardBorder, width: AppSizes.s1),
      ),
      child: BlocSelector<BranchesCubit, BranchesState, BaseEmit?>(
        selector: (state) =>
            state is BranchesLoaded ? state.getListBranchesState : null,
        builder: (context, branchState) {
          final isLoading = branchState is! Success<BranchesList>;
          final branches = branchState is Success<BranchesList>
              ? branchState.data?.data ?? []
              : <DataItem>[];
          final list = List<UIApiKeys<String>>.generate(
            branches.length,
            (i) => UIApiKeys(branches[i].name, branches[i].id.toString()),
          );

          return Skeletonizer(
            enabled: isLoading,
            child: BottomSheetSelector(
              listChoices: list,
              selectedNotifier: selectedNotifier,
              isMultiSelect: false,
              title: 'branch'.tr(),
            ),
          );
        },
      ),
    );
  }
}
