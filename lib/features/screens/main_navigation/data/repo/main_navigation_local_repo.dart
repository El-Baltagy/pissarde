import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/features/screens/main_navigation/data/repo/base_main_navigation_repo.dart';

/// Concrete local implementation of [BaseMainNavigationRepo].
class MainNavigationLocalRepo implements BaseMainNavigationRepo {
  // ignore: unused_field
  final BaseLocalRepo _localRepo;
  MainNavigationLocalRepo(this._localRepo);
}
