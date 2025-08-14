import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/quiz_args_model.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/study_hall/data/models/tabs/quizzes_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_bottom_sheet_header.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/quiz/quiz_details_bloc_builder.dart';

class QuizDetailsBottomSheet extends StatelessWidget {
  const QuizDetailsBottomSheet({super.key, required this.quiz, required this.studyHallParentCubit});

  final QuizzesModel quiz;
  final StudyHallCubit studyHallParentCubit;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudyHallCubit>();
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      child: Column(
        children: [
          QuizBottomSheetHeader(
            quiz: quiz,
          ),
          Divider(
            height: 0,
            color: DynamicColors.background(context),
          ),
          QuizDetailsBlocBuilder(
            quizD: quiz,
          ),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: AppButton(
              onTap: () {
                context.pop();
                context.pushNamed(
                  Routes.quizQuestions,
                  arguments: QuizArgsModel(
                    quiz: cubit.quiz,
                    studyHallCubit: studyHallParentCubit,
                  ),
                );
              },
              isLoading: context.watch<StudyHallCubit>().state is QuizLoading,
              titleWidget: quiz.quizStatus.name == 'New'
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'بدا الكويز',
                          style: TextStyles.styleH1Bold16(
                            context,
                            color: AppColors.textWhite,
                          ),
                        ),
                        8.horizontalSpace,
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColors.textWhite,
                          size: 16.r,
                        )
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppSvgs.refresh,
                          colorFilter: const ColorFilter.mode(
                            AppColors.textWhite,
                            BlendMode.srcIn,
                          ),
                          width: 24.w,
                          height: 24.h,
                        ),
                        8.horizontalSpace,
                        Text(
                          'اعادة الكويز',
                          style: TextStyles.styleH1Bold16(
                            context,
                            color: AppColors.textWhite,
                          ),
                        ),
                      ],
                    ),
              borderRadius: BorderRadius.all(
                Radius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
