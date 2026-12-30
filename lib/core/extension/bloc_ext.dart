 import 'package:flutter_bloc/flutter_bloc.dart';
  import '../constants/app_locator.dart';


 BlocProvider<T> provideBloc<T extends StateStreamableSource<Object?> >([T? cubit]) {
   return cubit != null
       ? BlocProvider<T>.value(value: cubit)
       : BlocProvider<T>(create: (_) => AppLocator()()<T>());
 }


 // typedef CubitFactory<T extends BaseCubit> = T Function();
// class CubitItem<T extends BaseCubit> {
//   final T? instance;
//
//   const CubitItem({
//     this.instance,
//    });
//
//    BlocProvider<T> provideBloc  (  ) {
//     return instance != null
//         ? BlocProvider<T>.value(value: instance!)
//         : BlocProvider<T>(create: (_) => AppLocator()()<T>());
//   }
// }

/// wraper
// extension BlocWrapperExtension on List<CubitItem> {
//   Widget toDoListOnWrapper(Widget widget) {
//     return MultiBlocProvider(
//       providers:  map((item) =>item. provideBloc ( )).toList(),
//       child: widget,
//     );
//   }
// }