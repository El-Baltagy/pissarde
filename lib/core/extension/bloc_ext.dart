 import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 import 'package:newf/core/base/base_cubit.dart';
 import '../constants/app_locator.dart';

typedef CubitFactory<T extends BaseCubit> = T Function();

class CubitItem<T extends BaseCubit> {
  final T? instance;

  const CubitItem({
    this.instance,
   });

   BlocProvider<T> provideBloc  (  ) {
    return instance != null
        ? BlocProvider<T>.value(value: instance!)
        : BlocProvider<T>(create: (_) => AppLocator()()<T>());
  }
}

/// wraper
extension BlocWrapperExtension on List<CubitItem> {
  Widget toDoListOnWrapper(Widget widget) {
    return MultiBlocProvider(
      providers:  map((item) =>item. provideBloc ( )).toList(),
      child: widget,
    );
  }
}