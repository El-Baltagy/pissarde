import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/shared/widgets/ticker_text.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/branches/controller/branches_cubit.dart';
import 'package:newf/features/screens/branches/data/model/branches/get_branches_list/branches_list.dart';

/// Filter row containing branch and attendance type selectors.
class AttendanceRecordsFiltersWidget extends StatelessWidget {
  const AttendanceRecordsFiltersWidget({
    super.key,
    required this.selectedBranchId,
    required this.selectedType,
    required this.onBranchChanged,
    required this.onTypeChanged,
  });

  final int? selectedBranchId;
  final String? selectedType;
  final ValueChanged<int?> onBranchChanged;
  final ValueChanged<String?> onTypeChanged;

  static final List<({String? value, String labelKey})> _typeOptions = [
    (value: null, labelKey: 'all'),
    (value: 'present', labelKey: 'status_present'),
    (value: 'early_leave', labelKey: 'early_leave'),
    (value: 'late', labelKey: 'status_late'),
    (value: 'absent', labelKey: 'status_absent'),

  ];

  String _selectedTypeLabel() {
    final match = _typeOptions.where((opt) => opt.value == selectedType);
    return (match.isNotEmpty ? match.first.labelKey : 'all').tr();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppPadding.p16,
        AppPadding.p8,
        AppPadding.p16,
        AppPadding.p4,
      ),
      child: Row(
        spacing: AppSizes.s10,
        children: [
          Expanded(
            child: BlocSelector<BranchesCubit, BranchesState, BaseEmit?>(
              selector: (state) =>
                  state is BranchesLoaded ? state.getListBranchesState : null,
              builder: (context, branchState) {
                final branches = branchState is Success<BranchesList>
                    ? branchState.data?.data ?? <DataItem>[]
                    : <DataItem>[];

                final selectedBranch = selectedBranchId == null
                    ? null
                    : branches
                          .where((b) => b.id == selectedBranchId)
                          .firstOrNull;

                final branchOptions = <({int? value, String label})>[
                  (value: null, label: 'all_branches'.tr()),
                  ...branches.map((b) => (value: b.id, label: b.name)),
                ];

                return _FilterCard(
                  icon: Icons.apartment_rounded,
                  label: 'branch'.tr(),
                  value: selectedBranch?.name ?? 'all_branches'.tr(),
                  onTap: () => _showFilterSheet<int?>(
                    context: context,
                    title: 'branch'.tr(),
                    selectedValue: selectedBranchId,
                    options: branchOptions,
                    onSelected: onBranchChanged,
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: _FilterCard(
              icon: Icons.filter_list_rounded,
              label: 'status'.tr(),
              value: _selectedTypeLabel(),
              onTap: () => _showFilterSheet<String?>(
                context: context,
                title: 'status'.tr(),
                selectedValue: selectedType,
                options: _typeOptions
                    .map((opt) => (value: opt.value, label: opt.labelKey.tr()))
                    .toList(),
                onSelected: onTypeChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showFilterSheet<T>({
    required BuildContext context,
    required String title,
    required T selectedValue,
    required List<({T value, String label})> options,
    required ValueChanged<T> onSelected,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.r20),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(sheetContext).size.height * 0.55,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: AppSizes.s12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.cardBorder,
                    borderRadius: BorderRadius.circular(AppSizes.r4),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppPadding.p16,
                    AppPadding.p16,
                    AppPadding.p16,
                    AppPadding.p8,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      title,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: Theme.of(sheetContext).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const Divider(height: 1, color: AppColors.cardBorder),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (_, index) {
                      final option = options[index];
                      final isSelected = option.value == selectedValue;
                      return ListTile(
                        title: Text(
                          option.label,
                          style: AppTextStyles.font14Regular.copyWith(
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: isSelected
                                ? Theme.of(sheetContext).primaryColor
                                : Theme.of(sheetContext).colorScheme.onSurface,
                          ),
                        ),
                        trailing: isSelected
                            ? Icon(
                                Icons.check_rounded,
                                color: Theme.of(sheetContext).primaryColor,
                              )
                            : null,
                        onTap: () {
                          Navigator.of(sheetContext).pop();
                          onSelected(option.value);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FilterCard extends StatelessWidget {
  const _FilterCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.r12),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p12,
          vertical: AppPadding.p10,
        ),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppSizes.r12),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          spacing: AppSizes.s8,
          children: [
            Container(
              padding: const EdgeInsets.all(AppPadding.p6),
              decoration: BoxDecoration(
                color: AppColors.roleSwitchBg,
                borderRadius: BorderRadius.circular(AppSizes.r8),
              ),
              child: Icon(
                icon,
                color: Theme.of(context).primaryColor,
                size: AppSizes.s18,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSizes.s2,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.font11Regular.copyWith(
                      color: AppColors.contractorGreyText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  TickerText(
                    child: Text(
                      value,
                      style: AppTextStyles.font12Medium.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: AppSizes.s18,
              color: AppColors.contractorGreyText,
            ),
          ],
        ),
      ),
    );
  }
}
