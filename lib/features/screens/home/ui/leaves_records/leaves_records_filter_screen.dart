import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/branches/controller/branches_cubit.dart';
import 'package:newf/features/screens/branches/data/model/branches/get_branches_list/branches_list.dart'
    as branch_model;
import 'package:newf/features/screens/employees/controller/employees_cubit.dart';
import 'package:newf/features/screens/employees/data/model/employees/get_all_employees_res/get_all_employees_res.dart'
    as emp_model;
import 'package:newf/features/screens/home/data/model/leaves_records_req_param.dart';
import 'package:newf/features/screens/requests/controller/requests_cubit.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_types_res/get_leaves_types_res.dart';

part 'leaves_records_filter_base_state.dart';

@RoutePage()
class LeavesRecordsFilterPage extends StatefulWidget
    implements AutoRouteWrapper {
  const LeavesRecordsFilterPage({super.key, required this.args});

  final LeavesRecordsFilterRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<BranchesCubit>(create: (context) => AppLocator()()()),
        BlocProvider<EmployeesCubit>(create: (context) => AppLocator()()()),
        BlocProvider<RequestsCubit>(create: (context) => AppLocator()()()),
      ],
      child: this,
    );
  }

  @override
  State<LeavesRecordsFilterPage> createState() =>
      _LeavesRecordsFilterPageState();
}

