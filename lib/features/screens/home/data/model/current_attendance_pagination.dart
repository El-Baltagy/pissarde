import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/features/screens/home/data/model/get_currenttendance_users/get_currenttendance_users.dart';

class CurrentAttendancePagination {
  const CurrentAttendancePagination({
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

extension CurrentAttendanceUsersPagination on GetCurrenttendanceUsers {
  CurrentAttendancePagination get pagination => CurrentAttendancePagination(
        current_page: meta.current_page,
        last_page: meta.last_page,
        total: meta.total,
      );
}
