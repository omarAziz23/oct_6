import 'package:flutter/material.dart';
import 'package:october_6/features/request/data/models/request_reason_model.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/reasons_attachment.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/select_reason.dart';

class StudentReasons extends StatelessWidget {
  const StudentReasons({
    super.key,
    required this.requestReasons,
  });

  final List<RequestReasonModel> requestReasons;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SelectReason(
          requestReasons: requestReasons,
        ),
        const ReasonsAttachment(),
      ],
    );
  }
}
