import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class ProductPropertiesItem extends StatelessWidget {
  const ProductPropertiesItem({
    super.key,
    required this.svg,
    required this.title,
    this.value,
    this.leading,
  });

  final String svg;
  final String title;
  final String? value;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          svg,
          width: 24.w,
          height: 24.h,
          colorFilter: ColorFilter.mode(
            DynamicColors.icon(context),
            BlendMode.srcIn,
          ),
        ),
        16.horizontalSpace,
        Text(
          title,
          style: TextStyles.styleH1Bold14(context),
        ),
        const Spacer(),
        leading ??
            Text(
              value ?? '',
              style: TextStyles.styleH1Bold14(
                context,
                color: DynamicColors.textParagraph(context),
              ),
            ),
      ],
    );
  }
}
