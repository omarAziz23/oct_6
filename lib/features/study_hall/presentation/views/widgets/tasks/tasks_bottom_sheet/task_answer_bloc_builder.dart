import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/features/study_hall/data/models/tabs/task_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/attachment_container.dart';
import 'package:october_6/core/widgets/dotted_upload_container.dart';

class TaskAnswerBlocBuilder extends StatelessWidget {
  const TaskAnswerBlocBuilder({
    super.key,
    required this.task,
  });

  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    if (task.clientTaskAttachment != null) {
      return AttachmentContainer(
        attachment: task.clientTaskAttachment!.answer,
        fileName: task.taskName,
      );
    } else {
      return BlocBuilder<StudyHallCubit, StudyHallState>(
        buildWhen: (previous, current) => current is FilePicked,
        builder: (context, state) {
          final StudyHallCubit cubit = context.read<StudyHallCubit>();
          if (cubit.selectedFile != null) {
            return AttachmentContainer(
              attachment: cubit.selectedFile!,
              readOnly: true,
            );
          } else {
            return DottedUploadContainer(
              onTap: () async {
                final ImagePicker picker = ImagePicker();
                final XFile? pickedImage = await picker.pickImage(source: ImageSource.gallery);

                if (pickedImage != null) {
                  File file = File(pickedImage.path);
                  cubit.pickFile(file);
                } else {
                  ToastHelper.showErrorToast('لم يتم اختيار صورة');
                }
              },
            );
          }
        },
      );
    }
  }
}
