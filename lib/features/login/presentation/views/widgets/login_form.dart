import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/validations/validator.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_text_field.dart';
import 'package:october_6/features/login/presentation/manager/auth_cubit.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final AuthCubit cubit = context.read<AuthCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الكود الخاص بك',
            style: TextStyles.styleSubtitleMedium14(
              context,
              color: AppColors.textGreyed,
            ),
          ),
          AppTextField(
            hint: 'الكود الخاص بك',
            prefixIcon: AppSvgs.person,
            controller: cubit.emailController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'الرجاء ادخال الكود الخاص بك';
              }
              return null;
            },
          ),
          4.verticalSpace,
          Text(
            'كلمة المرور',
            style: TextStyles.styleSubtitleMedium14(
              context,
              color: AppColors.textGreyed,
            ),
          ),
          AppTextField(
            hint: 'كلمة المرور',
            prefixIcon: AppSvgs.key,
            isPassword: true,
            controller: cubit.passwordController,
            validator: (value) => Validator.passwordValidator(context, value),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'نسيت كلمة المرور ؟',
              style: TextStyles.styleSubtitleMedium14(
                context,
                color: AppColors.textGreyed,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
