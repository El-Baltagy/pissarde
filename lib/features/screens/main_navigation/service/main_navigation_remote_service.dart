import 'package:newf/features/screens/main_navigation/data/repo/base_main_navigation_repo.dart';
import 'package:newf/features/screens/main_navigation/service/base_main_navigation_service.dart';

/// Concrete implementation of [BaseMainNavigationService].
/// Depends on [BaseMainNavigationRepo] (abstraction) for both local and remote repos.
class MainNavigationRemoteService implements BaseMainNavigationService {
  MainNavigationRemoteService(this._localRepo, this._remoteRepo);

  // ignore: unused_field
  final BaseMainNavigationRepo _localRepo;
  // ignore: unused_field
  final BaseMainNavigationRepo _remoteRepo;
}
