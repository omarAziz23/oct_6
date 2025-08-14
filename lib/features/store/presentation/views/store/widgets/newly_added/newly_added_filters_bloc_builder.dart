import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/manager/recent_courses_cubit/recent_courses_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/newly_added/newly_added_filter_tabs.dart';

class NewlyAddedFiltersBlocBuilder extends StatelessWidget {
  const NewlyAddedFiltersBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final FiltersCubit filtersCubit = context.read<FiltersCubit>();
    final RecentCoursesCubit recentCoursesCubit = context.read<RecentCoursesCubit>();
    return BlocConsumer<FiltersCubit, FiltersState>(
      listenWhen: (previous, current) => current is FiltersSuccess,
      listener: (context, state) {
        if (state is FiltersSuccess) {
          recentCoursesCubit.getRecentCourses(categoryId: filtersCubit.selectedFilter.id);
        }
      },
      buildWhen: (previous, current) => current is! FilterTabUpdated,
      builder: (context, state) {
        switch (state) {
          case FiltersLoading():
            return buildLoading(context);
          case FiltersSuccess():
            return NewlyAddedFilterTabs(offers: state.filters.category);
          case FiltersFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildLoading(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return AppShimmer(
            borderRadius: BorderRadius.circular(8.r),
            width: 84.w,
          );
        },
        separatorBuilder: (_, __) => 8.horizontalSpace,
        itemCount: 5,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 40.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
