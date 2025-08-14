import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/widgets/custom_tab_bar.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request.dart';
import 'package:october_6/features/request/presentation/manager/previous_requests_cubit/previous_requests_cubit.dart';

class PreviousRequestsTabs extends StatelessWidget {
  const PreviousRequestsTabs({super.key});

  static const List<String> tabTitles = [
    'الكل',
    'تمت الموافقة',
    'قيد الانتظار',
    'تم الرفض',
  ];

  static const List<String> statuses = [
    'all',
    'accept',
    'pending',
    'refuse',
  ];

  @override
  Widget build(BuildContext context) {
    final PreviousRequestsCubit cubit = context.read<PreviousRequestsCubit>();

    return BlocBuilder<PreviousRequestsCubit, PreviousRequestsState>(
      buildWhen: (previous, current) => current is ChangeRequestsTabIndex,
      builder: (context, state) {
        return CustomTabBar(
          tabTitles: tabTitles,
          selectedIndex: cubit.selectedRequestsTabIndex,
          onTabChanged: (index) {
            cubit.changeRequestsTabIndex(index, statuses[index]);
            cubit.getStudentRequests(
              request: StudentRequest(
                studentCode: cubit.studentCode,
                status: statuses[index],
              ),
              page: 1,
            );
          },
        );
      },
    );
  }
}
