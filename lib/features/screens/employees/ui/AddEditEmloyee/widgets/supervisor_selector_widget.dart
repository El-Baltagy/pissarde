part of '../AddEditEmloyee_screen.dart';

/// Extracted mini widget: [SupervisorSelectorWidget]
class SupervisorSelectorWidget extends StatelessWidget {
  const SupervisorSelectorWidget({
    super.key,
    required this.selectedNotifier,
    this.field,
    required this.selectedBranchNotifier,
    required this.selectedBranchId,
    this.preselectId,
  });

  final ValueNotifier<List<int>> selectedNotifier;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?)? field;
  final ValueNotifier<List<int>> selectedBranchNotifier;
  final String? preselectId;
  final String Function([List<int>?]) selectedBranchId;

  @override
  Widget build(BuildContext context) {

    return ValueListenableBuilder(
      valueListenable: selectedBranchNotifier,
      builder: (context, value, child) {
        return BlocSelector<EmployeesCubit, EmployeesState, BaseEmit?>(
          selector: (state) =>
              state is EmployeesLoaded ? state.getSupervisorsState : null,
          builder: (context, state) {
            final isLoading = state is! Success<GetSupervisorsList>;
            final supervisors =
                (state is Success<GetSupervisorsList>
                        ? state.data!.data
                        : <Supervisortem>[])
                    .where((element) => element.branch?.id.toString() == selectedBranchId(value))
                    .toList();
            List<UIApiKeys<String>> list = .generate(
              supervisors.length,
              (i) =>
                  UIApiKeys(supervisors[i].name, supervisors[i].id.toString()),
            );
            bool emptyBranch = value.isEmpty;
            bool emptySupervisor = list.isEmpty;

            if (preselectId != null &&
                selectedNotifier.value.isEmpty &&
                supervisors.isNotEmpty) {
              final idx = supervisors.indexWhere((s) => s.id.toString() == preselectId);
              if (idx != -1) {
                selectedNotifier.value = [idx];
              }
            }

            return Skeletonizer(
              enabled: isLoading,
              child: BottomSheetSelector(
                listChoices: list,
                selectedNotifier: selectedNotifier,
                isMultiSelect: false,

                onTap: emptyBranch || emptySupervisor
                    ? () => onTap(context, emptyBranch, emptySupervisor)
                    : null,
                title: 'supervisor'.tr(),
                field: field,
              ),
            );
          },
        );
      },
    );
  }

  void Function()? onTap(
    BuildContext context,
    bool emptyBranch,
    bool emptySupervisor,
  ) {
    if (emptyBranch) {
      context.showToast('please_select_branch_first'.tr(), isSuccess: false);
    }
    if (emptySupervisor) {
      context.showToast('this_branch_has_no_supervisor'.tr(), isSuccess: false);
    }
    return null;
  }
}
