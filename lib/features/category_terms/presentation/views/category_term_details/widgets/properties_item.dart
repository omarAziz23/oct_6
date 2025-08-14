import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class PropertiesItem extends StatelessWidget {
  const PropertiesItem({
    super.key,
    required this.gif,
    required this.title,
  });

  final String gif;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: DynamicColors.border(context),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.asset(
              gif,
              width: 77.w,
              height: 77.h,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 16.h,
              ),
              child: Text(
                title,
                style: TextStyles.styleH1Bold16(context),
              ),
            ),
          )
        ],
      ),
    );
  }
}
