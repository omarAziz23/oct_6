import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/contact_us_field.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colorScheme.primary,
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      child: Column(
        children: [
          SizedBox(
            width: 149.w,
            height: 149.h,
            child: Image.asset(
              AppGif.email,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ابقى على تواصل معنا',
                style: TextStyles.styleH1Bold24(context),
              ),
              Text(
                'أدخل بريدك الإلكتروني لمعرفة كل ما هو جديد عن مركز 6 أكتوبر',
                style: TextStyles.styleSubtitleMedium14(context),
              ),
            ],
          ),
          8.verticalSpace,
          const ContactUsField()
        ],
      ),
    );
  }
}
