import 'package:auto_route/auto_route.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/home/controller/home_cubit.dart';
import 'package:newf/features/screens/home/data/model/leaves_record_pagination.dart';
import 'package:newf/features/screens/home/data/model/leaves_record_res/leaves_record_res.dart';
import 'package:newf/features/screens/home/data/model/leaves_records_req_param.dart';
import 'package:newf/features/screens/home/ui/leaves_records/leaves_records_filter_screen.dart';
import 'package:newf/features/screens/home/ui/leaves_records/widgets/leave_record_card_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

part 'leaves_records_base_state.dart';
part 'widgets/leaves_records_search_type_dropdown.dart';
part 'widgets/leaves_records_search_field.dart';
part 'widgets/leaves_records_filter_button.dart';
part 'widgets/leaves_records_active_filters_bar.dart';
part 'widgets/leaves_records_list_section.dart';
part 'widgets/leaves_records_loading_view.dart';
part 'widgets/leaves_records_error_view.dart';
part 'widgets/leaves_records_empty_view.dart';

@RoutePage()
class LeavesRecordsPage extends StatefulWidget implements AutoRouteWrapper {
  const LeavesRecordsPage({super.key, required this.args});

  final LeavesRecordsRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider.value(value: args.homeCubit, child: this);
  }

  @override
  State<LeavesRecordsPage> createState() => _LeavesRecordsPageState();
}

class _LeavesRecordsPageState extends LeavesRecordsPageBaseState {
  @override
  Widget build(BuildContext context) {
    final filterCount = activeFilter.activeFiltersCount;

    return BlocListener<HomeCubit, HomeState>(
      listener: _listener,
      child: Scaffold(
        backgroundColor: AppColors.lightSurface,
        appBar: CustomAppBar(title: 'leave_records'.tr()),
        body: Semantics(
          label: 'Leave Records Screen',
          child: SafeArea(
            child: Column(
              children: [
                // Search row + filter icon button
                Container(
                  color: AppColors.cardBackground,
                  padding: const EdgeInsets.all(AppPadding.p16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSizes.s8,
                    children: [
                      Form(
                        key: searchFormKey,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: AppSizes.s8,
                          children: [
                            // Search mode dropdown (name / phone / email)
                            Expanded(
                              flex: 5,
                              child: _LeavesRecordsSearchTypeDropdown(
                                selectedSearchType: selectedSearchType,
                                onChanged: onSearchTypeChanged,
                              ),
                            ),

                            // Search text field with regex validation
                            Expanded(
                              flex: 6,
                              child: _LeavesRecordsSearchField(
                                controller: searchController,
                                keyboardType: selectedSearchType.getLeaveRecordSearchData.textInputType ,
                                errorText: searchErrorText,
                                onSubmitted: onSubmitSearch,

                                onClear: onClearSearch,
                                onClearError: () =>
                                    setState(() => searchErrorText = null),
                                onDebouncedSearch: onSubmitSearch,
                                inputFormatters: selectedSearchType.getLeaveRecordSearchData.inputFormatters,
                              ),
                            ),

                            // Filter icon button with active badge
                            _LeavesRecordsFilterButton(
                              filterCount: filterCount,
                              onTap: onOpenFilters,
                            ),
                          ],
                        ),
                      ),
                      if (searchErrorText != null)
                        Text(
                          searchErrorText!,
                          style: AppTextStyles.font11Regular.copyWith(
                            color: AppColors.primaryActionRed,
                          ),
                        ),
                      if (filterCount > 0)
                        _LeavesRecordsActiveFiltersBar(
                          activeFilter: activeFilter,
                          onClearAllFilters: onClearAllFilters
                        ),
                    ],
                  ),
                ),

                const Divider(height: 1, color: AppColors.cardBorder),

                // Paginated records list
                Expanded(
                  child: _LeavesRecordsListSection(
                    refreshController: refreshController,
                    activeFilter: activeFilter,
                    enableRefresh: searchErrorText==null,
                    homeCubit: homeCubit,
                    onReload: () => _loadData(Reload()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
