import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class ProfileSettingItem extends StatelessWidget {
  const ProfileSettingItem({
    super.key,
    required this.title,
    required this.svgIcon,
    this.trailing,
    this.onTap, this.padding, this.inkWellBorderRadius,
  });

  final String title;
  final String svgIcon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? inkWellBorderRadius;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: inkWellBorderRadius,
        child: Container(
          padding: padding ?? EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          child: Row(
            children: <Widget>[
              SvgPicture.asset(
                svgIcon,
                colorFilter: ColorFilter.mode(
                  DynamicColors.iconsParagraph(context),
                  BlendMode.srcIn,
                ),
              ),
              8.horizontalSpace,
              Text(
                title,
                style: TextStyles.styleH1Bold16(
                  context,
                  color: DynamicColors.textParagraph(context),
                ),
              ),
              const Spacer(),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
