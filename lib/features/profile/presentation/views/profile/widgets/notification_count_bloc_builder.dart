import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/cubit/app_cubit.dart';
import 'package:october_6/core/helpers/font_weight_helper.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/colors.dart';

class NotificationCountBlocBuilder extends StatelessWidget {
  const NotificationCountBlocBuilder({super.key, required this.inNabBarProfile});

  final bool inNabBarProfile;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AppCubit>();

    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        if (cubit.notificationsCount == null || cubit.notificationsCount == 0 || (inNabBarProfile && cubit.profileTapped) || (!inNabBarProfile && cubit.notificationTapped)) {
          return const SizedBox.shrink();
        }

        return Container(
          padding: EdgeInsets.all(6.r),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.textError,
          ),
          alignment: Alignment.center,
          child: Text(
            getBadgeCount(cubit.notificationsCount!),
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.lightBackground,
              fontWeight: FontWeightHelper.regular,
              height: 1.h,
            ),
          ),
        );
      },
    );
  }
}
