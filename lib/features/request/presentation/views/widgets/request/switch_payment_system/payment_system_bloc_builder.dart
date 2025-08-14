import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/switch_payment_system/select_payment_system.dart';

class PaymentSystemBlocBuilder extends StatelessWidget {
  const PaymentSystemBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestsCubit, RequestsState>(
      buildWhen: (previous, current) => current is PaymentSystemsLoading || current is PaymentSystemsSuccess || current is PaymentSystemsFailure,
      builder: (context, state) {
        if (state is PaymentSystemsLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        } else if (state is PaymentSystemsSuccess) {
          return SelectPaymentSystem(paymentSystems: state.paymentSystems);
        } else if (state is PaymentSystemsFailure) {
          return Center(
            child: Text(
              state.errorMessage,
              style: TextStyles.styleH1Bold16(context),
              textAlign: TextAlign.center,
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
