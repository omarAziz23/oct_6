import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/profile_questions/widgets/profile_questions_body.dart';

class ProfileQuestions extends StatelessWidget {
  const ProfileQuestions({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<ProfileCubit>(),
      child: Scaffold(
        backgroundColor: context.colorScheme.primary,
        appBar: CustomAppBar(title: title),
        body: const ProfileQuestionsBody(),
      ),
    );
  }
}
