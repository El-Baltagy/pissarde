import '../../create_auto_files/path_constants.dart';
import 'function_script_helpers.dart';

Future<void> addFunctionToService({
  required String featureName,
  required String functionName,
  required String returnType,
  required String paramType,
  required String baseSvcPath,   // abstract base service file
  required String svcPath,       // concrete remote service file
}) async {
  final p = PathConstants();

  // ── 1. Inject abstract method signature into BaseHomeService ──────────────
  //
  // The cubit depends on this abstraction — it must declare every callable
  // method so the cubit never touches a concrete type.
  await injectImport(filePath: baseSvcPath, importLine: "import 'package:${p.projectName}/core/constants/app_typedef.dart';");

  await injectIntoClass(
    filePath: baseSvcPath,
    className: p.baseServiceName(),
    displayName: 'base service (abstract)',
    injection: '''
  /// Abstract contract — implemented by [${p.serviceName()}].
  Future<void> ${functionName}Serv(
    RequestCallbackObserver<$returnType, $paramType> requestInfo,
  );''',
    checkDuplicate: 'Future<void> ${functionName}Serv(',
  );

  // ── 2. Inject concrete implementation into HomeRemoteService ──────────────
  //
  // Both _localRepo and _remoteRepo are typed as BaseHomeRepo (abstraction),
  // resolved via GetIt instanceName tags.
  await injectImport(filePath: svcPath, importLine: "import 'package:${p.projectName}/core/constants/app_typedef.dart';");

  await injectIntoClass(
    filePath: svcPath,
    className: p.serviceName(),
    displayName: 'remote service (concrete)',
    injection: '''
  @override
  Future<void> ${functionName}Serv(
    RequestCallbackObserver<$returnType, $paramType> requestInfo,
  ) {
    return requestInfo.handleRequest(
      fetchFromClient: (token) => _remoteRepo.${functionName}Api(
        requestInfo.parameter,
        cancelToken: token,
      ),
      fetchLocal: () async {
        final result = await _localRepo.${functionName}Api(
          requestInfo.parameter,
        );
        return result.fold((_) => null, (data) => data);
      },
    );
  }''',
    checkDuplicate: 'Future<void> ${functionName}Serv(',
  );
}
