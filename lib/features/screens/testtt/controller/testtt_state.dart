part of 'testtt_cubit.dart';

@immutable
abstract class TestttState {}

class TestttLoaded extends TestttState {

  TestttLoaded({
     this.allWorkersEmit,
    this.refreshOrInit,
   });
  final BaseEmit? allWorkersEmit ;
  final TestttState? refreshOrInit;

  TestttLoaded copyWith({
    BaseEmit? allWorkersEmit, 
    TestttState? refreshOrInit,
  }) {
    return TestttLoaded(
      refreshOrInit: refreshOrInit ?? this.refreshOrInit,
       allWorkersEmit: allWorkersEmit ?? this.allWorkersEmit,
     );
  }
}

 
