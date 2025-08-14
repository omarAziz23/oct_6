import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class AddDiscountHeader extends StatelessWidget {
  const AddDiscountHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'كوبون خصم',
          style: TextStyles.styleH1Bold16(context),
        ),
        GestureDetector(
          onTap: () => context.pop(),
          child: SvgPicture.asset(
            AppSvgs.closeCircle,
            colorFilter: ColorFilter.mode(
              DynamicColors.icon(context),
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    );
  }
}
