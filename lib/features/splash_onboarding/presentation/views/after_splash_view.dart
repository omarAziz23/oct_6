import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/after_splash/after_splash_body.dart';

class AfterSplashView extends StatelessWidget {
  const AfterSplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundCard(context),
      body: const AfterSplashBody(),
    );
  }
}
