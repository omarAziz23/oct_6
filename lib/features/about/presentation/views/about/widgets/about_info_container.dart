import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';

class AboutInfoContainer extends StatelessWidget {
  const AboutInfoContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            AppSvgs.mark,
            width: 30.w,
            height: 30.h,
          ),
          16.horizontalSpace,
          Expanded(
            child: Text(
              'تقديم خدمة تعليمية تدريبية مهنية متميزة ،تعتمد على الابداع في التعليم والإمتاع فى التدريب وصولاً الى الاتقان فى المخرج ، بغرض خدمة المجتمع وفق معايير الجودة المهنية ومن خلال التعاون والشراكة مع مؤسسات رسمية ومركز ، لتأهيل كوادر مهنية مميزة قادرة علي تحقيق المتطلبات القياسية المطلوبة بأسواق العمل محلياً واقليمياً ودولياً.',
              style: TextStyles.styleParagraphMedium10(context),
            ),
          )
        ],
      ),
    );
  }
}
