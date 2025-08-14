import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_body.dart';

class PaymentView extends StatelessWidget {
  const PaymentView({super.key, required this.cartCubit});

  final CartCubit? cartCubit;

  @override
  Widget build(BuildContext context) {
    if(cartCubit == null) {
      return BlocProvider(
        create: (context) => getIt.get<CartCubit>()..getPaymentMethods(),
        child: const Scaffold(
          appBar: CustomAppBar(title: 'عملية الدفع'),
          body: PaymentBody(),
        ),
      );
    }
    return BlocProvider.value(
      value: cartCubit!..getPaymentMethods(),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'عملية الدفع'),
        body: PaymentBody(),
      ),
    );
  }
}
