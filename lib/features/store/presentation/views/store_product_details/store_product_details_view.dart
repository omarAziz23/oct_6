import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/arguments_models/store_product_details_args.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/add_to_cart_button.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/store_product_details_bloc_builder.dart';

class StoreProductDetailsView extends StatelessWidget {
  const StoreProductDetailsView({super.key, required this.storeProductDetailsArgs});

  final StoreProductDetailsArgs storeProductDetailsArgs;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<StoreProductCubit>()
            ..setProduct(storeProductDetailsArgs.product)
            ..getCourseDetails(),
        ),
        BlocProvider.value(
          value: storeProductDetailsArgs.cartCubit,
        ),
      ],
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        body: const SafeArea(
          child: StoreProductDetailsBlocBuilder(),
        ),
        bottomNavigationBar: const AddToCartButton(),
      ),
    );
  }
}
