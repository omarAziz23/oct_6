import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/manager/check_enrollment_cubit/check_enrollment_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_bloc_builder.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_button.dart';

class CategoryTermDetailsView extends StatelessWidget {
  const CategoryTermDetailsView({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) {
            return getIt.get<CategoryTermCubit>()..getCourseDetails(id: courseId);
          },
        ),
        BlocProvider(
          create: (context) => getIt.get<CheckEnrollmentCubit>(),
        ),
      ],
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        body: const SafeArea(
          child: CategoryTermBlocBuilder(),
        ),
        bottomNavigationBar: const CategoryTermButton(),
      ),
    );
  }
}
