import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/category_terms/presentation/manager/courses_layout_cubit/layout_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_grid/category_courses_grid_bloc_builder.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_list/category_courses_list_bloc_builder.dart';

class CategoryCoursesBody extends StatelessWidget {
  const CategoryCoursesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesLayoutCubit, CoursesLayoutState>(
      builder: (context, state) {
        bool isGrid = context.read<CoursesLayoutCubit>().isGrid;
        return isGrid ? const CategoryCoursesGridBlocBuilder() : const CategoryCoursesListBlocBuilder();
      },
    );
  }
}
