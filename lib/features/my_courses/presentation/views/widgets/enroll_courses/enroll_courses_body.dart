import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/enroll_courses/my_courses_grid/enroll_courses_grid_bloc_builder.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/enroll_courses/my_courses_list/enroll_courses_list_bloc_builder.dart';

class EnrollCoursesBody extends StatelessWidget {
  const EnrollCoursesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return context.watch<MyCoursesLayoutCubit>().isGrid
        ? const EnrollCoursesGridBlocBuilder()
        : const EnrollCoursesListBlocBuilder();
  }
}
