import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/online_courses/online_courses_grid_item.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/online_courses/online_courses_list_item.dart';

class OnlineCoursesBody extends StatefulWidget {
  const OnlineCoursesBody({super.key, required this.courses});

  final List<OnlineCourseModel> courses;

  @override
  State<OnlineCoursesBody> createState() => _OnlineCoursesBodyState();
}

class _OnlineCoursesBodyState extends State<OnlineCoursesBody> {
  late final ScrollController scrollController;
  late final MyCoursesCubit coursesCubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    coursesCubit = context.read<MyCoursesCubit>();
  }

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController()..addListener(onScroll);
  }

  void onScroll() {
    coursesCubit.tryPaginateOnlineCourses(
      scroll: scrollController.position.pixels,
      maxScroll: scrollController.position.maxScrollExtent,
    );
  }

  @override
  Widget build(BuildContext context) {
    final MyCoursesLayoutCubit cubit = context.read<MyCoursesLayoutCubit>();
    return ListView.separated(
      controller: scrollController,
      padding: EdgeInsets.symmetric(vertical: 16.w),
      itemBuilder: (context, index) {
        if (index == widget.courses.length) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        }
        return BlocBuilder<MyCoursesLayoutCubit, MyCoursesLayoutState>(
          builder: (context, state) {
            if (cubit.isGrid) {
              return OnlineCoursesGridItem(
                course: widget.courses[index],
                index: index,
              );
            } else {
              return OnlineCoursesListItem(
                course: widget.courses[index],
              );
            }
          },
        );
      },
      separatorBuilder: (_, __) => 8.verticalSpace,
      itemCount: coursesCubit.state is OnlineCoursesPaginationLoading ? widget.courses.length + 1 : widget.courses.length,
    );
  }
}
