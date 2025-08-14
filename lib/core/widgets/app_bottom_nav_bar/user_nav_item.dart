import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:october_6/core/helpers/cubit/app_cubit.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/notification_count_bloc_builder.dart';

class UserNavItem extends StatefulWidget {
  const UserNavItem({
    super.key,
    required this.personalImage,
  });

  final String personalImage;

  @override
  State<UserNavItem> createState() => _UserNavItemState();
}

class _UserNavItemState extends State<UserNavItem> {
  late final AppCubit cubit;

  @override
  void initState() {
    cubit = context.read<AppCubit>();
    if (cubit.notificationsCount == null) {
      context.read<AppCubit>().getLectureNotificationCount();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.all(4.r),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            border: GradientBoxBorder(
              gradient: AppColors.appGradient,
            ),
          ),
          child: ClipOval(
            child: AppCachedNetworkImage(
              imgUrl: widget.personalImage,
              width: 35.w,
              height: 35.w,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: -5.h,
          right: -10.w,
          child: const NotificationCountBlocBuilder(
            inNabBarProfile: true,
          ),
        ),
      ],
    );
  }
}
