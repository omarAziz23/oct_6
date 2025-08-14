import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/helpers/cubit/academy_contact/academy_contact_cubit.dart';
import 'package:october_6/core/helpers/cubit/app_cubit.dart';
import 'package:october_6/core/resources/theme.dart';
import 'package:october_6/core/routing/app_router.dart';
import 'package:october_6/core/routing/routes.dart';

class October6 extends StatelessWidget {
  const October6({super.key, required this.appRouter});

  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<AppCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<AcademyContactCubit>()..getAcademyContacts(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        ensureScreenSize: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<AppCubit, AppState>(
            buildWhen: (previous, current) => current is ThemeChanged,
            builder: (context, state) {
              return GestureDetector(
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child: MaterialApp(
                  localizationsDelegates: context.localizationDelegates,
                  supportedLocales: context.supportedLocales,
                  locale: context.locale,
                  debugShowCheckedModeBanner: false,
                  onGenerateRoute: appRouter.generateRouter,
                  initialRoute: Routes.splash,
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: context.read<AppCubit>().themeMode,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
