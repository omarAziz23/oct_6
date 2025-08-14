import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/login/presentation/views/widgets/login_buttons.dart';
import 'package:october_6/features/login/presentation/views/widgets/login_form.dart';

class GradientContainerContent extends StatelessWidget {
  const GradientContainerContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 36.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: SvgPicture.asset(
              AppSvgs.logoWithTextUncolored,
              width: 220.w,
              height: 64.h,
            ),
          ),
          // const LoginHeaderText(),
          10.verticalSpace,
          const LoginForm(),
          10.verticalSpace,
          const LoginButtons(),
          20.verticalSpace,
        ],
      ),
    );
  }
}
