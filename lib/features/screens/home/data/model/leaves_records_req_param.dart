import 'package:flutter/Material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/constants/AppRegEx.dart';

/// Supported search modes for leave records, each with its own regex rule.
enum LeaveRecordSearchType { name, phone, email }

class LeaveRecordSearchData {
  final String labelKey, invalidErrorKey;
  final IconData iconData;
  final RegExp regExp;
  final TextInputType textInputType;
  final List<TextInputFormatter> inputFormatters;
  LeaveRecordSearchData({
    /// Localization key for the dropdown label.
    required this.labelKey,

    /// Localization key for invalid input message.
    required this.invalidErrorKey,
    required this.iconData,
    required this.textInputType,
    required this.inputFormatters,

    /// Regular expression validating input for this search mode.
    required this.regExp,
  });
}

extension LeaveRecordSearchTypeX on LeaveRecordSearchType {
  LeaveRecordSearchData get getLeaveRecordSearchData {
    switch (this) {
      case LeaveRecordSearchType.name:
        return .new(
          labelKey: 'name',
          textInputType: .name,
          inputFormatters: [],
          invalidErrorKey: 'invalid_search_name',
          iconData: Icons.text_fields_sharp,
          regExp: RegExp(r'^[\p{L}\s]{2,}$', unicode: true),
        );

      case LeaveRecordSearchType.phone:
        return .new(
          labelKey: 'phone',
          inputFormatters:  [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(11)
          ],
          textInputType: .phone,
          invalidErrorKey: 'invalid_search_phone',
          iconData: Icons.phone,
          regExp: AppRegEx.regExpValidPhone,
        );

      case LeaveRecordSearchType.email:
        return .new(
          labelKey: 'email',
          inputFormatters: [],
          textInputType: .emailAddress,
          invalidErrorKey: 'invalid_search_email',
          iconData: Icons.alternate_email,
          regExp: AppRegEx.regExpValidEmail,
        );
    }
  }
}

/// Query parameters for `GET /api/leaves/records`.
class LeavesRecordsReqParam {
  const LeavesRecordsReqParam({
    this.page,
    this.status,
    this.leaveTypeId,
    this.leaveTypeName,
    this.userId,
    this.userName,
    this.branchId,
    this.branchName,
    this.startDate,
    this.endDate,
    this.search,
    this.perPage = 20,
  });

  final int? page;
  final String? status;
  final int? leaveTypeId;
  final String? leaveTypeName;
  final int? userId;
  final String? userName;
  final int? branchId;
  final String? branchName;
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
    String? leaveTypeName,
    bool clearLeaveTypeName = false,
    int? userId,
    bool clearUserId = false,
    String? userName,
    bool clearUserName = false,
    int? branchId,
    bool clearBranchId = false,
    String? branchName,
    bool clearBranchName = false,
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
      leaveTypeName: clearLeaveTypeName
          ? null
          : (leaveTypeName ?? this.leaveTypeName),
      userId: clearUserId ? null : (userId ?? this.userId),
      userName: clearUserName ? null : (userName ?? this.userName),
      branchId: clearBranchId ? null : (branchId ?? this.branchId),
      branchName: clearBranchName ? null : (branchName ?? this.branchName),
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
