import 'package:flutter/material.dart';
import 'package:october_6/features/study_hall/data/models/zoom_meeting_info.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/zoom_meeting/zoom_meeting_body.dart';

class ZoomMeetingView extends StatelessWidget {
  const ZoomMeetingView({super.key, required this.meetingInfo});

  final ZoomMeetingInfo meetingInfo;

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ZoomMeetingBody(),
    );
  }
}
