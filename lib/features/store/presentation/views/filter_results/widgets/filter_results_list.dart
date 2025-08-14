import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/filters/filter_course_model.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filter_result_cubit/filter_result_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_all_grid_item.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_all_list_item.dart';

class FilterResultsList extends StatefulWidget {
  const FilterResultsList({super.key, required this.filteredCourses});

  final List<FilterCourseModel> filteredCourses;

  @override
  State<FilterResultsList> createState() => _FilterResultsListState();
}

class _FilterResultsListState extends State<FilterResultsList> {
  late final ScrollController scrollController;
  late final FilterResultCubit cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit = context.read<FilterResultCubit>();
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
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final FilterLayoutCubit cubit = context.read<FilterLayoutCubit>();
    return ListView.separated(
      controller: scrollController,
      padding: EdgeInsets.symmetric(vertical: 2.w),
      itemBuilder: (context, index) {
        return BlocBuilder<FilterLayoutCubit, FilterLayoutState>(
          builder: (context, state) {
            if (index == widget.filteredCourses.length) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.greenBrand,
                ),
              );
            } else {
              final FilterCourseModel filteredCourse = widget.filteredCourses[index];
              final ProductItemModel product = ProductItemModel(
                courseId: filteredCourse.id,
                courseName: filteredCourse.name,
                mainImagePathUrl: filteredCourse.mainImagePathUrl,
                categoryName: filteredCourse.categoryName,
                discount: filteredCourse.discount.toInt(),
                price: filteredCourse.price.toInt(),
                priceAfterDiscount: filteredCourse.priceAfterDiscount.toInt(),
                review: filteredCourse.review,
              );
              if (cubit.isGrid) {
                return ShowAllListItem(product: product);
              } else {
                return ShowAllGridItem(product: product);
              }
            }
          },
        );
      },
      separatorBuilder: (_, __) => 8.verticalSpace,
      itemCount: widget.filteredCourses.length,
    );
  }
}
