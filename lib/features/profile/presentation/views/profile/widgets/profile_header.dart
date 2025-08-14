import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/user_profile_avatar.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final String name = SharedPrefHelper.getString(key: SharedPrefKeys.name);
    final String code = SharedPrefHelper.getString(key: SharedPrefKeys.code);
    final String email = SharedPrefHelper.getString(key: SharedPrefKeys.email);
    final String category = SharedPrefHelper.getString(key: SharedPrefKeys.category);
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xFF17A663), Color(0xFF006152)],
                ),
              ),
              child: SvgPicture.asset(
                AppSvgs.profileLines,
                fit: BoxFit.cover,
                height: 182.h,
              ),
            ),
            Positioned(bottom: -50.h, child: const UserProfileAvatar()),
          ],
        ),
        50.verticalSpace,
        isUser
            ? Column(
                spacing: 2.h,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (name.isNotEmpty)
                    Text(
                      name,
                      style: TextStyles.styleH1Bold24(context),
                      textAlign: TextAlign.center,
                    ),
                  if (code.isNotEmpty)
                    Text(
                      code,
                      style: TextStyles.styleSubtitleMedium14(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
                    ),
                  if (email.isNotEmpty)
                    Text(
                      email,
                      style: TextStyles.styleSubtitleMedium14(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
                    ),
                  if (category.isNotEmpty)
                    Text(
                      category,
                      style: TextStyles.styleSubtitleMedium14(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
                    ),
                ],
              )
            : Column(
                children: [
                  Text('زائر', style: TextStyles.styleH1Bold24(context)),
                  InkWell(
                    borderRadius: BorderRadius.circular(8.r),
                    onTap: () {
                      context.pushNamed(Routes.login);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppSvgs.login,
                            colorFilter: ColorFilter.mode(
                              DynamicColors.iconsParagraph(context),
                              BlendMode.srcIn,
                            ),
                          ),
                          8.horizontalSpace,
                          Text(
                            'تسجيل الدخول',
                            style: TextStyles.styleSubtitleMedium14(
                              context,
                              color: DynamicColors.textParagraph(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ],
    );
  }
}
