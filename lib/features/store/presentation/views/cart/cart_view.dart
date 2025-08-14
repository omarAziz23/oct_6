import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_body.dart';

class CartView extends StatelessWidget {
  const CartView({super.key, this.cartCubit});

  final CartCubit? cartCubit;

  @override
  Widget build(BuildContext context) {
    if (cartCubit == null) {
      return BlocProvider(
        create: (context) => getIt.get<CartCubit>()..setIsInSetting(isInSetting: true),
        child: const Scaffold(
          appBar: CustomAppBar(title: 'السلة'),
          body: CartBody(),
        ),
      );
    } else {
      return BlocProvider.value(
        value: cartCubit!,
        child: const Scaffold(
          appBar: CustomAppBar(title: 'السلة'),
          body: CartBody(),
        ),
      );
    }
  }
}
