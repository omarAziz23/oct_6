import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/arguments_models/request_model.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/request/presentation/manager/download_cubit/download_cubit.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_body.dart';

class RequestView extends StatelessWidget {
  const RequestView({
    super.key,
    required this.requestArgs,
  });

  final RequestArgsModel requestArgs;

  @override
  Widget build(BuildContext context) {
    log('The Request Type id is: ${requestArgs.category?.id} | And The Request is: ${requestArgs.category?.name}');
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final RequestsCubit cubit = getIt.get<RequestsCubit>();
            if (requestArgs.category != null) {
              cubit.setCategory(requestArgs.category!);
            }
            cubit.getStudentInformation();
            return cubit;
          },
        ),
        BlocProvider(
          create: (context) => getIt.get<DownloadCubit>(),
        ),
      ],
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        appBar: const CustomAppBar(title: 'انشاء طلب جديد'),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: RequestBody(
              studentRequestModel: requestArgs.studentRequestModel,
              requestType: requestArgs.requestType,
            ),
          ),
        ),
      ),
    );
  }
}
