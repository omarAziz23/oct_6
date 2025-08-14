import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/splash_onboarding/data/models/carousel_item.dart';
import 'package:october_6/features/splash_onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingOverlaySection extends StatelessWidget {
  const OnboardingOverlaySection(
      {super.key, required this.imageController, required this.textController});

  final CarouselSliderController imageController;
  final CarouselSliderController textController;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      right: 0,
      left: 0,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The glass-like container overlay
          Container(
            width: double.infinity,
            height: 285.h,
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
          ),
          // Carousel slider for the inner image
          Positioned(
            bottom: 170.h,
            left: 0.w,
            right: -220.w,
            child: CarouselSlider.builder(
              carouselController: imageController,
              itemCount: carouselItems.length,
              itemBuilder: (context, index, realIndex) {
                return Image.asset(
                  carouselItems[index].image,
                );
              },
              options: CarouselOptions(
                viewportFraction: 1,
                scrollPhysics: const NeverScrollableScrollPhysics(),
              ),
            ),
          ),
          // Smooth page indicator
          BlocBuilder<OnboardingCubit, int>(
            builder: (context, state) {
              return Positioned(
                bottom: 240.h,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedSmoothIndicator(
                    activeIndex: state,
                    count: 4,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                    effect: WormEffect(
                      dotHeight: 6.h,
                      dotWidth: 37.5.w,
                      dotColor: AppColors.lightBackground,
                      activeDotColor: AppColors.greenBrand,
                    ),
                  ),
                ),
              );
            },
          ),
          // Carousel slider for text content
          Positioned(
            bottom: 0.h,
            left: 0,
            right: 0,
            child: SizedBox(
              width: double.infinity,
              child: CarouselSlider.builder(
                carouselController: textController,
                itemCount: carouselItems.length,
                itemBuilder: (context, index, realIndex) {
                  final item = carouselItems[index];
                  return Column(
                    children: [
                      Text(
                        item.title,
                        style: TextStyles.styleH1Bold24(
                          context,
                          color: AppColors.textWhite,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      8.verticalSpace,
                      Text(
                        item.description,
                        style: TextStyles.styleH1Bold14(
                          context,
                          color: AppColors.textWhite,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
                options: CarouselOptions(
                  viewportFraction: 1,
                  scrollPhysics: const NeverScrollableScrollPhysics(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
