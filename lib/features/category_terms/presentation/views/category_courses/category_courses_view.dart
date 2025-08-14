import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/arguments_models/category_courses_args.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_request.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/manager/courses_layout_cubit/layout_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/category_courses_body.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/category_terms_app_bar_actions.dart';

class CategoryCoursesView extends StatelessWidget {
  const CategoryCoursesView({super.key, required this.categoryCoursesArgs});

  final CategoryCoursesArgs categoryCoursesArgs;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            return getIt.get<CategoryTermCubit>()
              ..getCoursesByCategorySemesterId(
                categoryCourseRequest: CategoryCourseRequest(
                  categoryId: [
                    categoryCoursesArgs.categoryId,
                  ],
                  semesterId: [
                    categoryCoursesArgs.semester.id,
                  ],
                ),
              );
          },
        ),
        BlocProvider(
          create: (context) => getIt.get<CoursesLayoutCubit>(),
        ),
      ],
      child: Scaffold(
        appBar: CustomAppBar(
          title: categoryCoursesArgs.semester.name,
          actions: const [
            CategoryTermsAppBarActions(),
          ],
        ),
        body: const CategoryCoursesBody(),
      ),
    );
  }
}
