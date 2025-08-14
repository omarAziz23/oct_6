import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';

class NotificationTab extends StatelessWidget {
  const NotificationTab({
    super.key,
    required this.tabTitle,
    required this.badgeCount,
    required this.onTab,
    required this.isSelected,
  });

  final String tabTitle;
  final int badgeCount;
  final VoidCallback onTab;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50.h,
      child: InkWell(
        onTap: onTab,
        borderRadius: BorderRadius.circular(8.r),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Center(
              child: Row(
                spacing: 6.w,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (badgeCount != 0)
                    Container(
                      width: 24.w,
                      height: 24.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [
                            Color(0xFF17A663),
                            Color(0xFF006152),
                          ],
                        ),
                      ),
                      child: Transform.translate(
                        offset: Offset(0, 3.6.h),
                        child: Text(
                          getBadgeCount(badgeCount),
                          textAlign: TextAlign.center,
                          style: TextStyles.styleParagraphRegular12(
                            context,
                            color: Colors.white,
                          ),
                          textDirection: TextDirection.ltr,
                        ),
                      ),
                    ),
                  isSelected
                      ? AppGradientText(
                          text: tabTitle,
                          style: TextStyles.styleSubtitleMedium14(context),
                        )
                      : Text(
                          tabTitle,
                          style: TextStyles.styleParagraphRegular14(context),
                        ),
                ],
              ),
            ),
            if (isSelected)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 2.h,
                  decoration: const BoxDecoration(
                    gradient: AppColors.appGradient,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
