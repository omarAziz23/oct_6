import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts_row.dart';

class AppAcademyContacts extends StatelessWidget {
  const AppAcademyContacts({
    super.key,
    this.inMainScreen = false,
    this.borderRadius,
  });

  final bool inMainScreen;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: inMainScreen ? 80.h : null,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundInverse(context),
        borderRadius: borderRadius,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AppAcademyContactsRow(),
              Text(
                'مراكز 6 اكتوبر @',
                style: TextStyles.styleH1Bold14(
                  context,
                  color: DynamicColors.backgroundCard(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
