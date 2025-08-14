import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_course_model.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/manager/recent_courses_cubit/recent_courses_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/card_list_item.dart';

class NewlyAddedListView extends StatefulWidget {
  const NewlyAddedListView({
    super.key,
    required this.recentCourses,
  });

  final List<RecentCourseModel> recentCourses;

  @override
  State<NewlyAddedListView> createState() => _NewlyAddedListViewState();
}

class _NewlyAddedListViewState extends State<NewlyAddedListView> {
  late final ScrollController scrollController;
  late final RecentCoursesCubit cubit;
  late final FiltersCubit filtersCubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit = context.read<RecentCoursesCubit>();
    filtersCubit = context.read<FiltersCubit>();
  }

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController()..addListener(onScroll);
  }

  void onScroll() {
    cubit.tryPaginate(
      scroll: scrollController.position.pixels,
      maxScroll: scrollController.position.maxScrollExtent,
      categoryId: filtersCubit.selectedFilter.id,
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 412.h,
      child: ListView.separated(
        controller: scrollController,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == widget.recentCourses.length) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.greenBrand,
              ),
            );
          }
          final RecentCourseModel course = widget.recentCourses[index];
          return CardListItem(
            product: ProductItemModel(
              courseId: course.id,
              courseName: course.name,
              mainImagePathUrl: course.mainImagePathUrl,
              categoryName: course.categoryName,
              discount: course.discount.toInt(),
              price: course.price.toInt(),
              priceAfterDiscount: course.priceAfterDiscount.toInt(),
              review: course.review,
            ),
          );
        },
        separatorBuilder: (_, __) => 16.horizontalSpace,
        itemCount: cubit.state is RecentCoursesPaginationLoading ? widget.recentCourses.length + 1 : widget.recentCourses.length,
      ),
    );
  }
}
