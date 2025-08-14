import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/login/presentation/manager/auth_cubit.dart';

class LoginButtons extends StatelessWidget {
  const LoginButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final AuthCubit cubit = context.read<AuthCubit>();
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          context.pushNamedAndRemoveUntil(
            Routes.navigationBar,
            predicate: (route) => false,
          );
        } else if (state is LoginFailure) {
          ToastHelper.showErrorToast(state.errorMessage);
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: Row(
            children: [
              Expanded(
                child: AppButton(
                  onTap: () {
                    if (cubit.formKey.currentState!.validate()) {
                      FocusManager.instance.primaryFocus?.unfocus();
                      cubit.login();
                    }
                  },
                  title: 'تسجيل الدخول',
                  isLoading: state is LoginLoading,
                ),
              ),
              16.horizontalSpace,
              AppButton(
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  SharedPrefHelper.setData(
                    value: true,
                    key: SharedPrefKeys.firstLaunch,
                  );
                  context.pushNamedAndRemoveUntil(
                    Routes.navigationBar,
                    predicate: (route) => false,
                  );
                },
                title: 'الدخول كزائر',
                isFilled: false,
              ),
            ],
          ),
        );
      },
    );
  }
}
