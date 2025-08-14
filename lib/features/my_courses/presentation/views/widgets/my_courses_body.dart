import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/my_courses/presentation/manager/my_courses_layout/my_courses_layout_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/enroll_courses/enroll_courses_body.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/my_courses_tab_bar.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/online_courses/online_courses_bloc_builder.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/payment_queue/pending_payment_bloc_builder.dart';

class MyCoursesBody extends StatelessWidget {
  const MyCoursesBody({super.key});

  @override
  Widget build(BuildContext context) {
    final MyCoursesLayoutCubit cubit = context.read<MyCoursesLayoutCubit>();
    return Column(
      children: [
        const MyCoursesTabBar(),
        Expanded(
          child: BlocBuilder<MyCoursesLayoutCubit, MyCoursesLayoutState>(
            buildWhen: (previous, current) => current is SelectedTabUpdated,
            builder: (context, state) {
              final int selectedIndex = cubit.selectedTab;
              switch (selectedIndex) {
                case 0:
                  return const EnrollCoursesBody();
                case 1:
                  return const OnlineCoursesBlocBuilder();
                case 2:
                  return const PendingPaymentBlocBuilder();
                default:
                  return Text(
                    'حدث خطأ غير معروف',
                    style: TextStyles.styleH1Bold16(context),
                    textAlign: TextAlign.center,
                  );
              }
            },
          ),
        ),
      ],
    );
  }
}
