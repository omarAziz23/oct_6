import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/study_hall/data/models/tabs/lectures_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lectures_pdf_viewer.dart';

class LecturesMedia extends StatelessWidget {
  const LecturesMedia({
    super.key,
    required this.lectures,
  });

  final List<LectureModel> lectures;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<StudyHallCubit>();
    final activeIndex = cubit.lectureStepActiveIndex;

    final media = lectures.isNotEmpty && lectures[activeIndex].lectureMedia.isNotEmpty ? lectures[activeIndex].lectureMedia.first : null;

    final String? pdfUrl = media?.media;
    final String? videoUrl = media?.videoUrl;

    final bool hasPdf = pdfUrl != null && pdfUrl.isNotEmpty;
    final bool hasVideo = videoUrl != null && videoUrl.isNotEmpty;

    return Container(
      color: DynamicColors.background(context),
      child: BlocBuilder<StudyHallCubit, StudyHallState>(
        buildWhen: (prev, curr) => curr is LectureMediaSwitched,
        builder: (context, state) {
          if (hasPdf && hasVideo) {
            // Both exist → use switch logic
            if (cubit.isPdf) {
              return LecturePdfViewer(pdfUrl: pdfUrl);
            } else {
              return _buildVideoButton(context, videoUrl);
            }
          } else if (hasPdf) {
            // Only PDF
            return LecturePdfViewer(pdfUrl: pdfUrl);
          } else if (hasVideo) {
            // Only Video
            return _buildVideoButton(context, videoUrl);
          } else {
            // Neither available
            return Center(
              child: Text(
                'لا يوجد محتوى متاح',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildVideoButton(BuildContext context, String url) {
    return Container(
      color: DynamicColors.background(context),
      child: Center(
        child: SizedBox(
          height: 66.h,
          width: 200.w,
          child: AppButton(
            onTap: () => launchAppUrl(url),
            title: 'عرض الفيديو',
          ),
        ),
      ),
    );
  }
}
