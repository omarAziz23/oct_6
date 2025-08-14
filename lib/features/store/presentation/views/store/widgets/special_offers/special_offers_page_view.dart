import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/offer_model.dart';
import 'package:october_6/features/store/presentation/manager/offers_cubit/offers_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/special_offers/special_offer_page_view_item.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SpecialOffersPageView extends StatelessWidget {
  const SpecialOffersPageView({super.key, required this.offers});

  final List<OfferModel> offers;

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
            itemCount: offers.length,
            scrollDirection: Axis.horizontal,
            pageSnapping: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: SpecialOfferPageViewItem(
                  offer: offers[index],
                ),
              );
            },
          ),
        ),
        Center(
          child: SmoothPageIndicator(
            controller: cubit.pageController,
            count: offers.length,
            effect: ExpandingDotsEffect(
              dotHeight: 6.h,
              dotWidth: 6.w,
              expansionFactor: 5,
              dotColor: AppColors.disabled,
              activeDotColor: AppColors.greenBrand,
            ),
            onDotClicked: (index) {
              cubit.onDotClicked(index);
            },
          ),
        ),
      ],
    );
  }
}
