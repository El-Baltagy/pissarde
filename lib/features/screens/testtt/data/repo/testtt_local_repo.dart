import 'package:newf/core/base/base_local_repo.dart';
import 'package:newf/features/screens/testtt/data/repo/base_testtt_repo.dart';

/// Concrete local implementation of [BaseTestttRepo].
class TestttLocalRepo implements BaseTestttRepo {
  final BaseLocalRepo _localRepo;
  TestttLocalRepo(this._localRepo);
}
