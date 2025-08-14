import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/student_question/add_new_question_bottom_sheet/add_new_question_bottom_sheet.dart';

class AddQuestionButton extends StatelessWidget {
  const AddQuestionButton({super.key});

  void _showAddQuestionBottomSheet(BuildContext context, StudyHallCubit cubit) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      elevation: 0,
      backgroundColor: DynamicColors.backgroundCard(context),
      builder: (context) {
        return BlocProvider(
          create: (context) => getIt.get<StudyHallCubit>(),
          child: AddNewQuestionBottomSheet(
            cubit: cubit,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return GestureDetector(
      onTap: () => _showAddQuestionBottomSheet(context,cubit),
      child: DottedBorder(
        padding: EdgeInsets.all(10.r),
        color: AppColors.greenBrand,
        dashPattern: const [6, 3],
        borderType: BorderType.RRect,
        radius: Radius.circular(12.r),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppSvgs.addCircleFill),
            SizedBox(width: 8.w),
            AppGradientText(
              text: 'إضافة سؤال جديد',
              style: TextStyles.styleH1Bold16(context),
            ),
          ],
        ),
      ),
    );
  }
}
