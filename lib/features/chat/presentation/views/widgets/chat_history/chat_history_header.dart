import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class ChatHistoryHeader extends StatelessWidget {
  const ChatHistoryHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Column(
        spacing: 4.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          4.verticalSpace,
          Row(
            spacing: 10.w,
            children: [
              SvgPicture.asset(
                AppSvgs.messageQuestion,
                width: 24.w,
                height: 24.h,
              ),
              Text(
                'سجل المحادثات',
                style: TextStyles.styleH1Bold16(context),
              ),
            ],
          ),
          Text(
            'اختر نوع المحادثة لبدا محادثة جديدة',
            style: TextStyles.styleParagraphRegular14(context),
          ),
        ],
      ),
    );
  }
}
