import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request.dart';
import 'package:october_6/features/request/presentation/manager/previous_requests_cubit/previous_requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/previous_requests/previous_requests_body.dart';

class PreviousRequestsView extends StatelessWidget {
  const PreviousRequestsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt.get<PreviousRequestsCubit>();
        cubit.getStudentRequests(
          request: StudentRequest(
            studentCode: cubit.studentCode,
            status: 'all',
          ),
          page: 1,
        );
        return cubit;
      },
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        appBar: const CustomAppBar(title: 'طلباتى السابقة'),
        body: const PreviousRequestsBody(),
      ),
    );
  }
}
