import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/employees/controller/employees_cubit.dart';
import 'package:newf/features/screens/employees/data/model/employees/get_all_employees_res/get_all_employees_res.dart'
    as employees_model;
import 'package:newf/features/screens/employees/data/model/list_employees_param.dart';
import 'package:newf/features/screens/employees/data/model/pagination.dart';
import 'package:newf/features/screens/employees/ui/AddEditEmloyee/widgets/BottomSheetSelector.dart';
import 'package:newf/features/screens/requests/controller/requests_cubit.dart';
import 'package:newf/features/screens/requests/data/model/get_leaves_types_res/get_leaves_types_res.dart';
import 'package:newf/features/screens/requests/data/model/get_my_leaves_requests_res/get_my_leaves_requests_res.dart';
import 'package:newf/features/screens/requests/data/model/my_leave_requests_req_param.dart';
import 'package:newf/features/screens/requests/data/model/pagination.dart';
import 'package:newf/features/screens/requests/ui/requests/leave_balances/leave_request_card_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../core/shared/widgets/app_bar.dart';

part 'requests_my_requests_base_state.dart';
part 'widgets/my_requests_date_filter_chip.dart';
part 'widgets/my_requests_employee_selector.dart';
part 'widgets/my_requests_filters_section.dart';
part 'widgets/my_requests_leave_type_selector.dart';
part 'widgets/my_requests_list_section.dart';

/// Standalone wrapper feature widget displaying leave requests with filters
/// (`start_date`, `end_date`, `leave_id`, and role-gated `user_id`),
/// pull-to-refresh, and pagination.
///
/// Implements [AutoRouteWrapper] so it can be used directly as a route or
/// embedded inside another screen with or without pre-provided cubits.

class RequestsMyRequestsTabWidget extends StatefulWidget
    implements AutoRouteWrapper {
  const RequestsMyRequestsTabWidget({
    super.key,
    this.refreshController,
    this.requestsCubit,
    this.employeesCubit,
    this.onRefresh,
    this.onFilterChanged,
  });

  final RefreshController? refreshController;
  final RequestsCubit? requestsCubit;
  final EmployeesCubit? employeesCubit;
  final Future<void> Function()? onRefresh;
  final ValueChanged<MyLeaveRequestsReqParam>? onFilterChanged;

  /// Provides [RequestsCubit] and role-gated [EmployeesCubit] for standalone usage.
  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RequestsCubit>(
          create: (context) => AppLocator()()(),
        ),
        if (StorageHelper.isAdminOrHrOrSupervisor)
          BlocProvider<EmployeesCubit>(
            create: (context) => AppLocator()()(),
          ),
      ],
      child: this,
    );
  }

  @override
  State<RequestsMyRequestsTabWidget> createState() =>
      _RequestsMyRequestsTabWidgetState();
}

class _RequestsMyRequestsTabWidgetState extends RequestsMyRequestsBaseState {
  @override
  Widget build(BuildContext context) {
    final requestsCubit = _resolvedRequestsCubit;
    final employeesCubit = _resolvedEmployeesCubit;

    return
      // false?Scaffold(
      // backgroundColor: AppColors.lightSurface,
      // appBar: CustomAppBar(title: 'requests_history'.tr()),
      // body: SafeArea(
      //   child: buildBody(requestsCubit, employeesCubit)
      // ),
    // ):
    buildBody(requestsCubit, employeesCubit)
    ;
  }

  Semantics buildBody(RequestsCubit requestsCubit, EmployeesCubit? employeesCubit) {
    return Semantics(
    label: 'My leave requests',
    child: Column(
      children: [
        _MyRequestsFiltersSection(
          isExpanded: _isFiltersExpanded,
          hasActiveFilters: _hasActiveFilters,
          startDateText: _startDate != null
              ? RequestsMyRequestsBaseState._apiDateFormat.format(_startDate!)
              : null,
          endDateText: _endDate != null
              ? RequestsMyRequestsBaseState._apiDateFormat.format(_endDate!)
              : null,
          onToggleExpanded: () =>
              setState(() => _isFiltersExpanded = !_isFiltersExpanded),
          onResetFilters: _resetFilters,
          onPickStartDate: () => _pickDate(isStart: true),
          onClearStartDate:
              _startDate != null ? () => _clearDate(isStart: true) : null,
          onPickEndDate: () => _pickDate(isStart: false),
          onClearEndDate:
              _endDate != null ? () => _clearDate(isStart: false) : null,
          requestsCubit: requestsCubit,
          selectedLeaveTypeNotifier: _selectedLeaveTypeNotifier,
          onLeaveTypeChoicesUpdated: (choices) =>
              _leaveTypeChoices = choices,
          employeesCubit: _canFilterByEmployee ? employeesCubit : null,
          selectedEmployeeNotifier: _selectedEmployeeNotifier,
          onEmployeeChoicesUpdated: (choices) =>
              _employeeChoices = choices,
        ),
        Expanded(
          child: _MyRequestsListSection(
            refreshController: _effectiveRefreshController,
            requestsCubit: requestsCubit,
            onRefresh: _handleRefresh,
            onLoadMore: (data, pagination) =>
                _handleLoadMore(data, pagination),
          ),
        ),
      ],
    ),
  );
  }
}
