import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/profile_model.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/user_profile_avatar.dart';

class PersonalProfileHeader extends StatelessWidget {
  const PersonalProfileHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final UserModel user = (cubit.state as ProfileSuccess).userProfile;
    return Column(
      children: [
        const UserProfileAvatar(),
        8.verticalSpace,
        Column(
          children: [
            Text(
              user.name,
              style: TextStyles.styleH1Bold24(context),
            ),
            Text(
              user.code,
              style: TextStyles.styleSubtitleMedium14(
                context,
                color: DynamicColors.textParagraph(context),
              ),
            ),
            if (user.email != null)
              Text(
                user.email!,
                style: TextStyles.styleSubtitleMedium14(
                  context,
                  color: DynamicColors.textParagraph(context),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
