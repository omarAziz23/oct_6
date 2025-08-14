import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/best_offer_model.dart';
import 'package:october_6/features/store/presentation/manager/best_offers_cubit/best_offers_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/best_offers/show_all/show_all_best_offers_body.dart';

class ShowAllBestOffersBlocBuilder extends StatelessWidget {
  const ShowAllBestOffersBlocBuilder({super.key});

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
        ? ShowAllBestOffersBody(
            bestOffers: bestOffers,
          )
        : buildFailure(context, 'لا توجد عروض');
  }

  Widget buildLoading(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greenBrand,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }
}
