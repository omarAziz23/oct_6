import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class InactiveFilterSectionItem extends StatelessWidget {
  const InactiveFilterSectionItem({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: DynamicColors.border(context),
        ),
      ),
      child: Row(
        spacing: 8.w,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyles.styleParagraphRegular16(context),
          ),
          Icon(
            Icons.add,
            size: 20.w,
          )
        ],
      ),
    );
  }
}
