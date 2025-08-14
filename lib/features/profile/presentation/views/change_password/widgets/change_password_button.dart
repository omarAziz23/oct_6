import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/models/arguments_models/success_model.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class ChangePasswordButton extends StatelessWidget {
  const ChangePasswordButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ProfileCubit cubit = context.read<ProfileCubit>();
    return BlocConsumer<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) => current is ChangePasswordLoading,
      listener: (context, state) {
        if (state is ChangePasswordSuccess) {
          context.pushReplacementNamed(
            Routes.successView,
            arguments: SuccessModel(
              appBarTitle: 'تعديل كلمة المرور',
              message: 'تم تعديل كلمة المرور بنجاح',
            ),
          );
        } else if (state is ChangePasswordFailure) {
          ToastHelper.showErrorToast(state.errorMessage);
        }
      },
      builder: (context, state) {
        return AppButton(
          onTap: () {
            if (cubit.formKey.currentState!.validate()) {
              FocusManager.instance.primaryFocus?.unfocus();
              cubit.changePassword();
            }
          },
          isLoading: state is ChangePasswordLoading,
          title: 'تعديل كلمة المرور',
        );
      },
    );
  }
}
