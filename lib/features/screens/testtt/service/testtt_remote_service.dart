import 'package:newf/core/shared/methods/print.dart';
import 'package:newf/features/screens/testtt/data/repo/base_testtt_repo.dart';
import 'package:newf/features/screens/testtt/service/base_testtt_service.dart';

/// Concrete implementation of [BaseTestttService].
/// Depends on [BaseTestttRepo] (abstraction) for both local and remote repos.
class TestttRemoteService implements BaseTestttService {
  TestttRemoteService(this._localRepo, this._remoteRepo);

  final BaseTestttRepo _localRepo;
  final BaseTestttRepo _remoteRepo;
}
