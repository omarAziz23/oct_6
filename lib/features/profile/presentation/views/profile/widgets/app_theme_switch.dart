import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/helpers/cubit/app_cubit.dart';
import 'package:october_6/core/resources/colors.dart';

class AppThemeSwitch extends StatelessWidget {
  const AppThemeSwitch({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        return Switch.adaptive(
          value: context.read<AppCubit>().isDark,
          onChanged: (isDarkMode) {
            SystemChrome.setSystemUIOverlayStyle(
              SystemUiOverlayStyle(
                statusBarColor: DynamicColors.backgroundCardInverse(context),
                statusBarIconBrightness: Theme.of(context).brightness == Brightness.light ? Brightness.light : Brightness.dark,
              ),
            );
            context.read<AppCubit>().toggleTheme();
          },
          activeColor: AppColors.greenBrand,
          activeTrackColor: AppColors.greenBrand,
          inactiveTrackColor: AppColors.disabled,
          inactiveThumbColor: Colors.red,
          trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
          thumbColor: WidgetStateProperty.all(Colors.white),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: EdgeInsets.zero,
        );
      },
    );
  }
}
