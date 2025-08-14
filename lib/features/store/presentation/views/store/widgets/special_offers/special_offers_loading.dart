import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/store/presentation/manager/offers_cubit/offers_cubit.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SpecialOffersLoading extends StatelessWidget {
  const SpecialOffersLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final OffersCubit cubit = context.read<OffersCubit>();
    return Column(
      spacing: 16.h,
      children: [
        SizedBox(
          height: 150.h,
          child: PageView.builder(
            controller: cubit.pageController,
            physics: const BouncingScrollPhysics(),
            itemCount: 3,
            scrollDirection: Axis.horizontal,
            pageSnapping: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: AppShimmer(
                  isOnSurface: true,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              );
            },
          ),
        ),
        Center(
          child: SmoothPageIndicator(
            controller: cubit.pageController,
            count: 3,
            effect: ExpandingDotsEffect(
              dotHeight: 6.h,
              dotWidth: 6.w,
              expansionFactor: 5,
              dotColor: AppColors.disabled,
              activeDotColor: AppColors.greenBrand,
            ),
          ),
        ),
      ],
    );
  }
}
