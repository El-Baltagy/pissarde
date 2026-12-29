import 'package:auto_route/auto_route.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_bar.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/home/controller/home_cubit.dart';
import 'package:newf/features/screens/home/data/model/leaves_record_pagination.dart';
import 'package:newf/features/screens/home/data/model/leaves_record_res/leaves_record_res.dart';
import 'package:newf/features/screens/home/data/model/leaves_records_req_param.dart';
import 'package:newf/features/screens/home/ui/leaves_records/widgets/leave_record_card_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

part 'leaves_records_base_state.dart';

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
                            Container(
                              height: 48,
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppPadding.p10,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.lightSurface,
                                borderRadius:
                                    BorderRadius.circular(AppSizes.r10),
                                border: Border.all(color: AppColors.cardBorder),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<LeaveRecordSearchType>(
                                  value: selectedSearchType,
                                  icon: const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    size: AppSizes.s18,
                                  ),
                                  style: AppTextStyles.font12Medium.copyWith(
                                    color: context.theme.colorScheme.onSurface,
                                  ),
                                  items: LeaveRecordSearchType.values
                                      .map(
                                        (type) => DropdownMenuItem(
                                          value: type,
                                          child: Text(type.labelKey.tr()),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: onSearchTypeChanged,
                                ),
                              ),
                            ),

                            // Search text field with regex validation
                            Expanded(
                              child: SizedBox(
                                height: 48,
                                child: StatefulBuilder(builder: (context, rebuild) => TextFormField(
                                  controller: searchController,
                                  keyboardType: searchKeyboardType,
                                  textInputAction: TextInputAction.search,
                                  onFieldSubmitted: (_) => onSubmitSearch(),
                                  style: AppTextStyles.font13Regular,
                                  decoration: InputDecoration(
                                    hintText: searchHintText,
                                    hintStyle:
                                    AppTextStyles.font12Regular.copyWith(
                                      color: AppColors.contractorGreyText,
                                    ),
                                    filled: true,
                                    fillColor: AppColors.lightSurface,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: AppPadding.p12,
                                      vertical: AppPadding.p10,
                                    ),
                                    suffixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (searchController.text.isNotEmpty)
                                          IconButton(
                                            icon: const Icon(
                                              Icons.close_rounded,
                                              size: AppSizes.s18,
                                            ),
                                            onPressed: onClearSearch,
                                          )
                                      ],
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius.circular(AppSizes.r10),
                                      borderSide: const BorderSide(
                                        color: AppColors.cardBorder,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius.circular(AppSizes.r10),
                                      borderSide: const BorderSide(
                                        color: AppColors.cardBorder,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius.circular(AppSizes.r10),
                                      borderSide: BorderSide(
                                        color: searchErrorText != null
                                            ? AppColors.primaryActionRed
                                            : context.theme.primaryColor,
                                      ),
                                    ),
                                  ),
                                  onChanged: (_) {
                                    if (searchErrorText != null) {
                                      setState(() => searchErrorText = null);
                                    } else {
                                      rebuild(() {});
                                      EasyDebounce.debounce(
                                        'search name',
                                        Duration(milliseconds: 800),
                                            () {
                                          if (!mounted) return;
                                          onSubmitSearch( );
                                        },
                                      );
                                    }
                                  },
                                )),
                              ),
                            ),

                            // Filter icon button with active badge
                            InkWell(
                              onTap: onOpenFilters,
                              borderRadius: BorderRadius.circular(AppSizes.r10),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    height: 48,
                                    width: 48,
                                    decoration: BoxDecoration(
                                      color: filterCount > 0
                                          ? context.theme.primaryColor
                                          : AppColors.roleSwitchBg,
                                      borderRadius:
                                          BorderRadius.circular(AppSizes.r10),
                                      border: Border.all(
                                        color: filterCount > 0
                                            ? context.theme.primaryColor
                                            : AppColors.cardBorder,
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.tune_rounded,
                                      color: filterCount > 0
                                          ? AppColors.roleSwitchSelectedBg
                                          : context.theme.primaryColor,
                                      size: AppSizes.s20,
                                    ),
                                  ),
                                  if (filterCount > 0)
                                    Positioned(
                                      top: -4,
                                      right: -4,
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                          color: AppColors.primaryActionRed,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Text(
                                          '$filterCount',
                                          style: AppTextStyles.font10SemiBold
                                              .copyWith(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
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
                        Wrap(
                          spacing: AppSizes.s6,
                          runSpacing: AppSizes.s6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (activeFilter.status != null &&
                                activeFilter.status!.isNotEmpty)
                              _activeChip(activeFilter.status!.tr()),
                            if (activeFilter.startDate != null &&
                                activeFilter.startDate!.isNotEmpty)
                              _activeChip(
                                '${'start_date'.tr()}: ${activeFilter.startDate}',
                              ),
                            if (activeFilter.endDate != null &&
                                activeFilter.endDate!.isNotEmpty)
                              _activeChip(
                                '${'end_date'.tr()}: ${activeFilter.endDate}',
                              ),
                            if (activeFilter.branchId != null)
                              _activeChip(
                                '${'branch'.tr()} #${activeFilter.branchId}',
                              ),
                            if (activeFilter.userId != null)
                              _activeChip(
                                '${'employee'.tr()} #${activeFilter.userId}',
                              ),
                            if (activeFilter.leaveTypeId != null)
                              _activeChip(
                                '${'leave_type'.tr()} #${activeFilter.leaveTypeId}',
                              ),
                            if (activeFilter.perPage != null &&
                                activeFilter.perPage != 20)
                              _activeChip(
                                '${'per_page'.tr()}: ${activeFilter.perPage}',
                              ),
                            TextButton(
                              onPressed: onClearAllFilters,
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppPadding.p8,
                                  vertical: 0,
                                ),
                                minimumSize: const Size(0, 28),
                              ),
                              child: Text(
                                'reset_filters'.tr(),
                                style: AppTextStyles.font11Bold.copyWith(
                                  color: AppColors.primaryActionRed,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),

                const Divider(height: 1, color: AppColors.cardBorder),

                // Paginated records list
                Expanded(
                  child: BlocSelector<HomeCubit, HomeState, BaseEmit?>(
                    selector: (state) => state is HomeLoaded
                        ? state.getLeavesRecordsState
                        : null,
                    builder: (context, emit) {
                      LeavesRecordRes? data;
                      if (emit is Success<LeavesRecordRes>) {
                        data = emit.data;
                      } else if (emit is Loading<LeavesRecordRes>) {
                        data = emit.item;
                      }
                      final pagination = data?.pagination;
                      final items = data?.data ?? [];
                      final isInitialLoading =
                          data == null && emit is! ErrorState;

                      return SmartRefresher(
                        controller: refreshController,
                        header: const MaterialClassicHeader(),
                        onRefresh: () async =>
                            await _loadData(Reload()).whenComplete(() {
                          refreshController.loadComplete();
                          refreshController.refreshCompleted();
                        }),
                        onLoading: () async {
                          if (pagination == null) {
                            refreshController.loadComplete();
                            return;
                          }
                          await homeCubit.getLeavesRecordsFunc(
                            pagination.toGetPaginationInfo(data),
                            parameter: activeFilter.copyWith(
                              page: pagination.current_page,
                            ),
                          );
                          refreshController.loadComplete();
                        },
                        enablePullUp: pagination != null &&
                            pagination.current_page < pagination.last_page,
                        footer: CustomFooter(
                          height: 50,
                          builder: (BuildContext context, LoadStatus? mode) {
                            if (mode == LoadStatus.loading) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                        child: isInitialLoading
                            ? const CustomScrollView(
                                slivers: [
                                  SliverFillRemaining(
                                    hasScrollBody: false,
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                ],
                              )
                            : (emit is ErrorState && data == null)
                                ? CustomScrollView(
                                    slivers: [
                                      SliverFillRemaining(
                                        hasScrollBody: false,
                                        child: Center(
                                          child: Padding(
                                            padding: const EdgeInsets.all(
                                              AppPadding.p16,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              spacing: AppSizes.s12,
                                              children: [
                                                Text(
                                                  emit.failure.message,
                                                  style: AppTextStyles
                                                      .font14Regular
                                                      .copyWith(
                                                    color: AppColors
                                                        .primaryActionRed,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                ElevatedButton.icon(
                                                  onPressed: () =>
                                                      _loadData(Reload()),
                                                  icon: const Icon(
                                                    Icons.refresh_rounded,
                                                    size: AppSizes.s18,
                                                  ),
                                                  label: Text('retry'.tr()),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : items.isEmpty
                                    ? CustomScrollView(
                                        slivers: [
                                          SliverFillRemaining(
                                            hasScrollBody: false,
                                            child: Center(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                spacing: AppSizes.s12,
                                                children: [
                                                  const Icon(
                                                    Icons.event_busy_outlined,
                                                    size: 64,
                                                    color: AppColors
                                                        .contractorGreyText,
                                                  ),
                                                  Text(
                                                    'no_leave_records'.tr(),
                                                    style: AppTextStyles
                                                        .font14Regular
                                                        .copyWith(
                                                      color: AppColors
                                                          .contractorGreyText,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : ListView.separated(
                                        padding:
                                            const EdgeInsets.all(AppPadding.p16),
                                        itemCount: items.length,
                                        separatorBuilder: (_, __) =>
                                            const SizedBox(
                                                height: AppSizes.s12),
                                        itemBuilder: (_, i) =>
                                            LeaveRecordCardWidget(
                                          item: items[i],
                                        ),
                                      ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _activeChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p8,
        vertical: AppPadding.p4,
      ),
      decoration: BoxDecoration(
        color: AppColors.roleSwitchBg,
        borderRadius: BorderRadius.circular(AppSizes.r8),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Text(
        label,
        style: AppTextStyles.font11Bold.copyWith(
          color: context.theme.primaryColor,
        ),
      ),
    );
  }
}
