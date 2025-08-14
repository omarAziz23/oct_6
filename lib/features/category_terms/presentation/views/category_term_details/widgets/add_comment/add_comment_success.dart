import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class AddCommentSuccess extends StatelessWidget {
  const AddCommentSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 293.h,
          child: Lottie.asset(
            AppLotties.success,
            width: 293.w,
            repeat: false,
          ),
        ),
        Text(
          'تم اضافة التعليق بنجاح',
          style: TextStyles.styleH1Bold16(context),
        ),
        8.verticalSpace,
      ],
    );
  }
}
