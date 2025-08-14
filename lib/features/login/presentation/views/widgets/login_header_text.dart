import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class LoginHeaderText extends StatelessWidget {
  const LoginHeaderText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'تسجيل الدخول',
          style: TextStyles.styleH1Bold32(context).copyWith(
            color: Colors.white
          ),
        ),
        Text(
          'مرحبا بك فى مراكز 6 أكتوبر',
          style: TextStyles.styleH1Bold14(context, color: AppColors.textGreyed),
        ),
      ],
    );
  }
}
