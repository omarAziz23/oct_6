import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/widgets/custom_tab_bar.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';

class MyCoursesTabBar extends StatelessWidget {
  const MyCoursesTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final MyCoursesLayoutCubit cubit = context.read<MyCoursesLayoutCubit>();
    final MyCoursesCubit coursesCubit = context.read<MyCoursesCubit>();
    final List<String> tabTitles = [
      'كورسات دراسية',
      'كورسات اونلاين',
      'انتظار عملية الدفع',
    ];
    return BlocBuilder<MyCoursesLayoutCubit, MyCoursesLayoutState>(
      buildWhen: (previous, current) => current is SelectedTabUpdated,
      builder: (context, state) {
        return CustomTabBar(
          tabTitles: tabTitles,
          selectedIndex: cubit.selectedTab,
          onTabChanged: (index) {
            switch (index) {
              case 0:
                coursesCubit.resetEnrollment();
                coursesCubit.getEnrollmentCourses();
                break;
              case 1:
                coursesCubit.resetOnlineCourses();
                coursesCubit.getOnlineCourses();
                break;
              case 2:
                coursesCubit.resetPendingPayment();
                coursesCubit.getPendingPayments();
                break;
            }
            cubit.updateTab(index);
          },
        );
      },
    );
  }
}
