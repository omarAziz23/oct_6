import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/profile/presentation/manager/lecture_schedule/lecture_schedule_cubit.dart';
import 'package:october_6/features/profile/presentation/views/lecture_schedule/widgets/lecture_schedule_body.dart';

class LectureScheduleView extends StatelessWidget {
  const LectureScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<LectureScheduleCubit>()..getLectureSchedule(),
      child: Scaffold(
        appBar: const CustomAppBar(title: 'جدول المحاضرات'),
        body: const LectureScheduleBody(),
        backgroundColor: DynamicColors.backgroundCard(context),
      ),
    );
  }
}
