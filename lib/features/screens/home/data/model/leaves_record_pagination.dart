import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/features/screens/home/data/model/leaves_record_res/leaves_record_res.dart';

class LeavesRecordPagination {
  const LeavesRecordPagination({
    required this.current_page,
    required this.last_page,
    required this.total,
  });

  final int current_page;
  final int last_page;
  final int total;

  PaginationInfo<T> toGetPaginationInfo<T>(T? oldDataToCombine) =>
      PaginationInfo<T>(
        currentPage: current_page,
        lastPage: last_page,
        oldDataToCombine: oldDataToCombine,
      );
}

extension LeavesRecordResPagination on LeavesRecordRes {
  LeavesRecordPagination get pagination => LeavesRecordPagination(
        current_page: current_page,
        last_page: last_page,
        total: total,
      );
}
