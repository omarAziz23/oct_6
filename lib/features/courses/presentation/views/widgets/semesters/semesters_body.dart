import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'semesters_bottom_sheet.dart';

class SemestersBody extends StatelessWidget {
  const SemestersBody({
    super.key,
    required this.category,
  });

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppCachedNetworkImage(
          imgUrl: category.imageLg,
          width: MediaQuery.sizeOf(context).width,
          height: 500.h,
          boxColor: DynamicColors.backgroundCard(context),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SemestersBottomSheet(category: category),
        ),
      ],
    );
  }
}
