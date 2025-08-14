import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/courses/presentation/manager/courses/courses_cubit.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_bottom_sheet/courses_bottom_sheet_content.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_grid_view_item.dart';

class CoursesGridView extends StatelessWidget {
  const CoursesGridView({
    super.key,
    required this.categories,
  });

  final List<CourseCategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16.h,
        crossAxisSpacing: 18.w,
        childAspectRatio: 172.5.w / 304.h,
      ),
      delegate: SliverChildBuilderDelegate(
        (BuildContext context, int index) {
          return InkWell(
            borderRadius: BorderRadius.circular(29.r),
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                useSafeArea: true,
                elevation: 0,
                backgroundColor: DynamicColors.backgroundCard(context),
                builder: (context) {
                  return BlocProvider(
                    create: (context) => getIt.get<CoursesCubit>()
                      ..getCategoryForGuest(
                        id: categories[index].id.toString(),
                      ),
                    child: CoursesBottomSheetContent(
                      category: categories[index],
                    ),
                  );
                },
              );
            },
            child: CoursesGridViewItem(
              category: categories[index],
            ),
          );
        },
        childCount: categories.length,
      ),
    );
  }
}
