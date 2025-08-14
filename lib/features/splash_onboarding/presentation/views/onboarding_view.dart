import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/splash_onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/onboarding/onboarding_body.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (BuildContext context) => OnboardingCubit(length: 4),
        child: const OnboardingBody(),
      ),
    );
  }
}
