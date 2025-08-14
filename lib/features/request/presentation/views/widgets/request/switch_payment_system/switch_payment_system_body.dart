import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/send_request_button.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/switch_payment_system/payment_system_bloc_builder.dart';

class SwitchPaymentSystemBody extends StatelessWidget {
  const SwitchPaymentSystemBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر وسيلة الدفع',
          style: TextStyles.styleH1Bold16(context),
        ),
        16.verticalSpace,
        const PaymentSystemBlocBuilder(),
        SendRequestButton(
          onTap: () => cubit.validateAndSendSwitchPaymentRequest(),
        ),
      ],
    );
  }
}
