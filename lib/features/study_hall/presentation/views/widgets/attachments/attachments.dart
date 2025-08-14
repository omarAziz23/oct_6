import 'package:flutter/material.dart';
import 'package:october_6/features/study_hall/data/models/tabs/attachment_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/attachments/attachment_list.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/attachments/download_all_attachments_button.dart';
import 'package:sliver_tools/sliver_tools.dart';

class Attachments extends StatelessWidget {
  const Attachments({super.key, required this.attachments});
  final List<AttachmentModel> attachments;

  @override
  Widget build(BuildContext context) {
    return MultiSliver(
      children: [
        DownloadAllAttachmentsButton(attachments: attachments),
        AttachmentList(attachments: attachments)
      ],
    );
  }
}
