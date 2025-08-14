import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/best_offers/best_offers_bloc_builder.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_more.dart';

class BestOffers extends StatelessWidget {
  const BestOffers({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: DynamicColors.getColor(
          context,
          const Color(0xFFc4dcd5),
          const Color(0xFF142a2d),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: ShowMore(
              title: 'افضل عروض مراكز 6 اكتوبر',
              onTap: () => context.pushNamed(
                Routes.showAllBestOffers,
                arguments: context.read<CartCubit>(),
              ),
            ),
          ),
          const BestOffersBlocBuilder(),
          16.verticalSpace,
        ],
      ),
    );
  }
}
