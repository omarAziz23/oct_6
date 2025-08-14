import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/my_courses/data/model/enrollment_course_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/enroll_courses/my_courses_grid/enroll_courses_grid_view_item.dart';

class EnrollCoursesGridView extends StatefulWidget {
  const EnrollCoursesGridView({
    super.key,
    required this.courses,
  });

  final List<EnrollmentCourseModel> courses;

  @override
  State<EnrollCoursesGridView> createState() => _EnrollCoursesGridViewState();
}

class _EnrollCoursesGridViewState extends State<EnrollCoursesGridView> {
  late final ScrollController scrollController;
  late final MyCoursesCubit cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit = context.read<MyCoursesCubit>();
  }

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController()..addListener(onScroll);
  }

  void onScroll() {
    cubit.tryPaginateEnrollmentCourses(
      scroll: scrollController.position.pixels,
      maxScroll: scrollController.position.maxScrollExtent,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      controller: scrollController,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8.h,
        crossAxisSpacing: 8.w,
        childAspectRatio: 176.5.w / 240.75.h,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
        horizontal: 16.w,
      ),
      itemCount: cubit.state is EnrollmentCoursesPaginationLoading ? widget.courses.length + 1 : widget.courses.length,
      itemBuilder: (context, index) {
        if (index == widget.courses.length) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        }
        return GestureDetector(
          onTap: () {
            context.pushNamed(
              Routes.categoryTermsDetails,
              arguments: widget.courses[index].courseId.toString(),
            );
          },
          child: EnrollCoursesGridViewItem(
            course: widget.courses[index],
          ),
        );
      },
    );
  }
}
