import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_model.dart';

class PendingPaymentListviewItem extends StatelessWidget {
  const PendingPaymentListviewItem({
    super.key,
    required this.pendingPayment,
  });

  final PendingPaymentModel pendingPayment;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            spacing: 16.h,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'اسم الدورة',
                    style: TextStyles.styleH1Bold16(context),
                  ),
                  Text(
                    'السعر',
                    style: TextStyles.styleH1Bold16(context),
                  ),
                ],
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Row(
                    spacing: 8.w,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          pendingPayment.items[index].itemName,
                          style: TextStyles.styleH1Bold16(context),
                        ),
                      ),
                      AppGradientText(
                        text: '${pendingPayment.items[index].itemPrice.toStringAsFixed(1)} ج.م',
                        style: TextStyles.styleH1Bold16(context),
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => 16.verticalSpace,
                itemCount: pendingPayment.items.length,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'اجمالي الخصم',
                    style: TextStyles.styleH1Bold16(context),
                  ),
                  AppGradientText(
                    text: '- ${pendingPayment.totalDiscount.toStringAsFixed(1)} ج.م',
                    style: TextStyles.styleH1Bold16(context),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'الاجمالى',
                    style: TextStyles.styleH1Bold16(context),
                  ),
                  AppGradientText(
                    text: '${pendingPayment.totalPrice.toStringAsFixed(1)} ج.م',
                    style: TextStyles.styleH1Bold16(context),
                  ),
                ],
              ),
            ],
          ),
        ),
        //const PaymentQueueCode(),
      ],
    );
  }
}
