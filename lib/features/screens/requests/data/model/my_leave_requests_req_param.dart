/// Query parameters for fetching paginated leave requests (`GET /api/leaves/my-requests`).
class MyLeaveRequestsReqParam {
  final String? status;
  final int? page;
  final String? startDate;
  final String? endDate;
  final String? leaveId;
  final String? userId;

  const MyLeaveRequestsReqParam({
    this.status,
    this.page,
    this.startDate,
    this.endDate,
    this.leaveId,
    this.userId,
  });

  /// Returns a copy with updated filter fields.
  MyLeaveRequestsReqParam copyWith({
    String? status,
    int? page,
    bool clearPage = false,
    String? startDate,
    bool clearStartDate = false,
    String? endDate,
    bool clearEndDate = false,
    String? leaveId,
    bool clearLeaveId = false,
    String? userId,
    bool clearUserId = false,
  }) {
    return MyLeaveRequestsReqParam(
      status: status ?? this.status,
      page: clearPage ? null : (page ?? this.page),
      startDate: clearStartDate ? null : (startDate ?? this.startDate),
      endDate: clearEndDate ? null : (endDate ?? this.endDate),
      leaveId: clearLeaveId ? null : (leaveId ?? this.leaveId),
      userId: clearUserId ? null : (userId ?? this.userId),
    );
  }

  /// Serializes query parameters (`page + 1` converts 1-based current_page to next page).
  Map<String, dynamic> toJsonParameters() => {
        if (status != null && status!.isNotEmpty) 'status': status,
        if (page != null) 'page': page! + 1,
        if (startDate != null && startDate!.isNotEmpty) 'start_date': startDate,
        if (endDate != null && endDate!.isNotEmpty) 'end_date': endDate,
        if (leaveId != null && leaveId!.isNotEmpty) 'leave_id': leaveId,
        if (userId != null && userId!.isNotEmpty) 'user_id': userId,
      };

  Map<String, dynamic> toJson() => toJsonParameters();
}
