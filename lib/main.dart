import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/helpers/bloc_observer.dart';
import 'package:october_6/core/helpers/hive_helper.dart';
import 'package:october_6/core/networking/dio_factory.dart';
import 'package:october_6/core/routing/app_router.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/october_6.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait(
    [
      EasyLocalization.ensureInitialized(),
      SharedPrefHelper.init(),
      DioFactory.initialize(),
      HiveHelper.initHive(),
      setupServiceLocator(),
    ],
  );
  Bloc.observer = MyBlocObserver();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('ar'),
      ],
      path: 'assets/translations',
      child: October6(
        appRouter: AppRouter(),
      ),
    ),
  );
}
