import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/models/arguments_models/study_hall_args.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/manager/check_enrollment_cubit/check_enrollment_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_now_button.dart';

class CategoryTermButton extends StatelessWidget {
  const CategoryTermButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CategoryTermCubit cubit = context.read<CategoryTermCubit>();
    return BlocBuilder<CheckEnrollmentCubit, CheckEnrollmentState>(
      builder: (context, state) {
        if (!isUser) {
          return Container(
            height: 98.h,
            padding: EdgeInsets.all(16.r),
            child: const RegisterNowButton(),
          );
        }
        if (state is CheckCourseEnrollLoading) {
          return Padding(
            padding: EdgeInsets.all(16.r),
            child: AppShimmer(
              height: 72.h,
              borderRadius: BorderRadius.circular(16.r),
              width: double.infinity,
            ),
          );
        } else if (state is CheckCourseEnrollSuccess) {
          return Container(
            height: 98.h,
            padding: EdgeInsets.all(16.r),
            child: isUser && state.enrollment.data
                ? AppButton(
                    onTap: () {
                      context.pushNamed(
                        Routes.studyHall,
                        arguments: StudyHallArgs(
                          courseName: cubit.course?.name ?? '',
                          courseId: cubit.course?.id ?? 0,
                        ),
                      );
                    },
                    title: 'قاعة الدراسة',
                  )
                : const RegisterNowButton(),
          );
        } else if (state is CheckCourseEnrollFailure) {
          final message = state.errorMessage;
          String displayMessage;

          if (message == 'NotCourseEnroll') {
            displayMessage = 'أنت لست مسجلًا في هذا المقرر يرجى التأكد من التسجيل أولاً.';
          } else if (message == 'AvailableForNextSemester') {
            displayMessage = 'هذا المقرر غير متاح في الترم الحالي وسيكون متاحًا في الترم القادم.';
          } else {
            displayMessage = 'حدث خطأ غير متوقع يرجى المحاولة مرة أخرى أو التواصل مع الدعم.';
          }

          return Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: Text(
              displayMessage,
              style: TextStyles.styleH1Bold16(context),
              textAlign: TextAlign.center,
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
