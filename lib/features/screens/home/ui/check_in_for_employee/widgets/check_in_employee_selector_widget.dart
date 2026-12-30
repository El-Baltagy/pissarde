part of '../check_in_for_employee_screen.dart';

/// Employee selector card styled with [BottomSheetSelector] and [Skeletonizer].
class CheckInEmployeeSelectorWidget extends StatelessWidget {
  const CheckInEmployeeSelectorWidget({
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
      child: BlocSelector<EmployeesCubit, EmployeesState, BaseEmit?>(
        selector: (state) =>
            state is EmployeesLoaded ? state.getListEmployeesState : null,
        builder: (context, empState) {
          final isLoading = empState is! Success<GetAllEmployeesRes>;
          final employees = empState is Success<GetAllEmployeesRes>
              ? empState.data?.data ?? []
              : <DataItem>[];
          final list = List<UIApiKeys<String>>.generate(
            employees.length,
            (i) => UIApiKeys(
              employees[i].name,
              employees[i].id.toString(),
              secUiTxt: employees[i].employee_code,
            ),
          );

          return Skeletonizer(
            enabled: isLoading,
            child: BottomSheetSelector(
              listChoices: list,
              selectedNotifier: selectedNotifier,
              isMultiSelect: false,
              title: 'employee'.tr(),
            ),
          );
        },
      ),
    );
  }
}
