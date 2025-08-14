import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/profile_model.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class PersonalProfileInfoRow extends StatelessWidget {
  const PersonalProfileInfoRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final UserModel user = (cubit.state as ProfileSuccess).userProfile;
    return Column(
      spacing: 16.h,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              AppSvgs.personBold,
              colorFilter: ColorFilter.mode(
                DynamicColors.icon(context),
                BlendMode.srcIn,
              ),
            ),
            10.horizontalSpace,
            Text(
              'اسم المستخدم',
              style: TextStyles.styleParagraphRegular14(context),
            ),
            const Spacer(),
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                gradient: AppColors.appGradient,
                borderRadius: BorderRadius.circular(50.r),
              ),
              child: Text(
                user.name,
                style: TextStyles.styleSubtitleMedium14(context,
                    color: AppColors.textWhite),
              ),
            )
          ],
        ),
        Row(
          children: [
            SvgPicture.asset(
              AppSvgs.data,
              colorFilter: ColorFilter.mode(
                DynamicColors.icon(context),
                BlendMode.srcIn,
              ),
            ),
            10.horizontalSpace,
            Text(
              'القسم',
              style: TextStyles.styleParagraphRegular14(context),
            ),
            const Spacer(),
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: DynamicColors.background(context),
                borderRadius: BorderRadius.circular(50.r),
              ),
              child: Text(
                user.category.name,
                style: TextStyles.styleSubtitleMedium14(context),
              ),
            )
          ],
        ),
      ],
    );
  }
}
