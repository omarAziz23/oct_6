import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/cubit/app_cubit.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/core/widgets/app_bottom_nav_bar/bottom_nav_bar_item.dart';
import 'package:october_6/core/widgets/app_bottom_nav_bar/user_nav_item.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/about/presentation/views/about/about_view.dart';
import 'package:october_6/features/courses/presentation/views/courses_view.dart';
import 'package:october_6/features/home/presentation/views/home/home_view.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/my_courses_view.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/enroll_courses/enroll_courses_app_bar_layout.dart';
import 'package:october_6/features/profile/presentation/views/profile/profile_view.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final MyCoursesLayoutCubit myCoursesLayoutCubit = context.read<MyCoursesLayoutCubit>();
    final List<Widget> pages = [
      const ProfileView(),
      const MyCoursesView(),
      const HomeView(),
      const CoursesView(),
      const AboutView(),
    ];
    final String personalImage = SharedPrefHelper.getString(key: SharedPrefKeys.personalImage);
    return BlocBuilder<AppCubit, AppState>(
      buildWhen: (previous, current) => current is AppNavIndexChanged,
      builder: (context, state) {
        final AppCubit cubit = context.read<AppCubit>();
        final int currentIndex = cubit.appNavIndex;

        return Scaffold(
          appBar: currentIndex == 1
              ? CustomAppBar(
                  title: 'مقرراتى الحالية',
                  actions: [
                    if (isUser) const EnrollCoursesAppBarLayout(),
                  ],
                  hasBackButton: false,
                )
              : null,
          body: pages[currentIndex],
          bottomNavigationBar: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 70.h,
                decoration: BoxDecoration(
                  color: DynamicColors.backgroundCard(context),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      offset: Offset(0, 0),
                      blurRadius: 15,
                      spreadRadius: 0.8,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 8.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Navigation item 0: Profile
                    NavBarItem(
                      index: 0,
                      isActive: currentIndex == 0,
                      onTap: () {
                        myCoursesLayoutCubit.reset();
                        cubit.changeNavIndex(0);
                      },
                      icon: AppSvgs.profile,
                      activeIcon: AppSvgs.profile,
                      label: '',
                      colorFilter: false,
                      isProfile: true,
                      widget: personalImage.isEmpty ? null : UserNavItem(personalImage: personalImage),
                    ),
                    // Navigation item 1: My Courses
                    NavBarItem(
                      index: 1,
                      isActive: currentIndex == 1,
                      onTap: () {
                        myCoursesLayoutCubit.reset();
                        cubit.changeNavIndex(1);
                      },
                      icon: AppSvgs.briefcase,
                      activeIcon: AppSvgs.briefcaseBold,
                      label: 'مقرراتي',
                    ),
                    // Navigation item 2: Home (center - raised)
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          myCoursesLayoutCubit.reset();
                          cubit.changeNavIndex(2);
                        },
                        child: Container(
                          height: 85.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(60.r),
                              topLeft: Radius.circular(60.r),
                            ),
                            color: DynamicColors.backgroundCard(context),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height: 55.h,
                                width: 55.w,
                                decoration: const BoxDecoration(
                                  color: AppColors.greenBrand,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    currentIndex == 2 ? AppSvgs.mapBold : AppSvgs.map,
                                  ),
                                ),
                              ),
                              4.verticalSpace,
                              Text(
                                'الرئيسية',
                                style: currentIndex == 2
                                    ? TextStyles.styleH1Bold12(context)
                                    : TextStyles.styleParagraphRegular12(
                                        context,
                                        color: DynamicColors.textParagraph(context),
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Navigation item 3: Courses
                    NavBarItem(
                      index: 3,
                      isActive: currentIndex == 3,
                      onTap: () {
                        myCoursesLayoutCubit.reset();
                        cubit.changeNavIndex(3);
                      },
                      icon: AppSvgs.book,
                      activeIcon: AppSvgs.bookBold,
                      label: 'المتجر',
                      widget: SizedBox(
                        height: 28.h,
                        child: SvgPicture.asset(
                          AppSvgs.logo,
                        ),
                      ),
                    ),
                    // Navigation item 4: About
                    NavBarItem(
                      index: 4,
                      isActive: currentIndex == 4,
                      onTap: () {
                        myCoursesLayoutCubit.reset();
                        cubit.changeNavIndex(4);
                      },
                      icon: AppSvgs.note,
                      activeIcon: AppSvgs.noteBold,
                      label: 'عن 6 اكتوبر',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
