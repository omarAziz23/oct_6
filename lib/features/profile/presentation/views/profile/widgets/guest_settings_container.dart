import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/app_theme_switch.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/profile_setting_item.dart';

class GuestSettingsContainer extends StatelessWidget {
  const GuestSettingsContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 16.w,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
        borderRadius: BorderRadius.all(
          Radius.circular(16.r),
        ),
        border: Border.all(
          color: context.colorScheme.onSecondary,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 15,
            spreadRadius: 0,
            offset: Offset(4, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // ProfileSettingItem(
          //   title: 'الأسئلة المتكررة',
          //   svgIcon: AppSvgs.messageQuestion,
          //   inkWellBorderRadius: BorderRadius.vertical(
          //     top: Radius.circular(
          //       16.r,
          //     ),
          //   ),
          //   onTap: () {
          //     context.pushNamed(
          //       Routes.profileQuestions,
          //       arguments: 'الأسئلة المتكررة',
          //     );
          //   },
          // ),
          // const SettingDivider(),
          ProfileSettingItem(
            title: 'الوضع المظلم',
            svgIcon: AppSvgs.moon,
            trailing: const AppThemeSwitch(),
            inkWellBorderRadius: BorderRadius.vertical(
              top: Radius.circular(
                16.r,
              ),
              bottom: Radius.circular(
                16.r,
              ),
            ),
          ),
          // const SettingDivider(),
          // ProfileSettingItem(
          //   title: 'تعليمات عن التطبيق',
          //   svgIcon: AppSvgs.infoCircle,
          //   inkWellBorderRadius: BorderRadius.vertical(
          //     bottom: Radius.circular(
          //       16.r,
          //     ),
          //   ),
          //   onTap: () {
          //     context.pushNamed(
          //       Routes.profileQuestions,
          //       arguments: 'تعليمات عن التطبيق',
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
