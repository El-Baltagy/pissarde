part of 'attendance_corrections_screen.dart';

abstract class AttendanceCorrectionsPageBaseState
    extends State<AttendanceCorrectionsPage> {
  late final HomeCubit homeCubit;
  RefreshController refreshController = RefreshController();
  String selectedType = 'pending';

  @override
  void initState() {
    super.initState();
    homeCubit = HomeCubit.get(context: context);
    _loadData( );
  }

  Future<void> _loadData( ) async {
    await homeCubit.getAttendanceCorrectionsFunc(
      Reload(),
      parameter: AttendanceCorrectionsParam(type: selectedType),
    );
  }

  Future<void> onTypeChanged(String type) async {
    if (selectedType == type) return;
    setState(() => selectedType = type);
    refreshController.resetNoData();
    await _loadData( );
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }
}
