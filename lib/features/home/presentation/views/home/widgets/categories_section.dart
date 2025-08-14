import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_title_texts.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/home_categories/home_categories_bloc_builder.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          child: const AppTitleText(
            title: 'استكشف الأقسام الدراسية فى مراكز 6 أكتوبر',
            subtitle: 'رقم 1 فى التدريب المهنى',
          ),
        ),
        const HomeCategoriesBlocBuilder()
      ],
    );
  }
}
