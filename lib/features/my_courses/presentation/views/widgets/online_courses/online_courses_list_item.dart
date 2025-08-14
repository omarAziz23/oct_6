import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';

class OnlineCoursesListItem extends StatelessWidget {
  const OnlineCoursesListItem({super.key, required this.course});

  final OnlineCourseModel course;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          Routes.categoryTermsDetails,
          arguments: course.courseId.toString(),
        );
      },
      child: Container(
        height: 114.h,
        decoration: BoxDecoration(
          color: DynamicColors.backgroundCard(context),
        ),
        child: Row(
          children: [
            AppCachedNetworkImage(
              imgUrl: course.courseImage,
              width: 150.h,
              height: 114.h,
              fit: BoxFit.cover,
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            course.courseName,
                            style: TextStyles.styleH1Bold16(context),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ),
                        SvgPicture.asset(
                          AppSvgs.favoriteAdded,
                          width: 24.w,
                          height: 24.h,
                          colorFilter: ColorFilter.mode(
                            DynamicColors.icon(context),
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        border: const GradientBoxBorder(
                          gradient: AppColors.appGradient,
                        ),
                      ),
                      child: AppGradientText(
                        text: course.courseCategory,
                        style: TextStyles.styleH1Bold12(context),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
