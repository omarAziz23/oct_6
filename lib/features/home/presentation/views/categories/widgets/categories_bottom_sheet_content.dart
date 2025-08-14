import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/expanded_categories_sheet_header.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/guest_category_details_bloc_builder.dart';

class CategoriesBottomSheetContent extends StatelessWidget {
  const CategoriesBottomSheetContent({super.key, required this.category});
  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
         ExpandedCategoriesHomeSheetHeader(category: category,),
        16.verticalSpace,
        const GuestCategoryDetailsBlocBuilder(),
      ],
    );
  }
}
