import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_bottom_sheet/payment_bottom_sheet.dart';

class ConfirmPaymentButton extends StatelessWidget {
  const ConfirmPaymentButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    return BlocConsumer<CartCubit, CartState>(
      listener: (context, state) {
        if (state is RegisterStoreOrderSuccess) {
          showModalBottomSheet(
            context: context,
            useSafeArea: true,
            isScrollControlled: true,
            elevation: 0,
            backgroundColor: DynamicColors.backgroundCard(context),
            builder: (context) {
              return const PaymentBottomSheet();
            },
          );
        } else if (state is RegisterStoreOrderFailure) {
          ToastHelper.showErrorToast(state.message);
        }
      },
      buildWhen: (previous, current) => current is RegisterStoreOrderLoading || current is RegisterStoreOrderSuccess || current is RegisterStoreOrderFailure,
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: DynamicColors.backgroundCard(context),
          ),
          child: AppButton(
            onTap: () => cubit.registerStoreOrder(),
            isLoading: state is RegisterStoreOrderLoading,
            title: 'دفع الان',
          ),
        );
      },
    );
  }
}
