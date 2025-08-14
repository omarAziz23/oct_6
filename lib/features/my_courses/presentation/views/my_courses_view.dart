import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/my_courses_body.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_body.dart';

class MyCoursesView extends StatelessWidget {
  const MyCoursesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final MyCoursesCubit cubit = getIt.get<MyCoursesCubit>();
        if (isUser) {
          cubit.getEnrollmentCourses();
        }
        return cubit;
      },
      child: SafeArea(
        child: isUser ? const MyCoursesBody() : const RegisterBody(),
      ),
    );
  }
}
