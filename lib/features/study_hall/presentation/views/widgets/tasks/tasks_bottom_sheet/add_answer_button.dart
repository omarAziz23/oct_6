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
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/data/models/upload_task_answer_request.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class AddAnswerButton extends StatelessWidget {
  const AddAnswerButton({
    super.key,
    required this.task,
    required this.cubit,
  });

  final TaskModel task;
  final StudyHallCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StudyHallCubit, StudyHallState>(
      listenWhen: (previous, current) =>
          current is UploadTaskAnswerSuccess ||
          current is UploadTaskAnswerFailure,
      buildWhen: (previous, current) => current is UploadTaskAnswerLoading,
      listener: (context, state) {
        if (state is UploadTaskAnswerFailure) {
          ToastHelper.showErrorToast(state.errorMessage);
        } else if (state is UploadTaskAnswerSuccess) {
          context.pop();
          cubit.getTasks(
            courseContentRequest: CourseContentRequest(
              courseId: cubit.courseId,
              tabId: TabsId.taskTabId,
            ),
          );
          context.pushNamed(
            Routes.successView,
            arguments: SuccessModel(appBarTitle: 'المهام', message: 'تم ارفاق الاجابة بنجاح'),
          );
        }
      },
      builder: (context, state) {
        final StudyHallCubit cubit = context.read<StudyHallCubit>();
        return Padding(
          padding: EdgeInsets.all(16.r),
          child: AppButton(
            onTap: () {
              if (cubit.selectedFile == null) {
                ToastHelper.showErrorToast('يجب اختيار الملف اولا');
                return;
              } else {
                cubit.uploadTaskAnswer(
                  uploadTaskAnswerRequest: UploadTaskAnswerRequest(
                    courseTaskId: task.taskId,
                    taskAnswerFile: cubit.selectedFile!,
                  ),
                );
              }
            },
            title: 'ارفق الاجابة',
            borderRadius: BorderRadius.all(
              Radius.circular(12.r),
            ),
            isLoading: state is UploadTaskAnswerLoading,
          ),
        );
      },
    );
  }
}
