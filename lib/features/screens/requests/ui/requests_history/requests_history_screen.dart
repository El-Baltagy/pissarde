import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/features/screens/employees/controller/employees_cubit.dart';
import 'package:newf/features/screens/requests/controller/requests_cubit.dart';
import 'package:newf/features/screens/requests/ui/requests/my_requests/requests_my_requests_tab_widget.dart';

/// Standalone screen hosting [RequestsMyRequestsTabWidget] with its own
/// app bar and cubit providers.
@RoutePage()
class RequestsHistoryPage extends StatelessWidget implements AutoRouteWrapper {
  const RequestsHistoryPage({super.key, required this.args});

  final RequestsHistoryRouteArgs args;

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
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Requests History Screen',
      child: Scaffold(
        backgroundColor: AppColors.lightSurface,
        appBar: CustomAppBar(title: 'requests_history'.tr()),
        body: const SafeArea(
          child: RequestsMyRequestsTabWidget(),
        ),
      ),
    );
  }
}
