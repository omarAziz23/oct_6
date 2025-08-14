import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/cubit/app_cubit.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/app_theme_switch.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/notification_count_bloc_builder.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/profile_setting_item.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/setting_divider.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/settings_container.dart';

class UserSettingsContainer extends StatelessWidget {
  const UserSettingsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AppCubit>();

    return Column(
      children: [
        SettingsContainer(
          child: Column(
            children: [
              ProfileSettingItem(
                title: 'البيانات الشخصية',
                svgIcon: AppSvgs.userTick,
                inkWellBorderRadius: BorderRadius.vertical(
                  top: Radius.circular(
                    16.r,
                  ),
                ),
                onTap: () => context.pushNamed(Routes.personalProfile),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'الإشعارت',
                svgIcon: AppSvgs.notification,
                onTap: () {
                  cubit.tapNotification();
                  context.pushNamed(
                    Routes.notifications,
                  );
                },
                trailing: const NotificationCountBlocBuilder(
                  inNabBarProfile: false,
                ),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'جدول المحاضرات',
                svgIcon: AppSvgs.document,
                onTap: () => context.pushNamed(Routes.lectureSchedule),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'جدول الإمتحانات',
                svgIcon: AppSvgs.document,
                onTap: () => context.pushNamed(Routes.examsSchedule),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'النتيجة',
                svgIcon: AppSvgs.chartSquare,
                onTap: () => context.pushNamed(Routes.result),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'المفضلة',
                svgIcon: AppSvgs.favoriteAdded,
                onTap: () => context.pushNamed(Routes.favoriteView),
              ),
              //const SettingDivider(),
              // ProfileSettingItem(
              //   title: 'المحفظة',
              //   svgIcon: AppSvgs.wallet,
              //   onTap: () {},
              // ),
              // const SettingDivider(),
              // ProfileSettingItem(
              //   title: 'طلباتي',
              //   svgIcon: AppSvgs.note,
              //   onTap: () => context.pushNamed(Routes.request),
              //   inkWellBorderRadius: BorderRadius.vertical(
              //     bottom: Radius.circular(
              //       16.r,
              //     ),
              //   ),
              // ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'السلة',
                svgIcon: AppSvgs.shoppingBag,
                onTap: () => context.pushNamed(Routes.cart),
              ),
              //const SettingDivider(),
              // ProfileSettingItem(
              //   title: 'الأسئلة المتكررة',
              //   svgIcon: AppSvgs.messageQuestion,
              //   onTap: () {
              //     context.pushNamed(
              //       Routes.profileQuestions,
              //       arguments: 'الأسئلة المتكررة',
              //     );
              //   },
              //   inkWellBorderRadius: BorderRadius.vertical(
              //     bottom: Radius.circular(
              //       16.r,
              //     ),
              //   ),
              // ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'التحدث الى مراكز 6 اكتوبر',
                svgIcon: AppSvgs.messageQuestion,
                onTap: () => context.pushNamed(Routes.chatHistory),
                inkWellBorderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(
                    16.r,
                  ),
                ),
              ),
            ],
          ),
        ),
        16.verticalSpace,
        SettingsContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 16.h, right: 16.w),
                child: Text(
                  'طلباتي',
                  style: TextStyles.styleH1Bold16(context),
                ),
              ),
              8.verticalSpace,
              ProfileSettingItem(
                title: 'إنشاء طلب جديد',
                svgIcon: AppSvgs.messageAdd,
                onTap: () => context.pushNamed(Routes.createRequest),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'طلباتي السابقة',
                svgIcon: AppSvgs.note,
                onTap: () => context.pushNamed(Routes.previousRequests),
              ),
            ],
          ),
        ),
        16.verticalSpace,
        SettingsContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 16.h, right: 16.w),
                child: Text(
                  'الإعدادات',
                  style: TextStyles.styleH1Bold16(context),
                ),
              ),
              8.verticalSpace,
              ProfileSettingItem(
                title: 'الوضع المظلم',
                svgIcon: AppSvgs.moon,
                trailing: const AppThemeSwitch(),
                padding: EdgeInsets.only(
                  left: 16.w,
                  right: 16.w,
                  bottom: 16.h,
                ),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'تعديل كلمة المرور',
                svgIcon: AppSvgs.passwordCheck,
                onTap: () => context.pushNamed(Routes.changePassword),
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'تسجيل الخروج',
                svgIcon: AppSvgs.logout,
                onTap: () {
                  SharedPrefHelper.removeData(key: SharedPrefKeys.token);
                  SharedPrefHelper.removeData(key: SharedPrefKeys.email);
                  SharedPrefHelper.removeData(key: SharedPrefKeys.personalImage);
                  SharedPrefHelper.removeData(key: SharedPrefKeys.name);
                  SharedPrefHelper.removeData(key: SharedPrefKeys.code);
                  context.pushNamedAndRemoveUntil(
                    Routes.splash,
                    predicate: (route) => false,
                  );
                },
              ),
              const SettingDivider(),
              ProfileSettingItem(
                title: 'تعليمات عن التطبيق',
                svgIcon: AppSvgs.infoCircle,
                onTap: () {
                  context.pushNamed(
                    Routes.profileQuestions,
                    arguments: 'تعليمات عن التطبيق',
                  );
                },
                inkWellBorderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(
                    16.r,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
