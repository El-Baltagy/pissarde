part of '../home_screen.dart';

/// Displays attendance navigation options inside [HomePage] as a list or grid.
class ListOptionsAttendance extends StatelessWidget {
  const ListOptionsAttendance({
    super.key,
    required this.homeCubit,
    this.isGrid = false,
  });

  final HomeCubit homeCubit;
  final bool isGrid;

  @override
  Widget build(BuildContext context) {
    final List<({IconData icon, String title, VoidCallback onTap})> items = [
      (
        icon: Icons.celebration_outlined,
        title: 'official_holidays'.tr(),
        onTap: () => context.router.push(
          OfficialHolidaysRoute(args: OfficialHolidaysRouteArgs()),
        ),
      ),
      if (StorageHelper.isAdmin)
        (
          icon: Icons.assignment_outlined,
          title: 'requests_history'.tr(),
          onTap: () => context.router.push(
            RequestsHistoryRoute(args: RequestsHistoryRouteArgs()),
          ),
        )
      else ...[
        (
          icon: Icons.today_outlined,
          title: 'attendance_today'.tr(),
          onTap: () => context.router.push(
            AttendanceTodayRoute(args: AttendanceTodayRouteArgs(homeCubit)),
          ),
        ),

        (
          icon: Icons.edit_calendar_outlined,
          title: 'btn_request_correction'.tr(),
          onTap: () => context.router.push(
            CreateAttendanceCorrectionRoute(
              args: CreateAttendanceCorrectionRouteArgs(homeCubit),
            ),
          ),
        ),
        (
          icon: Icons.history_outlined,
          title: 'attendance_history'.tr(),
          onTap: () => context.router.push(
            AttendanceHistoryRoute(args: AttendanceHistoryRouteArgs(homeCubit)),
          ),
        ),
      ],

      if (StorageHelper.isAdminOrHr)
        (
          icon: Icons.qr_code_2_outlined,
          title: 'rotate_branch_qr'.tr(),
          onTap: () => context.router.push(
            RotateBranchQrRoute(args: RotateBranchQrRouteArgs(homeCubit)),
          ),
        ),

      if (StorageHelper.isAdminOrHrOrSupervisor) ...[
        (
          icon: Icons.event_note_outlined,
          title: 'leave_records'.tr(),
          onTap: () => context.router.push(
            LeavesRecordsRoute(args: LeavesRecordsRouteArgs(homeCubit)),
          ),
        ),
        (
          icon: Icons.fact_check_outlined,
          title: 'list_attendance_corrections'.tr(),
          onTap: () => context.router.push(
            AttendanceCorrectionsRoute(args: AttendanceCorrectionsRouteArgs()),
          ),
        ),
        (
          icon: Icons.qr_code_scanner_outlined,
          title: 'check_qr_branch_validation'.tr(),
          onTap: () => context.router.push(
            QrBranchValidationRoute(
              args: QrBranchValidationRouteArgs(homeCubit),
            ),
          ),
        ),
      ],

      if (StorageHelper.isDutyEmployee)
        (
          icon: Icons.person_add_alt_1_outlined,
          title: 'check_in_instead_of_another_employee'.tr(),
          onTap: () => context.router.push(
            CheckInForEmployeeRoute(
              args: CheckInForEmployeeRouteArgs(homeCubit),
            ),
          ),
        ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        child: isGrid
            ? _buildOptionsGrid(context, items)
            : ContainerListWidget(
                key: const ValueKey('options_list'),
                items: items,
              ),
      ),
    );
  }

  /// Builds the 2-column grid layout for attendance options.
  Widget _buildOptionsGrid(
    BuildContext context,
    List<({IconData icon, String title, VoidCallback onTap})> items,
  ) {
    return AutoHeightGridView(
      key: const ValueKey('options_grid'),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      padding: EdgeInsets.all(0),
      builder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: item.onTap,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          child: EntranceFader(
            delay: Duration(milliseconds: 200 * index),
            child: Container(
              padding: const EdgeInsets.all(AppPadding.p12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(AppSizes.r14),
                border: Border.all(
                  color: AppColors.cardBorder,
                  width: AppSizes.s1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSizes.s10,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppPadding.p10),
                    decoration: BoxDecoration(
                      color: AppColors.roleSwitchBg,
                      borderRadius: BorderRadius.circular(AppSizes.r12),
                    ),
                    child: Icon(
                      item.icon,
                      color: context.theme.primaryColor,
                      size: AppSizes.s24,
                    ),
                  ),
                  TickerText(
                    child: Text(
                      // '//////////////////////////////////////////',
                      item.title,
                      style: AppTextStyles.font13Medium,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
