/// Query parameters for fetching leave balances filtered by year and optional date range.
class LeaveBalancesReqParam {
  final String year;
  final String? fromDate;
  final String? toDate;

  const LeaveBalancesReqParam({
    required this.year,
    this.fromDate,
    this.toDate,
  });

  /// Builds parameters spanning from the first day of [fromMonth] to the last day of [toMonth] in [year].
  factory LeaveBalancesReqParam.fromMonthRange({
    required int year,
    required int fromMonth,
    required int toMonth,
  }) {
    final safeFrom = fromMonth.clamp(1, 12);
    final safeTo = toMonth.clamp(safeFrom, 12);
    final lastDay = DateTime(year, safeTo + 1, 0).day;
    final fromStr = '$year-${safeFrom.toString().padLeft(2, '0')}-01';
    final toStr =
        '$year-${safeTo.toString().padLeft(2, '0')}-${lastDay.toString().padLeft(2, '0')}';
    return LeaveBalancesReqParam(
      year: year.toString(),
      fromDate: fromStr,
      toDate: toStr,
    );
  }

  /// Serializes query parameters for the leave balances API.
  Map<String, dynamic> toJsonParameters() => {
        'year': year,
        if (fromDate != null) 'from_date': fromDate,
        if (toDate != null) 'to_date': toDate,
      };

  Map<String, dynamic> toJson() => toJsonParameters();
}
