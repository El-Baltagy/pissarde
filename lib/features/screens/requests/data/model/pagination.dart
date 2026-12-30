import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/features/screens/requests/data/model/get_my_leaves_requests_res/get_my_leaves_requests_res.dart';

/// Lightweight pagination info derived from [GetMyLeavesRequestsRes].
class PaginationData {
  const PaginationData({
    required this.current_page,
    required this.last_page,
    required this.per_page,
    required this.total,
  });

  final int current_page;
  final int last_page;
  final int per_page;
  final int total;

  PaginationInfo<T> toGetPaginationInfo<T>(T? oldDataToCombine) =>
      PaginationInfo<T>(
        currentPage: current_page,
        lastPage: last_page,
        oldDataToCombine: oldDataToCombine,
      );
}

extension MyLeaveRequestsPagination on GetMyLeavesRequestsRes {
  PaginationData get pagination => PaginationData(
        current_page: current_page,
        last_page: last_page,
        per_page: per_page,
        total: total,
      );
}
