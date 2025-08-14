import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/category_terms/presentation/manager/courses_layout_cubit/layout_cubit.dart';

class CategoryTermsAppBarActions extends StatelessWidget {
  const CategoryTermsAppBarActions({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesLayoutCubit, CoursesLayoutState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Row(
            spacing: 4.h,
            children: [
              InkWell(
                onTap: () {
                  context.read<CoursesLayoutCubit>().toggleLayout(false);
                },
                borderRadius: BorderRadius.circular(6.r),
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: SvgPicture.asset(
                    context.read<CoursesLayoutCubit>().isGrid
                        ? AppSvgs.rowVertical
                        : AppSvgs.rowVerticalColored,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  context.read<CoursesLayoutCubit>().toggleLayout(true);
                },
                borderRadius: BorderRadius.circular(6.r),
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: SvgPicture.asset(
                    context.read<CoursesLayoutCubit>().isGrid
                        ? AppSvgs.elementEqualColored
                        : AppSvgs.elementEqual,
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
