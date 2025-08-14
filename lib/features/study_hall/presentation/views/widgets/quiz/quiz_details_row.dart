import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class QuizDetailsRow extends StatelessWidget {
  const QuizDetailsRow({
    super.key,
    required this.svg,
    required this.title,
    required this.content,
    this.isLoading = false,
    this.loadingWidget,
  });

  final String svg;
  final String title;
  final String content;
  final bool isLoading;
  final Widget? loadingWidget;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          svg,
          colorFilter: ColorFilter.mode(
            DynamicColors.iconsParagraph(context),
            BlendMode.srcIn,
          ),
        ),
        10.horizontalSpace,
        Text(
          title,
          style: TextStyles.styleH1Bold14(
            context,
            color: DynamicColors.textParagraph(context),
          ),
        ),
        const Spacer(),
        isLoading
            ? loadingWidget!
            : Text(
                content,
                style: TextStyles.styleH1Bold14(
                  context,
                ),
              ),
      ],
    );
  }
}
