part of 'official_holidays_screen.dart';

abstract class OfficialHolidaysPageBaseState
    extends State<OfficialHolidaysPage> {
  late final ProfileCubit profileCubit;
  final RefreshController refreshController = RefreshController();

  @override
  void initState() {
    super.initState();
    profileCubit = ProfileCubit.get(context: context);
    _loadData();
  }

  Future<void> _loadData([BaseRequestBackType? requestType]) async {
    await profileCubit.getListHolidaysFunc(requestType ?? Init());
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }
}
