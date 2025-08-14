import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class PaymentQueueCode extends StatelessWidget {
  const PaymentQueueCode({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8.h,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'كود الدفع الخاص بك هو :',
          style: TextStyles.styleH1Bold16(context, color: AppColors.disabled),
          textAlign: TextAlign.center,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            border: Border.all(
              color: DynamicColors.borderDarkGrey(context),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '86165151451651',
                style: TextStyles.styleParagraphRegular16(
                  context,
                  color: DynamicColors.textParagraph(context),
                ),
              ),
              GestureDetector(
                onTap: () async {
                  await Clipboard.setData(
                    const ClipboardData(text: '86165151451651'),
                  );
                },
                child: SvgPicture.asset(
                  AppSvgs.copy,
                  width: 24.w,
                  height: 24.h,
                  colorFilter: ColorFilter.mode(
                    DynamicColors.icon(context),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
