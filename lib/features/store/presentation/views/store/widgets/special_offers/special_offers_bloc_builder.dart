import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/offer_model.dart';
import 'package:october_6/features/store/presentation/manager/offers_cubit/offers_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/special_offers/special_offers_loading.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/special_offers/special_offers_page_view.dart';

class SpecialOffersBlocBuilder extends StatelessWidget {
  const SpecialOffersBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OffersCubit, OffersState>(
      builder: (context, state) {
        switch (state) {
          case OffersLoading():
            return const SpecialOffersLoading();
          case OffersSuccess():
            return buildSuccess(context, state.offers);
          case OffersFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildSuccess(BuildContext context, List<OfferModel> offers) {
    return offers.isNotEmpty
        ? SpecialOffersPageView(
            offers: offers,
          )
        : buildFailure(context, 'لا يوجد عروض حاليا');
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 150.h,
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
