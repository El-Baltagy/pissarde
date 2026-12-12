import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/text_inputs/phone_text_input_data.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:newf/core/extension/form_auto_scroll.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/shared/widgets/text_inputs/name_text_input_data.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/employees/controller/employees_cubit.dart';
import 'package:newf/features/screens/branches/controller/branches_cubit.dart';
import 'package:newf/features/screens/shifts/controller/shifts_cubit.dart';
import 'package:newf/features/screens/branches/data/model/branches/get_branches_list/branches_list.dart'
    as branches_model;
import 'package:newf/features/screens/employees/data/model/employees/1-create_employee_req_param.dart';
import 'package:newf/features/screens/employees/data/model/employees/create_employee_res/create_employee_res.dart';
import 'package:newf/features/screens/employees/data/model/employees/get_all_employees_res/get_all_employees_res.dart'
    as employees_model;
import 'package:newf/features/screens/shifts/data/model/shifts/get_all_shifts_res/get_all_shifts_res.dart';
import 'package:newf/features/screens/employees/ui/AddEditEmloyee/widgets/BottomSheetSelector.dart';
import 'package:newf/features/screens/shifts/ui/AddEditShift/widgets/title_with_input.dart';

import '../../../../../core/shared/methods/date_helper.dart';
import '../../../../../core/shared/widgets/text_inputs/dob_text_input_data.dart';
import '../../../../../core/shared/widgets/text_inputs/email_text_input_data.dart';
import '../../../../../core/shared/widgets/text_inputs/password_text_input_data.dart';
import '../../data/model/get_supervisors_list/get_supervisors_list.dart';

part 'AddEditEmloyee_base_state.dart';

part 'widgets/active_switch_widget.dart';

part 'widgets/supervisor_selector_widget.dart';

part 'widgets/shift_selector_widget.dart';

part 'widgets/branch_selector.dart';

part 'widgets/submit_button.dart';

part 'widgets/role_selector.dart';

part 'widgets/type_selector.dart';

part 'widgets/work_type.dart';

@RoutePage()
class AddEditEmloyeePage extends StatefulWidget implements AutoRouteWrapper {
  const AddEditEmloyeePage({super.key, required this.args});

  final AddEditEmloyeeRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: args.employeesCubit),
        BlocProvider<BranchesCubit>(create: (context) => AppLocator()()()),
        BlocProvider<ShiftsCubit>(create: (context) => AppLocator()()()),
      ],
      child: this,
    );
  }

  @override
  State<AddEditEmloyeePage> createState() => _AddEditEmloyeePageState();
}

class _AddEditEmloyeePageState extends AddEditEmloyeePageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<EmployeesCubit, EmployeesState>(
      listener: addEditEmployeeListener,
      child: Semantics(
        label: 'Add or Edit Employee Screen',
        child: Scaffold(
          backgroundColor: context.theme.scaffoldBackgroundColor,
          appBar: CustomAppBar(
            title: widget.args.employeeItem != null
                ? 'update_employee'.tr()
                : 'new_employee'.tr(),
          ),
          // floatingActionButton: FloatingActionButton(onPressed: () {
          //
          //   print(selectedBranchNotifier.value.toString() );
          //   print(selectedSupervisorNotifier.value.toString() );
          // },),
          body: ValueListenableBuilder<bool>(
            valueListenable: isLoadingNotifier,
            builder: (context, isLoadingData, _) {
              if (isLoadingData) {
                return const Center(child: CircularProgressIndicator());
              }
              return SafeArea(
                child: Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppPadding.p16),
                    child: Column(
                      spacing: AppSizes.s20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleWithInputField(
                          'employee_name'.tr(),
                          NameInputData(
                            isLabel: false,
                            widgetPrefix: const SizedBox.shrink(),
                            field: listFileds[0],
                            labelText: 'employee_name'.tr(),
                            controller: controllerName,
                          ),
                        ),
                        TitleWithInputField(
                          'email'.tr(),
                          EmailInputData(
                            isLabel: false,
                            labelText: 'email'.tr(),
                            controller: controllerEmail,
                          ),
                        ),
                        // if (!_isEditMode)
                          TitleWithInputField(
                             'password'.tr(),
                            PasswordInputData(
                              field: !_isEditMode?listFileds[1]:null,
                              labelText: 'password'.tr(),
                              controller: controllerPassword,
                            ),
                          ),
                        TitleWithInputField(
                          'phone'.tr(),
                          PhoneInputData(
                            isLabel: false,
                            field: listFileds[2],
                            controller: controllerPhone,
                          ),
                        ),

                        TitleWithInputField(
                          'hiring_date'.tr(),
                          DOPInputData(
                            labelText: 'hiring_date'.tr(),
                            controller: controllerHireDate,
                            onTap: () => pickHireDate(context),
                          ),
                        ),

                        RoleSelector(
                          selectedNotifier: selectedRoleNotifier,
                          field: listFileds[3],
                          preselectValue: widget.args.employeeItem?.role.value,
                        ),

                        TypeSelector(
                          selectedNotifier: selectedEmployeeTypeNotifier,
                          field: listFileds[4],
                          preselectValue:
                              widget.args.employeeItem?.employee_type.value,
                        ),

                        WorkTypeSelector(
                          selectedNotifier: selectedWorkTypeNotifier,
                          field: listFileds[5],
                          preselectValue:
                              widget.args.employeeItem?.work_type.value,
                        ),

                        ShiftSelectorWidget(
                          selectedNotifier: selectedShiftNotifier,
                          field: listFileds[6],
                          preselectId: widget.args.employeeItem?.shift?.id
                              .toString(),
                        ),

                        buildSupervisor(),

                        ActiveSwitchWidget(isActiveNotifier: isActiveNotifier),

                        SubmitButton(
                          onPress: (bool isLoading) async =>
                              await createOrUpdateEmployee(isLoading),
                          isAdd: widget.args.employeeItem == null,
                        ) 
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Column buildSupervisor() {
    return Column(
      children: [
        BranchSelector(
          selectedNotifier: selectedBranchNotifier,
          field: listFileds[7],
          preselectId: widget.args.employeeItem?.branch?.id.toString(),
        ),
        ValueListenableBuilder(
          valueListenable: selectedRoleNotifier,
          builder: (context, roleValue, child) {
            return ValueListenableBuilder(
              valueListenable: selectedBranchNotifier,
              builder: (context, value, child) {

                 if (value.isNotEmpty && !RoleSelector.selectedIndexes.contains(selectedRoleNotifier.value.firstOrNull)) {

                  return Padding(
                    padding: const EdgeInsets.only(top: AppSizes.s20),
                    child: SupervisorSelectorWidget(
                      selectedBranchId: _selectedBranchId,
                      selectedBranchNotifier: selectedBranchNotifier,
                      selectedNotifier: selectedSupervisorNotifier,
                      preselectId: widget.args.employeeItem?.supervisor?.id
                          .toString(),
                    ),
                  );
                }
                 return SizedBox.shrink();
              },
            );
          },
        ),
      ],
    );
  }
}
