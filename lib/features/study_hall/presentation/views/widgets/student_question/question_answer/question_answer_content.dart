import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/data/models/question_answer_model.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/question_answer/answers_list_item.dart';

class QuestionAnswerContent extends StatelessWidget {
  const QuestionAnswerContent({
    super.key,
    required this.questionAnswer,
  });

  final QuestionAnswerModel questionAnswer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: 8.verticalSpace,
          ),
          SliverToBoxAdapter(
            child: Text(
              questionAnswer.reply,
              style: TextStyles.styleSubtitleMedium14(
                context,
                color: DynamicColors.textParagraph(context),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: 8.verticalSpace,
          ),
          SliverList.separated(
            itemBuilder: (context, index) {
              return AnswersListItem(
                answerAttachment: questionAnswer.answersAttachments[index].pathUrl,
              );
            },
            separatorBuilder: (context, index) => 8.verticalSpace,
            itemCount: questionAnswer.answersAttachments.length,
          ),
        ],
      ),
    );
  }
}
