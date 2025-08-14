import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/profile/presentation/manager/exam_schedule_cubit/exam_schedule_cubit.dart';
import 'package:october_6/features/profile/presentation/views/exams_schedule/widgets/exams_schedule_body.dart';

class ExamsScheduleView extends StatelessWidget {
  const ExamsScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<ExamScheduleCubit>()..getExamSchedule(),
      child: Scaffold(
        appBar: const CustomAppBar(title: 'جدول الامتحانات'),
        body: const ExamsScheduleBody(),
        backgroundColor: DynamicColors.backgroundCard(context),
      ),
    );
  }
}
