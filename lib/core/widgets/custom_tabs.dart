import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/styles.dart';

class CustomTabs extends StatefulWidget {
  const CustomTabs({super.key, required this.tabs, required this.onTabChanged});

  final List<String> tabs;
  final Function(int) onTabChanged;

  @override
  State<CustomTabs> createState() => _CustomTabsState();
}

class _CustomTabsState extends State<CustomTabs> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: widget.tabs.length,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        separatorBuilder: (context, index) => 16.horizontalSpace,
        itemBuilder: (context, index) {
          bool isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
              widget.onTabChanged(index);
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: 8.h,
                horizontal: 16.w,
              ),
              decoration: BoxDecoration(
                color: isSelected ? context.colorScheme.onSurface : Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: context.colorScheme.onPrimary,
                ),
              ),
              child: Center(
                child: Text(
                  widget.tabs[index],
                  style: TextStyles.styleSubtitleMedium14(
                    context,
                    color: isSelected ? context.colorScheme.primary : context.colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
