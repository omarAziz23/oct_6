import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/category_terms/data/models/coures_model.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:sliver_tools/sliver_tools.dart';

class CategoryTermDescription extends StatelessWidget {
  const CategoryTermDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final CategoryTermCubit cubit = context.read<CategoryTermCubit>();
    final CourseModel course = cubit.course!;
    return MultiSliver(
      children: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
            child: Text(
              course.longDescription,
              style: TextStyles.styleSubtitleMedium14(
                context,
                color: DynamicColors.textParagraph(context),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.all(16.r),
          sliver: SliverList.separated(
            itemCount: course.courseIndex.length,
            separatorBuilder: (context, index) => SizedBox(height: 8.h),
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: DynamicColors.border(context),
                  ),
                ),
                padding: EdgeInsets.all(8.r),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      AppSvgs.note,
                      colorFilter: ColorFilter.mode(
                        DynamicColors.iconsParagraph(context),
                        BlendMode.srcIn,
                      ),
                    ),
                    8.horizontalSpace,
                    Expanded(
                      child: Text(
                        course.courseIndex[index].name,
                        style: TextStyles.styleH1Bold14(context),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
