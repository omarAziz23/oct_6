import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/courses/data/models/user_category_model.dart';

class TrailerVideoCard extends StatelessWidget {
  const TrailerVideoCard({
    super.key,
    required this.userCategory,
  });

  final UserCategoryModel userCategory;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          launchAppUrl(userCategory.linkVideo);
          // context.pushNamed(
          //   Routes.trailerVideoPlayer,
          //   arguments: userCategory.linkVideo,
          // );
        },
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: DynamicColors.borderDarkGrey(context),
            ),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            spacing: 10.w,
            children: [
              Image.asset(
                AppImages.videoPlayer,
                height: 26.h,
                width: 26.w,
              ),
              Text(
                'مشاهدة فيديو تعريفى عن القسم',
                style: TextStyles.styleH1Bold16(context),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 20.sp,
              )
            ],
          ),
        ),
      ),
    );
  }
}
