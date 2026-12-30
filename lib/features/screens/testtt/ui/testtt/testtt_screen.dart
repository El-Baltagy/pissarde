import 'package:newf/core/app/route.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/base/base_cubit.dart';
 import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/features/screens/testtt/controller/testtt_cubit.dart';
 
part 'testtt_base_state.dart';

@RoutePage()
class TestttPage extends StatefulWidget implements AutoRouteWrapper {
  const TestttPage({super.key, required this.args});
  final TestttRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) => MultiBlocProvider(
    providers: [
      BaseCubit.provideBloc<TestttCubit>(),
    ],
    child: this,
  );
 

  @override
  State<TestttPage> createState() => _TestttPageState();
}

class _TestttPageState extends TestttPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<TestttCubit, TestttState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      child: Scaffold(

      ),
    );
  }
}