class _LeavesRecordsFilterPageState extends LeavesRecordsFilterPageBaseState {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightSurface,
      appBar: CustomAppBar(
        title: 'filter_leave_records'.tr(),
        actions: [
          TextButton(
            onPressed: onReset,
            child: Text(
              'reset_filters'.tr(),
              style: AppTextStyles.font13Medium.copyWith(
                color: AppColors.roleSwitchSelectedBg,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppPadding.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSizes.s20,
            children: [
              // Status chips
              _section(
                title: 'status'.tr(),
                child: Wrap(
                  spacing: AppSizes.s8,
                  runSpacing: AppSizes.s8,
                  children: [
                    _statusChip(label: 'all'.tr(), value: null),
                    ...LeavesRecordsFilterPageBaseState.statusOptions.map(
                      (status) => _statusChip(label: status.tr(), value: status),
                    ),
                  ],
                ),
              ),

              // Leave type dropdown
              BlocSelector<RequestsCubit, RequestsState, BaseEmit?>(
                selector: (state) => state is RequestsLoaded
                    ? state.getLeaveTypesState
                    : null,
                builder: (context, typeState) {
                  final types = typeState is Success<GetLeavesTypesRes>
                      ? typeState.data?.leave_types ?? <LeaveTypeItem>[]
                      : <LeaveTypeItem>[];
                  final hasSelected =
                      types.any((t) => t.id == selectedLeaveTypeId);

                  return _section(
                    title: 'leave_type'.tr(),
                    child: DropdownButtonFormField<int?>(
                      initialValue: hasSelected ? selectedLeaveTypeId : null,
                      isExpanded: true,
                      decoration: _inputDecoration(),
                      items: [
                        DropdownMenuItem<int?>(
                          value: null,
                          child: Text('all_leave_types'.tr()),
                        ),
                        ...types.map(
                          (t) => DropdownMenuItem<int?>(
                            value: t.id,
                            child: Text(
                              t.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                      onChanged: (val) =>
                          setState(() => selectedLeaveTypeId = val),
                    ),
                  );
                },
              ),

              // Branch dropdown
              BlocSelector<BranchesCubit, BranchesState, BaseEmit?>(
                selector: (state) => state is BranchesLoaded
                    ? state.getListBranchesState
                    : null,
                builder: (context, branchState) {
                  final branches =
                      branchState is Success<branch_model.BranchesList>
                          ? branchState.data?.data ?? <branch_model.DataItem>[]
                          : <branch_model.DataItem>[];
                  final hasSelected =
                      branches.any((b) => b.id == selectedBranchId);

                  return _section(
                    title: 'branch'.tr(),
                    child: DropdownButtonFormField<int?>(
                      initialValue: hasSelected ? selectedBranchId : null,
                      isExpanded: true,
                      decoration: _inputDecoration(),
                      items: [
                        DropdownMenuItem<int?>(
                          value: null,
                          child: Text('all_branches'.tr()),
                        ),
                        ...branches.map(
                          (b) => DropdownMenuItem<int?>(
                            value: b.id,
                            child: Text(
                              b.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                      onChanged: (val) =>
                          setState(() => selectedBranchId = val),
                    ),
                  );
                },
              ),

              // Employee (user_id) dropdown
              BlocSelector<EmployeesCubit, EmployeesState, BaseEmit?>(
                selector: (state) => state is EmployeesLoaded
                    ? state.getListEmployeesState
                    : null,
                builder: (context, empState) {
                  final employees =
                      empState is Success<emp_model.GetAllEmployeesRes>
                          ? empState.data?.data ?? <emp_model.DataItem>[]
                          : <emp_model.DataItem>[];
                  final hasSelected =
                      employees.any((e) => e.id == selectedUserId);

                  return _section(
                    title: 'employee'.tr(),
                    child: DropdownButtonFormField<int?>(
                      initialValue: hasSelected ? selectedUserId : null,
                      isExpanded: true,
                      decoration: _inputDecoration(),
                      items: [
                        DropdownMenuItem<int?>(
                          value: null,
                          child: Text('all_employees'.tr()),
                        ),
                        ...employees.map(
                          (e) => DropdownMenuItem<int?>(
                            value: e.id,
                            child: Text(
                              '${e.name} (${e.employee_code})',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                      onChanged: (val) => setState(() => selectedUserId = val),
                    ),
                  );
                },
              ),

              // Date range pickers
              Row(
                spacing: AppSizes.s12,
                children: [
                  Expanded(
                    child: _datePickerField(
                      title: 'start_date'.tr(),
                      value: startDate,
                      onTap: () => pickDate(isStart: true),
                      onClear: startDate == null
                          ? null
                          : () => setState(() => startDate = null),
                    ),
                  ),
                  Expanded(
                    child: _datePickerField(
                      title: 'end_date'.tr(),
                      value: endDate,
                      onTap: () => pickDate(isStart: false),
                      onClear: endDate == null
                          ? null
                          : () => setState(() => endDate = null),
                    ),
                  ),
                ],
              ),

              // per_page input (default 20, max 100)
              _section(
                title: '${'per_page'.tr()} (1 - 100)',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSizes.s8,
                  children: [
                    TextFormField(
                      controller: perPageController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: _inputDecoration(hintText: '20'),
                    ),
                    Wrap(
                      spacing: AppSizes.s8,
                      children: [10, 20, 50, 100].map((val) {
                        return ChoiceChip(
                          label: Text('$val'),
                          selected: perPageController.text.trim() == '$val',
                          onSelected: (_) {
                            setState(() => perPageController.text = '$val');
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSizes.s8),

              // Action buttons
              Row(
                spacing: AppSizes.s12,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onReset,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(AppSizes.s48),
                        side: const BorderSide(color: AppColors.cardBorder),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSizes.r10),
                        ),
                      ),
                      child: Text('reset_filters'.tr()),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: onApply,
                      icon: const Icon(
                        Icons.check_rounded,
                        color: AppColors.roleSwitchSelectedBg,
                      ),
                      label: Text(
                        'apply_filters'.tr(),
                        style: AppTextStyles.font16SemiBold.copyWith(
                          color: AppColors.roleSwitchSelectedBg,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(AppSizes.s48),
                        backgroundColor: context.theme.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSizes.r10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSizes.s8,
      children: [
        Text(
          title,
          style: AppTextStyles.font14SemiBold.copyWith(
            color: context.theme.colorScheme.onSurface,
          ),
        ),
        child,
      ],
    );
  }

  Widget _statusChip({required String label, required String? value}) {
    final isSelected = selectedStatus == value;
    return ChoiceChip(
      label: Text(
        label,
        style: AppTextStyles.font13Medium.copyWith(
          color: isSelected
              ? AppColors.roleSwitchSelectedBg
              : context.theme.colorScheme.onSurface,
        ),
      ),
      selected: isSelected,
      selectedColor: context.theme.primaryColor,
      backgroundColor: AppColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.r8),
        side: BorderSide(
          color: isSelected ? context.theme.primaryColor : AppColors.cardBorder,
        ),
      ),
      onSelected: (_) => setState(() => selectedStatus = value),
    );
  }

  Widget _datePickerField({
    required String title,
    required String? value,
    required VoidCallback onTap,
    VoidCallback? onClear,
  }) {
    return _section(
      title: title,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.r10),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p12,
            vertical: AppPadding.p12,
          ),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppSizes.r10),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: AppSizes.s16,
                color: AppColors.contractorGreyText,
              ),
              const SizedBox(width: AppSizes.s8),
              Expanded(
                child: Text(
                  value ?? 'YYYY-MM-DD',
                  style: AppTextStyles.font12Regular.copyWith(
                    color: value != null
                        ? context.theme.colorScheme.onSurface
                        : AppColors.contractorGreyText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (onClear != null)
                InkWell(
                  onTap: onClear,
                  child: const Icon(
                    Icons.close_rounded,
                    size: AppSizes.s16,
                    color: AppColors.contractorGreyText,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hintText}) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: AppColors.cardBackground,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p12,
        vertical: AppPadding.p12,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.r10),
        borderSide: const BorderSide(color: AppColors.cardBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.r10),
        borderSide: const BorderSide(color: AppColors.cardBorder),
      ),
    );
  }
}
