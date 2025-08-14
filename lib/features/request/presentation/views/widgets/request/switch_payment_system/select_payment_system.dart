import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/request/data/models/payment_system_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/custom_radio_button.dart';

class SelectPaymentSystem extends StatelessWidget {
  const SelectPaymentSystem({
    super.key,
    required this.paymentSystems,
  });

  final List<PaymentSystemModel> paymentSystems;

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.watch<RequestsCubit>();
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 12.w,
        runSpacing: 12.h,
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: paymentSystems.map(
          (paymentSystem) {
            return BlocBuilder<RequestsCubit, RequestsState>(
              buildWhen: (previous, current) => current is PaymentSystemsSelected,
              builder: (context, state) {
                return CustomRadioButton(
                  onTap: () {
                    if (cubit.selectedPaymentSystem?.id != paymentSystem.id) {
                      cubit.selectPaymentSystem(paymentSystem);
                    }
                  },
                  isSelected: cubit.selectedPaymentSystem?.id == paymentSystem.id,
                  title: paymentSystem.name,
                );
              },
            );
          },
        ).toList(),
      ),
    );
  }
}
