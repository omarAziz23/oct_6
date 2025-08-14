import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';

class DottedUploadContainer extends StatelessWidget {
  const DottedUploadContainer({
    super.key,
    this.onTap,
    this.title,
  });

  final VoidCallback? onTap;
  final String? title;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4.r),
      child: SizedBox(
        height: 204.h,
        width: double.infinity,
        child: DottedBorder(
          padding: EdgeInsets.all(10.r),
          color: const Color(0xFF89888D),
          dashPattern: const [6, 3],
          borderType: BorderType.RRect,
          radius: Radius.circular(4.r),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppSvgs.upload,
                  colorFilter: ColorFilter.mode(
                    DynamicColors.icon(context),
                    BlendMode.srcIn,
                  ),
                ),
                16.verticalSpace,
                Text(
                  title ?? 'ارفق اجابة المهمة هنا',
                  style: TextStyles.styleParagraphRegular14(context),
                ),
                4.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.greenBrand,
                        width: 1.w,
                      ),
                    ),
                  ),
                  child: AppGradientText(
                    text: 'اضغط هنا لبدا التحميل',
                    style: TextStyles.styleH1Bold14(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
