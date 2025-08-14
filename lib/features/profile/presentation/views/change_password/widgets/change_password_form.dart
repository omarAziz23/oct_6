import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/validations/validator.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/change_password/widgets/change_password_text_field.dart';

class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ProfileCubit cubit = context.read<ProfileCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        spacing: 16.h,
        children: [
          ChangePasswordTextField(
            title: 'كلمة المرور الحالية',
            hint: 'كلمة المرور الحالية',
            controller: cubit.currentPasswordController,
            validator: (value) => Validator.passwordValidator(context, value),
          ),
          ChangePasswordTextField(
            title: 'كلمة المرور الجديدة',
            hint: 'كلمة المرور الجديدة',
            controller: cubit.newPasswordController,
            validator: (value) => Validator.passwordValidator(context, value),
          ),
          ChangePasswordTextField(
            title: 'تاكيد كلمة المرور الجديدة',
            hint: 'تاكيد كلمة المرور الجديدة',
            controller: cubit.confirmNewPasswordController,
            validator: (value) => Validator.passwordConfirmValidator(
              context,
              value,
              cubit.newPasswordController.text.trim(),
            ),
          ),
        ],
      ),
    );
  }
}
