import 'package:flutter/material.dart';
import 'package:october_6/features/splash_onboarding/data/models/carousel_item.dart';

class OnboardingBackgroundCarousel extends StatelessWidget {
  const OnboardingBackgroundCarousel({
    super.key,
    required this.pageController,
  });

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: PageView(
        controller: pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: carouselItems.map((item) {
          return Image.asset(
            item.backgroundImage,
            fit: BoxFit.cover,
            width: double.infinity,
          );
        }).toList(),
      ),
    );
  }
}
