import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lectures.dart';

class LecturesBlocBuilder extends StatelessWidget {
  const LecturesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      buildWhen: (previous, current) =>
          current is LecturesLoading ||
          current is LecturesSuccess ||
          current is LecturesFailure,
      builder: (context, state) {
        switch (state) {
          case LecturesLoading():
            return _buildLoading();
          case LecturesSuccess():
            return _buildSuccess(state, context);
          case LecturesFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return _buildFailure(context, 'حدث خطأ غير متوقع');
        }
      },
    );
  }

  Widget _buildSuccess(LecturesSuccess state, BuildContext context) {
    return state.lectures.isNotEmpty
        ? Lectures(
            lectures: state.lectures,
          )
        : SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'لا يوجد محاضرات',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }

  Widget _buildLoading() {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
