import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/my_courses/data/model/enrollment_course_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/enroll_courses/my_courses_list/enroll_courses_list_view_item.dart';

class EnrollCoursesListView extends StatefulWidget {
  const EnrollCoursesListView({super.key, required this.courses});

  final List<EnrollmentCourseModel> courses;

  @override
  State<EnrollCoursesListView> createState() => _EnrollCoursesListViewState();
}

class _EnrollCoursesListViewState extends State<EnrollCoursesListView> {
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
    return ListView.separated(
      controller: scrollController,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      separatorBuilder: (context, index) => 8.verticalSpace,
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
          child: EnrollCoursesListViewItem(
            course: widget.courses[index],
          ),
        );
      },
    );
  }
}
