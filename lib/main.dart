

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/localization/localization.dart';
import 'package:newf/core/notification_helper/fcm_handler.dart';
import 'package:newf/core/storage/hive_storage.dart';
import 'package:newf/core/theming/theme_cubit.dart';
import 'core/mock/mock_data_manager.dart';
import 'firebase_options.dart';
import 'core/app/app.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey(debugLabel: 'Main Navigator');
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FcmHandler.initFCM();
  await HiveStorage().init();
  await EasyLocalization.ensureInitialized();
  await CodegenLoader.init();
  await MockDataManager.instance.load(path: 'assets/mock_data');
  AppLocator().init();

  runApp(
    BlocProvider<ThemeCubit>(
      create: (context) => AppLocator()()(),
      child: EasyLocalization(
        supportedLocales: CodegenLoader.supportedLocales,
        fallbackLocale: CodegenLoader.fallBackLocale,
        startLocale: CodegenLoader.fallBackLocale,
        path: CodegenLoader.assetTranslationsPath,
        assetLoader: CodegenLoader(),
        child: const MyApp(),
      ),
    ),
  );
}
