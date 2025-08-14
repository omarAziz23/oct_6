import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/store/data/models/best_offer_model.dart';
import 'package:october_6/features/store/presentation/manager/best_offers_cubit/best_offers_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/best_offers/best_offer_list_view.dart';

class BestOffersBlocBuilder extends StatelessWidget {
  const BestOffersBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BestOffersCubit, BestOffersState>(
      builder: (context, state) {
        switch (state) {
          case BestOffersLoading():
            return buildLoading(context);
          case BestOffersSuccess():
            return buildSuccess(context);
          case BestOffersPaginationLoading():
            return buildSuccess(context);
          case BestOffersFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildSuccess(BuildContext context) {
    final List<BestOfferModel> bestOffers = context.read<BestOffersCubit>().bestOffers;
    return bestOffers.isNotEmpty
        ? BestOfferListView(
            bestOffers: bestOffers,
          )
        : buildFailure(context, 'لا توجد عروض');
  }

  Widget buildLoading(BuildContext context) {
    return SizedBox(
      height: 412.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return AppShimmer(
            borderRadius: BorderRadius.circular(16.r),
            width: 290.w,
          );
        },
        separatorBuilder: (_, __) => 8.horizontalSpace,
        itemCount: 5,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 412.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
