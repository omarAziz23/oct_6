import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class UploadCardPhotoItem extends StatelessWidget {
  const UploadCardPhotoItem({
    super.key,
    required this.onTap,
    required this.title,
  });

  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4.r),
      child: DottedBorder(
        padding: EdgeInsets.all(10.r),
        color: const Color(0xFF89888D),
        dashPattern: const [6, 3],
        borderType: BorderType.RRect,
        radius: Radius.circular(4.r),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppSvgs.upload,
                colorFilter: ColorFilter.mode(
                  DynamicColors.icon(context),
                  BlendMode.srcIn,
                ),
                width: 24.w,
              ),
              16.verticalSpace,
              Text(
                title,
                style: TextStyles.styleParagraphRegular14(context),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
