/// Supported search modes for leave records, each with its own regex rule.
enum LeaveRecordSearchType {
  name,
  phone,
  email,
}

extension LeaveRecordSearchTypeX on LeaveRecordSearchType {
  /// Regular expression validating input for this search mode.
  RegExp get regex {
    switch (this) {
      case LeaveRecordSearchType.name:
        return RegExp(r'^[\p{L}\s]{2,}$', unicode: true);
      case LeaveRecordSearchType.phone:
        return RegExp(r'^\+?[0-9]{7,15}$');
      case LeaveRecordSearchType.email:
        return RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]{2,}$');
    }
  }

  /// Localization key for the dropdown label.
  String get labelKey {
    switch (this) {
      case LeaveRecordSearchType.name:
        return 'name';
      case LeaveRecordSearchType.phone:
        return 'phone';
      case LeaveRecordSearchType.email:
        return 'email';
    }
  }

  /// Localization key for invalid input message.
  String get invalidErrorKey {
    switch (this) {
      case LeaveRecordSearchType.name:
        return 'invalid_search_name';
      case LeaveRecordSearchType.phone:
        return 'invalid_search_phone';
      case LeaveRecordSearchType.email:
        return 'invalid_search_email';
    }
  }
}

/// Query parameters for `GET /api/leaves/records`.
class LeavesRecordsReqParam {
  const LeavesRecordsReqParam({
    this.page,
    this.status,
    this.leaveTypeId,
    this.userId,
    this.branchId,
    this.startDate,
    this.endDate,
    this.search,
    this.perPage = 20,
  });

  final int? page;
  final String? status;
  final int? leaveTypeId;
  final int? userId;
  final int? branchId;
  final String? startDate;
  final String? endDate;
  final String? search;
  final int? perPage;

  /// Number of active filter parameters excluding `search` and `page`.
  int get activeFiltersCount {
    var count = 0;
    if (status != null && status!.isNotEmpty) count++;
    if (leaveTypeId != null) count++;
    if (userId != null) count++;
    if (branchId != null) count++;
    if (startDate != null && startDate!.isNotEmpty) count++;
    if (endDate != null && endDate!.isNotEmpty) count++;
    if (perPage != null && perPage != 20) count++;
    return count;
  }

  LeavesRecordsReqParam copyWith({
    int? page,
    bool clearPage = false,
    String? status,
    bool clearStatus = false,
    int? leaveTypeId,
    bool clearLeaveTypeId = false,
    int? userId,
    bool clearUserId = false,
    int? branchId,
    bool clearBranchId = false,
    String? startDate,
    bool clearStartDate = false,
    String? endDate,
    bool clearEndDate = false,
    String? search,
    bool clearSearch = false,
    int? perPage,
  }) {
    return LeavesRecordsReqParam(
      page: clearPage ? null : (page ?? this.page),
      status: clearStatus ? null : (status ?? this.status),
      leaveTypeId: clearLeaveTypeId ? null : (leaveTypeId ?? this.leaveTypeId),
      userId: clearUserId ? null : (userId ?? this.userId),
      branchId: clearBranchId ? null : (branchId ?? this.branchId),
      startDate: clearStartDate ? null : (startDate ?? this.startDate),
      endDate: clearEndDate ? null : (endDate ?? this.endDate),
      search: clearSearch ? null : (search ?? this.search),
      perPage: perPage ?? this.perPage,
    );
  }

  Map<String, dynamic> toJsonParameters() {
    final safePerPage = (perPage ?? 20).clamp(1, 100);
    return {
      if (page != null) 'page': page! + 1,
      if (status != null && status!.isNotEmpty) 'status': status,
      if (leaveTypeId != null) 'leave_type_id': leaveTypeId,
      if (userId != null) 'user_id': userId,
      if (branchId != null) 'branch_id': branchId,
      if (startDate != null && startDate!.isNotEmpty) 'start_date': startDate,
      if (endDate != null && endDate!.isNotEmpty) 'end_date': endDate,
      if (search != null && search!.trim().isNotEmpty) 'search': search!.trim(),
      'per_page': safePerPage,
    };
  }
}
