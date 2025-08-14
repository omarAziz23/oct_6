import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/online_courses/add_my_courses_favorite.dart';

class OnlineCoursesGridItem extends StatelessWidget {
  const OnlineCoursesGridItem({super.key, required this.course, required this.index});

  final OnlineCourseModel course;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              AppCachedNetworkImage(
                imgUrl: course.courseImage,
                width: double.infinity,
                height: 150.h,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyCoursesAddToFavorite(
                      course: course,
                      index: index,
                    ),
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: DynamicColors.backgroundCard(context),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: AppGradientText(
                        text: course.courseCategory,
                        style: TextStyles.styleH1Bold12(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.h,
              children: [
                Text(
                  course.courseName,
                  style: TextStyles.styleH1Bold16(context),
                  overflow: TextOverflow.ellipsis,
                ),
                AppButton(
                  onTap: () {
                    context.pushNamed(
                      Routes.categoryTermsDetails,
                      arguments: course.courseId.toString(),
                    );
                  },
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  borderRadius: BorderRadius.circular(8.r),
                  titleWidget: Row(
                    spacing: 8.w,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'تعلم الان',
                        style: TextStyles.styleH1Bold18(
                          context,
                          color: AppColors.textWhite,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 20.w,
                        color: AppColors.textWhite,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
