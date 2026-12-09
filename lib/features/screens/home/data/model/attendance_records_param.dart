class AttendanceRecordsParam {
  const AttendanceRecordsParam({
    this.page,
    this.startDate,
    this.endDate,
    this.perPage = 15,
  });

  final int? page;
  final String? startDate;
  final String? endDate;
  final int perPage;

  Map<String, dynamic> toJsonParameters() => {
        if (page != null) 'page': page! + 1,
        if (startDate != null && startDate!.isNotEmpty) 'start_date': startDate,
        if (endDate != null && endDate!.isNotEmpty) 'end_date': endDate,
        'per_page': perPage,
      };
}
