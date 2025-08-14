import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/payment_methods_list_view.dart';

class PaymentMethodsBlocBuilder extends StatelessWidget {
  const PaymentMethodsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      buildWhen: (previous, current) => current is PaymentMethodsLoading || current is PaymentMethodsSuccess || current is PaymentMethodsFailure,
      builder: (context, state) {
        switch (state) {
          case PaymentMethodsLoading():
            return buildLoading(context);
          case PaymentMethodsSuccess():
            return buildSuccess(context, state.paymentAndBranch);
          case PaymentMethodsFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildSuccess(BuildContext context, final PaymentAndBranchModel paymentAndBranchModel) {
    return paymentAndBranchModel.payMethod.isNotEmpty
        ? PaymentMethodsListView(
            paymentAndBranchModel: paymentAndBranchModel,
          )
        : buildFailure(context, 'طرق الدفع غير متاحة');
  }

  Widget buildLoading(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        return AppShimmer(
          borderRadius: BorderRadius.circular(8.r),
          height: 34.h,
        );
      },
      separatorBuilder: (_, __) => 16.verticalSpace,
      shrinkWrap: true,
      itemCount: 3,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      physics: const NeverScrollableScrollPhysics(),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 200.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
