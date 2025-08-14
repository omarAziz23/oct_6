import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/filters/filters_data.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/manager/recent_courses_cubit/recent_courses_cubit.dart';

class FilterTabItem extends StatelessWidget {
  const FilterTabItem({
    super.key,
    required this.filter,
  });

  final FilterItem filter;

  @override
  Widget build(BuildContext context) {
    final FiltersCubit cubit = context.read<FiltersCubit>();
    final RecentCoursesCubit recentCoursesCubit = context.read<RecentCoursesCubit>();
    final bool isLightTheme = Theme.of(context).brightness == Brightness.light;
    return BlocBuilder<FiltersCubit, FiltersState>(
      builder: (context, state) {
        final bool isSelected = cubit.selectedFilter.id == filter.id;
        return GestureDetector(
          onTap: () {
            cubit.selectFilter(filter);
            recentCoursesCubit.recentCourses.clear();
            recentCoursesCubit.getRecentCourses(categoryId: filter.id, reset: true);
          },
          child: isLightTheme
              ? Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 8.h,
                    horizontal: 16.w,
                  ),
                  decoration: BoxDecoration(
                    color: DynamicColors.backgroundCard(context),
                    gradient: isSelected
                        ? const LinearGradient(
                            colors: [
                              AppColors.greenBrand,
                              Color(0xff400DE5),
                            ],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: isSelected ? Colors.transparent : AppColors.greenBrand,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      filter.name,
                      style: TextStyles.styleH1Bold14(
                        context,
                        color: isSelected ? context.colorScheme.primary : context.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                )
              : Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 8.h,
                    horizontal: 16.w,
                  ),
                  decoration: BoxDecoration(
                    color: DynamicColors.backgroundCardInverse(context),
                    gradient: isSelected
                        ? const LinearGradient(
                            colors: [
                              AppColors.greenBrand,
                              Color(0xff400DE5),
                            ],
                          )
                        : null,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                    child: Text(
                      filter.name,
                      style: TextStyles.styleH1Bold14(
                        context,
                        color: isSelected ? AppColors.textDark : AppColors.textLight,
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
