import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants/app_locator.dart';

/// Builds a [BlocProvider] for [T], reusing [cubit] if non-null or resolving
/// a new instance from [AppLocator].
BlocProvider<T> provideBloc<T extends StateStreamableSource<Object?>>([T? cubit]) {
  return cubit != null
      ? BlocProvider<T>.value(value: cubit)
      : BlocProvider<T>(create: (_) => AppLocator()()<T>());
}

extension BlocExt on (List<BlocProvider<dynamic>>, Widget) {
  Widget toDoListOnWrapper() {
    return MultiBlocProvider(
      providers: $1,
      child: $2,
    );
  }
}