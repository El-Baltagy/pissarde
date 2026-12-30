part of 'testtt_screen.dart';

abstract class TestttPageBaseState extends State<TestttPage> {
  late final TestttCubit testttCubit;

  @override
  void initState() {
    testttCubit = TestttCubit.get(context: context);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
}
