import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
    required this.tabTitles,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  final List<String> tabTitles;
  final int selectedIndex;
  final Function(int) onTabChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50.h,
      child: Row(
        children: List.generate(
          tabTitles.length,
          (index) => Expanded(
            child: InkWell(
              onTap: () => onTabChanged(index),
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Center(
                    child: selectedIndex == index
                        ? AppGradientText(
                            text: tabTitles[index],
                            style: TextStyles.styleSubtitleMedium14(context),
                          )
                        : Text(
                            tabTitles[index],
                            style: TextStyles.styleParagraphRegular14(context),
                          ),
                  ),
                  if (selectedIndex == index)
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
          ),
        ),
      ),
    );
  }
}
