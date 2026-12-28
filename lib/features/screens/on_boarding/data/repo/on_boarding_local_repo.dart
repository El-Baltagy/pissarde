import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/features/screens/on_boarding/data/repo/base_on_boarding_repo.dart';

/// Concrete local implementation of [BaseOnBoardingRepo].
class OnBoardingLocalRepo implements BaseOnBoardingRepo {
  // ignore: unused_field
  final BaseLocalRepo _localRepo;
  OnBoardingLocalRepo(this._localRepo);
}
