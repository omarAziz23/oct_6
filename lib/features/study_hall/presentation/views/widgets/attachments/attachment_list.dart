import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/features/study_hall/data/models/tabs/attachment_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/attachments/attachment_list_item.dart';
import 'package:open_file/open_file.dart';

class AttachmentList extends StatelessWidget {
  const AttachmentList({super.key,required this.attachments});
  final List<AttachmentModel> attachments;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
      sliver: SliverList.separated(
        itemCount: attachments.length,
        separatorBuilder: (_, __) => 8.verticalSpace,
        itemBuilder: (context, index) {
          final attachment = attachments[index];
          return InkWell(
            borderRadius: BorderRadius.circular(8.r),
            onTap: () async {
              final cubit = context.read<StudyHallCubit>();
              final filePath = cubit.downloadedFilePaths[index];
              if (attachment.attachPathUrl == null) {
                ToastHelper.showErrorToast('لا يمكن تحميل الملف');
                return;
              }
              if (filePath != null) {
                await OpenFile.open(filePath);
              } else {
                await cubit.downloadAttachment(
                  index: index,
                  url: attachment.attachPathUrl!,
                  fileName: attachment.attachName,
                );
              }
            },
            child: AttachmentListItem(
              index: index,
              attachments: attachments,
            ),
          );
        },
      ),
    );
  }
}