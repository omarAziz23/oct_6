import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/store/presentation/manager/best_offers_cubit/best_offers_cubit.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter_results/widgets/filter_results_app_bar_actions.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/best_offers/show_all/show_all_best_offers_bloc_builder.dart';

class ShowAllBestOffersView extends StatelessWidget {
  const ShowAllBestOffersView({super.key, required this.cartCubit, });

  final CartCubit cartCubit;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<FilterLayoutCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<BestOffersCubit>()..getBestOffers(),
        ),
        BlocProvider.value(
          value: cartCubit,
        ),
      ],
      child: const Scaffold(
        appBar: CustomAppBar(
          title: 'افضل العروض',
          actions: [
            FilterResultsToggleLayout(),
          ],
        ),
        body: ShowAllBestOffersBlocBuilder(),
      ),
    );
  }
}
