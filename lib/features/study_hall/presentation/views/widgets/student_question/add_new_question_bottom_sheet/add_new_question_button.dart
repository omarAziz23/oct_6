import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/tabs_id.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/models/arguments_models/success_model.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/study_hall/data/models/course_content_request.dart';
import 'package:october_6/features/study_hall/data/models/regiser_course_question_request.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class AddNewQuestionButton extends StatelessWidget {
  const AddNewQuestionButton({
    super.key,
    required this.parentCubit,
  });

  final StudyHallCubit parentCubit;

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return BlocConsumer<StudyHallCubit, StudyHallState>(
      listenWhen: (previous, current) => current is AddNewQuestionSuccess || current is AddNewQuestionFailure,
      buildWhen: (previous, current) => current is AddNewQuestionLoading,
      listener: (context, state) {
        if (state is AddNewQuestionSuccess) {
          context.pop();
          parentCubit.getStudentQuestions(
            courseContentRequest: CourseContentRequest(
              courseId: parentCubit.courseId,
              tabId: TabsId.questionTabId,
            ),
          );
          context.pushNamed(
            Routes.successView,
            arguments: SuccessModel(appBarTitle: 'سؤال الطالب للمدرب', message: 'تم اضافة السؤال بنجاح'),
          );
        } else if (state is AddNewQuestionFailure) {
          context.pop();
          ToastHelper.showErrorToast(state.errorMessage);
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.all(16.r),
          child: AppButton(
            onTap: () {
              if (cubit.questionFormKey.currentState!.validate()) {
                cubit.addNewQuestion(
                  registerCourseQuestionRequest: RegisterCourseQuestionRequest(
                    courseId: parentCubit.courseId,
                    question: cubit.questionController.text.trim(),
                    questionFile: cubit.selectedFile,
                  ),
                );
              }
            },
            title: 'اضافة السؤال',
            isLoading: state is AddNewQuestionLoading,
          ),
        );
      },
    );
  }
}
