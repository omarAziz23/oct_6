import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/courses/presentation/manager/courses/courses_cubit.dart';
import 'package:october_6/features/courses/presentation/manager/user_category/user_category_cubit.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/semesters_body.dart';

class SemesterView extends StatelessWidget {
  const SemesterView({super.key, required this.category});

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<CoursesCubit>()..getSemesters(),
        ),
        BlocProvider(
          create: (context) => getIt.get<UserCategoryCubit>()
            ..getCategoryForUser(
              id: category.id.toString(),
            ),
        ),
      ],
      child: Scaffold(
        appBar: CustomAppBar(
          title: category.name,
        ),
        body: SemestersBody(
          category: category,
        ),
      ),
    );
  }
}
