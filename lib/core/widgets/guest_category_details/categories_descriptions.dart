import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/styles.dart';

class CategoriesDescriptions extends StatelessWidget {
  const CategoriesDescriptions({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.styleH1Bold16(context),
        ),
        8.verticalSpace,
        Text(
          description,
          style: TextStyles.styleH1Bold12(
            context,
            color: context.colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}
