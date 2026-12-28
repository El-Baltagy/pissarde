import 'package:newf/features/screens/on_boarding/data/repo/base_on_boarding_repo.dart';
import 'package:newf/features/screens/on_boarding/service/base_on_boarding_service.dart';

/// Concrete implementation of [BaseOnBoardingService].
/// Depends on [BaseOnBoardingRepo] (abstraction) for both local and remote repos.
class OnBoardingRemoteService implements BaseOnBoardingService {
  OnBoardingRemoteService(this._localRepo, this._remoteRepo);

  // ignore: unused_field
  final BaseOnBoardingRepo _localRepo;
  // ignore: unused_field
  final BaseOnBoardingRepo _remoteRepo;
}
