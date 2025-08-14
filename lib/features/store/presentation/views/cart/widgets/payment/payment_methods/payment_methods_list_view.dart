import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/add_branch_button.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/payment_method_item.dart';

class PaymentMethodsListView extends StatelessWidget {
  const PaymentMethodsListView({super.key, required this.paymentAndBranchModel});

  final PaymentAndBranchModel paymentAndBranchModel;

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    return BlocBuilder<CartCubit, CartState>(
      buildWhen: (previous, current) => current is SelectedPayment || current is CartUpdated,
      builder: (context, state) {
        return ListView.separated(
          itemBuilder: (context, index) {
            final bool isSelected = cubit.selectedPayMethod == paymentAndBranchModel.payMethod[index];
            return PaymentMethodItem(
              isSelected: isSelected,
              payMethod: paymentAndBranchModel.payMethod[index],
              trailing: paymentAndBranchModel.payMethod[index].id == 1
                  ? AddBranchButton(
                      payBranches: paymentAndBranchModel.branch,
                    )
                  : null,
            );
          },
          separatorBuilder: (_, __) => 16.verticalSpace,
          itemCount: paymentAndBranchModel.payMethod.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
        );
      },
    );
  }
}
