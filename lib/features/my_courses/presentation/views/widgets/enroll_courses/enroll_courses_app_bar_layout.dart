import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';

class EnrollCoursesAppBarLayout extends StatelessWidget {
  const EnrollCoursesAppBarLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final MyCoursesLayoutCubit cubit = context.read<MyCoursesLayoutCubit>();
    return BlocBuilder<MyCoursesLayoutCubit, MyCoursesLayoutState>(
      builder: (context, state) {
        if (cubit.selectedTab == 2) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Row(
            spacing: 4.h,
            children: [
              InkWell(
                onTap: () {
                  cubit.toggleLayout(false);
                },
                borderRadius: BorderRadius.circular(6.r),
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: SvgPicture.asset(
                    context.read<MyCoursesLayoutCubit>().isGrid ? AppSvgs.rowVertical : AppSvgs.rowVerticalColored,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  cubit.toggleLayout(true);
                },
                borderRadius: BorderRadius.circular(6.r),
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: SvgPicture.asset(
                    cubit.isGrid ? AppSvgs.elementEqualColored : AppSvgs.elementEqual,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
