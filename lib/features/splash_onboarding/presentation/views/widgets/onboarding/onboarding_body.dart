import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/splash_onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/onboarding/onboarding_background_carousel.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/onboarding/onboarding_navigation_section.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/onboarding/onboarding_overlay_section.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingCubit onboardingCubit = context.read<OnboardingCubit>();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Section 1: Background Carousel
        OnboardingBackgroundCarousel(
          pageController: onboardingCubit.backgroundController,
        ),
        // Section 2: Overlay Section
        OnboardingOverlaySection(
          imageController: onboardingCubit.imageController,
          textController: onboardingCubit.textController,
        ),
        // Section 3: Navigation Section
        OnboardingNavigationSection(
          onNext: onboardingCubit.nextPage,
          onPrevious: onboardingCubit.previousPage,
        ),
      ],
    );
  }
}
