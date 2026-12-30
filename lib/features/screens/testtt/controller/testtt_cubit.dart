    import 'package:newf/core/shared/methods/print.dart';
    import 'package:newf/core/constants/app_constant.dart';
 import 'package:newf/core/base/base_state.dart';
 import 'package:newf/core/base/base_service.dart';   
import 'package:newf/core/base/base_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/main.dart';
import 'package:newf/features/screens/testtt/service/base_testtt_service.dart';
part 'testtt_state.dart';

class TestttCubit extends BaseCubit<TestttState> {
   TestttCubit(this._service) : super(TestttLoaded()) ;

  /// Depends on the abstraction [BaseTestttService], not on a concrete implementation.
  final BaseTestttService _service;
  
     static TestttCubit get({BuildContext? context,bool listen=false}) =>
      BlocProvider.of(context??navigatorKey.currentContext!,listen: listen);
  
    // Always holds the latest combined state — used by copyWith
   TestttLoaded get _current => state is TestttLoaded
       ? state as TestttLoaded
       : TestttLoaded();
       
    Future<void> init() async {
     // TODO: implement init

   }
  
}
