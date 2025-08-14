import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/splash/splash_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SplashBody(),
    );
  }
}
