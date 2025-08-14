import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/tabs_id.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/study_hall/data/models/course_content_request.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class StudyHallTabBar extends StatelessWidget {
  const StudyHallTabBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> tabTitles = [
      'المنهج',
      'المحاضرات المباشرة',
      'المرفقات',
      'المهام',
      'سؤال الطالب للمدرب',
      'الكويزات',
    ];

    return BlocBuilder<StudyHallCubit, StudyHallState>(
      buildWhen: (previous, current) => current is StudyHallTabUpdated,
      builder: (context, state) {
        final StudyHallCubit cubit = context.read<StudyHallCubit>();
        return SizedBox(
          height: 42.h,
          child: ListView.separated(
            itemBuilder: (context, index) {
              final bool isSelected = cubit.selectedStudyHallTab == index;
              return InkWell(
                onTap: () {
                  cubit.changeQuestionTab(index);
                  switch (index) {
                    case 0:
                      cubit.getLectures(
                        courseContentRequest: CourseContentRequest(
                          courseId: cubit.courseId,
                          tabId: TabsId.lectureTabId,
                        ),
                      );
                    case 1:
                      cubit.getMeetings(
                        courseContentRequest: CourseContentRequest(
                          courseId: cubit.courseId,
                          tabId: TabsId.meetingTabId,
                        ),
                      );
                    case 2:
                      cubit.resetDownloads();
                      cubit.getAttachments(
                        courseContentRequest: CourseContentRequest(
                          courseId: cubit.courseId,
                          tabId: TabsId.attachmentTabId,
                        ),
                      );
                    case 3:
                      cubit.tasks.clear();
                      cubit.getTasks(
                        courseContentRequest: CourseContentRequest(
                          courseId: cubit.courseId,
                          tabId: TabsId.taskTabId,
                        ),
                      );
                    case 4:
                      cubit.getStudentQuestions(
                        courseContentRequest: CourseContentRequest(
                          courseId: cubit.courseId,
                          tabId: TabsId.questionTabId,
                        ),
                      );
                    case 5:
                      cubit.quizzes.clear();
                      cubit.getQuizzes(
                        courseContentRequest: CourseContentRequest(
                          courseId: cubit.courseId,
                          tabId: TabsId.quizTabId,
                        ),
                      );
                  }
                },
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                      ),
                      child: Center(
                        child: isSelected
                            ? AppGradientText(
                                text: tabTitles[index],
                                style: TextStyles.styleSubtitleMedium14(context),
                              )
                            : Text(
                                tabTitles[index],
                                style: TextStyles.styleParagraphRegular14(context),
                              ),
                      ),
                    ),
                    if (isSelected)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 2.h,
                          decoration: const BoxDecoration(
                            gradient: AppColors.appGradient,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => 16.horizontalSpace,
            itemCount: tabTitles.length,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
          ),
        );
      },
    );
  }
}
