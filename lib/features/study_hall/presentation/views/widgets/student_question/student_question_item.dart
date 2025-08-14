import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/models/arguments_models/academy_images_view_args.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/study_hall/data/models/tabs/student_question_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/question_answer/student_question_bottom_sheet_content.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/student_question_images.dart';

class StudentQuestionItem extends StatelessWidget {
  const StudentQuestionItem({
    super.key,
    required this.question,
    required this.index,
  });

  final StudentQuestionModel question;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: DynamicColors.border(context)),
      ),
      padding: EdgeInsets.all(8.r),
      child: Column(
        spacing: 8.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              question.questionImage != null
                  ? Text(
                      question.date == null ? 'لا يوجد تاريخ' : formatDateTime(DateTime.parse(question.date!)),
                      style: TextStyles.styleSubtitleMedium12(
                        context,
                        color: AppColors.disabled,
                      ),
                    )
                  : const SizedBox.shrink(),
              GestureDetector(
                onTap: question.isAnswered ? () => _showAnswerBottomSheet(context) : null,
                child: question.isAnswered
                    ? GestureDetector(
                        onTap: () => _showAnswerBottomSheet(context),
                        child: Row(
                          children: [
                            AppGradientText(
                              text: 'عرض إجابة المدرب',
                              style: TextStyles.styleH1Bold16(
                                context,
                                color: AppColors.greenBrand,
                              ),
                            ),
                            SvgPicture.asset(
                              AppSvgs.arrowLeft,
                              width: 24.w,
                              height: 24.h,
                            ),
                          ],
                        ),
                      )
                    : Row(
                        children: [
                          Text(
                            'عرض إجابة المدرب',
                            style: TextStyles.styleH1Bold16(
                              context,
                              color: DynamicColors.textParagraph(context),
                            ),
                          ),
                          SvgPicture.asset(
                            AppSvgs.arrowLeft,
                            width: 24.w,
                            height: 24.h,
                            colorFilter: ColorFilter.mode(
                              DynamicColors.iconsParagraph(context),
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
          Text(
            question.question,
            style: TextStyles.styleH1Bold16(context),
          ),
          if (question.questionImage != null)
            GestureDetector(
              onTap: () {
                log('tapped');
                context.pushNamed(
                  Routes.academyImagesViewer,
                  arguments: AcademyImagesViewArgs(
                    title: 'سؤال الطالب للمدرب',
                    images: [question.questionImage!],
                    selectedIndex: 0,
                  ),
                );
              },
              child: QuestionImages(
                images: [question.questionImage!],
              ),
            ),
        ],
      ),
    );
  }

  void _showAnswerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      elevation: 0,
      backgroundColor: DynamicColors.backgroundCard(context),
      builder: (context) {
        return BlocProvider(
          create: (context) => getIt.get<StudyHallCubit>()
            ..getQuestionAnswer(
              questionId: question.questionId.toString(),
            ),
          child: const StudentQuestionBottomSheetContent(),
        );
      },
    );
  }
}
