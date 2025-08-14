import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class LecturesSubListItem extends StatelessWidget {
  const LecturesSubListItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: DynamicColors.border(context),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 8.w,
              children: [
                Container(
                  height: 28.h,
                  width: 28.h,
                  decoration: BoxDecoration(
                    color: AppColors.mintGreen,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                    child: Text(
                      '1',
                      style: TextStyles.styleH1Bold14(context),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'مقدمة فى مجال تصميم واجه المستخدم',
                        style: TextStyles.styleH1Bold16(context),
                      ),
                      Text(
                        '10 min',
                        style: TextStyles.styleParagraphRegular14(
                          context,
                          color: AppColors.disabled,
                        ),
                        textDirection: TextDirection.ltr,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          Container(
            height: 28.h,
            width: 28.h,
            decoration: BoxDecoration(
              color: DynamicColors.background(context),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: SvgPicture.asset(
                AppSvgs.lock,
                width: 16.w,
                height: 16.h,
                colorFilter: ColorFilter.mode(
                  DynamicColors.icon(context),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
