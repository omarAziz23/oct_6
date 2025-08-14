import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/create_request/create_request_body.dart';

class CreateRequestView extends StatelessWidget {
  const CreateRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<RequestsCubit>()..getStudentCategory(),
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        appBar: const CustomAppBar(title: 'انشاء طلب جديد'),
        body: const CreateRequestBody(),
      ),
    );
  }
}
