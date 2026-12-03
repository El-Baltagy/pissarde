/// Query parameters for fetching paginated leave requests.
class MyLeaveRequestsReqParam {
  final String? status;
  final int? page;

  const MyLeaveRequestsReqParam({
    this.status,
    this.page,
  });

  /// Serializes query parameters (`page + 1` converts 1-based current_page to next page).
  Map<String, dynamic> toJsonParameters() => {
        if (status != null && status!.isNotEmpty) 'status': status,
        if (page != null) 'page': page! + 1,
      };

  Map<String, dynamic> toJson() => toJsonParameters();
}
