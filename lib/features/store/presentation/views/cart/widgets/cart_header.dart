import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              'الدورة التدريبية',
              style: TextStyles.styleH1Bold16(context),
            ),
          ),
          Expanded(
            child: Text(
              'السعر',
              style: TextStyles.styleH1Bold16(context),
            ),
          ),
        ],
      ),
    );
  }
}
