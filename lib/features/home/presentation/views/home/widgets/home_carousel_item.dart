import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class HomeCarouselItem extends StatelessWidget {
  const HomeCarouselItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        image: const DecorationImage(
          image: AssetImage(AppImages.backgroundTexture),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: 16.w,
                top: 16.h,
                bottom: 16.h,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 5.h,
                      horizontal: 10.w,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.greenBrand),
                      borderRadius: BorderRadius.circular(116.r),
                    ),
                    child: Text(
                      'مراكز 6 اكتوبر',
                      style: TextStyles.styleH1Bold16(
                        context,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      'دروس أوفلاين وأونلاين لكل مرحلة تعليمية',
                      style: TextStyles.styleParagraphRegular14(
                        context,
                        color: AppColors.textWhite,
                      ),
                      textAlign: TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: Image.asset(
                        AppImages.school,
                        width: 100.w,
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  margin: EdgeInsets.only(left: 16.w, bottom: 16.h),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primary,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    'اكتشف المزيد',
                    style: TextStyles.styleH1Bold14(context),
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
