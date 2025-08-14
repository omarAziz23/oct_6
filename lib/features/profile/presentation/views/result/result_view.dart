import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
// import 'package:october_6/core/shared/shared_pref_helper.dart';
// import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/profile/data/models/result_model/result_request.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/result/widgets/result_bloc_builder.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key});

  @override
  Widget build(BuildContext context) {
    //final String code = SharedPrefHelper.getString(key: SharedPrefKeys.code);
    const String testCode = '1239907';
    return BlocProvider(
      create: (context) => getIt.get<ProfileCubit>()
        ..getResults(
          request: ResultRequest(
            studentCode: testCode,
          ),
        ),
      child: Scaffold(
        appBar: const CustomAppBar(title: 'النتيجة'),
        body: const ResultBlocBuilder(),
        backgroundColor: DynamicColors.backgroundCard(context),
      ),
    );
  }
}
