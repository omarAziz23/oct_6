import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';

class UserProfileAvatar extends StatelessWidget {
  const UserProfileAvatar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final String imgUrl = SharedPrefHelper.getString(key: SharedPrefKeys.personalImage);
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.colorScheme.surface,
      ),
      child: Container(
        padding: EdgeInsets.all(8.w),
        margin: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.greenBrand,
            width: 2.w,
          ),
        ),
        child: SizedBox(
          width: 88.w,
          height: 88.w,
          child: isUser && imgUrl.isNotEmpty
              ? AppCachedNetworkImage(
                  imgUrl: imgUrl,
                  fit: BoxFit.cover,
                  borderRadiusValue: 88.r,
                )
              : SvgPicture.asset(
                  AppSvgs.user,
                  fit: BoxFit.cover,
                  width: 88.w,
                  height: 88.w,
                ),
        ),
      ),
    );
  }
}
