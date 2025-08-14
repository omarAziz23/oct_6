import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class NavBarItem extends StatelessWidget {
  final int index;
  final bool isActive;
  final VoidCallback onTap;
  final String icon;
  final String activeIcon;
  final String label;
  final bool colorFilter;
  final bool isProfile;
  final Widget? widget;

  const NavBarItem({
    super.key,
    required this.index,
    required this.isActive,
    required this.onTap,
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.colorFilter = true,
    this.isProfile = false,
    this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            widget ??
                SvgPicture.asset(
                  isActive ? activeIcon : icon,
                  colorFilter: colorFilter
                      ? ColorFilter.mode(
                          isActive ? DynamicColors.icon(context) : DynamicColors.iconsMenu(context),
                          BlendMode.srcIn,
                        )
                      : null,
                ),
            4.verticalSpace,
            if (isProfile && isActive)
              Container(
                height: 2.h,
                width: 48.w,
                color: AppColors.greenBrand,
              ),
            if (label.isNotEmpty)
              Text(
                label,
                style: isActive
                    ? TextStyles.styleH1Bold12(context)
                    : TextStyles.styleParagraphRegular12(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
