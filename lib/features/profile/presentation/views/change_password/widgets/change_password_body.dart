import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/profile/presentation/views/change_password/widgets/change_password_button.dart';
import 'package:october_6/features/profile/presentation/views/change_password/widgets/change_password_form.dart';

class ChangePasswordBody extends StatelessWidget {
  const ChangePasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Divider(
          color: DynamicColors.background(context),
          height: 1.h,
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Image.asset(
            AppGif.changePassword,
            width: 99.w,
            height: 99.h,
          ),
        ),
        const ChangePasswordForm(),
        const Spacer(),
        const ChangePasswordButton(),
      ],
    );
  }
}

