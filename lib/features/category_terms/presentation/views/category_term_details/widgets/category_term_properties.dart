import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/properties_item.dart';

class CategoryTermProperties extends StatelessWidget {
  const CategoryTermProperties({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoryTermCubit>();
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          spacing: 8.h,
          children: [
            PropertiesItem(
              gif: AppGif.hourglass,
              title: cubit.course!.totalHour != null ? '${cubit.course!.totalHour} ساعة مسجلة' : 'لا يوجد ساعات مسجلة',
            ),
            PropertiesItem(
              gif: AppGif.search,
              title: cubit.course!.category,
            ),
            PropertiesItem(
              gif: AppGif.language,
              title: cubit.course!.language,
            ),
          ],
        ),
      ),
    );
  }
}
