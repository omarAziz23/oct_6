import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/styles.dart';

class BulletTextList extends StatelessWidget {
  const BulletTextList({super.key, required this.texts, this.bulletTextStyle});

  final List<String> texts;
  final TextStyle? bulletTextStyle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: texts.map(
        (text) {
          return Padding(
            padding: EdgeInsets.only(bottom: 4.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bullet character
                Text(
                  '\u2022 ',
                  style: TextStyles.styleH1Bold12(
                    context,
                    color: context.colorScheme.secondary,
                  ),
                ),
                // The text of the bullet point
                Expanded(
                  child: Text(
                    text,
                    style: TextStyles.styleH1Bold12(
                      context,
                      color: context.colorScheme.secondary,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ).toList(),
    );
  }
}
