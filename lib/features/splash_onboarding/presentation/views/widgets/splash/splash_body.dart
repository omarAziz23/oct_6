import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';

class SplashBody extends StatefulWidget {
  const SplashBody({super.key});

  @override
  State<SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody> {
  final String token = SharedPrefHelper.getString(key: SharedPrefKeys.token);

  @override
  void initState() {
    Future.delayed(
      const Duration(seconds: 2),
      () {
        if (mounted) {
          isTokenExpired(token) || token.isEmpty
              ? context.pushNamedAndRemoveUntil(
                  Routes.afterSplash,
                  predicate: (route) => false,
                )
              : context.pushNamedAndRemoveUntil(
                  Routes.navigationBar,
                  predicate: (route) => false,
                );
        }
      },
    );
    super.initState();
  }

  // @override
  // void initState() {
  //   Future.delayed(
  //     const Duration(seconds: 2),
  //     () {
  //       if (mounted) {
  //         SharedPrefHelper.getBool(key: SharedPrefKeys.firstLaunch)
  //             ? isTokenExpired(token)
  //                 ? context.pushNamedAndRemoveUntil(
  //                     Routes.login,
  //                     predicate: (route) => false,
  //                   )
  //                 : context.pushNamedAndRemoveUntil(
  //                     Routes.navigationBar,
  //                     predicate: (route) => false,
  //                   )
  //             : context.pushNamedAndRemoveUntil(
  //                 Routes.onboarding,
  //                 predicate: (route) => false,
  //               );
  //       }
  //     },
  //   );
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 44.w),
        child: SvgPicture.asset(
          AppSvgs.logoWithText,
          fit: BoxFit.contain,
          width: double.infinity,
        ),
      ),
    );
  }
}
