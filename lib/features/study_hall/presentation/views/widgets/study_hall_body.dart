import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/arguments_models/study_hall_args.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/study_hall_header.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/study_hall_tab_bar.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/study_hall_tab_bar_view.dart';

class StudyHallBody extends StatelessWidget {
  const StudyHallBody({super.key, required this.args});

  final StudyHallArgs args;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: context.watch<StudyHallCubit>().selectedStudyHallTab == 0
          ? const NeverScrollableScrollPhysics()
          : null,
      slivers: [
        SliverToBoxAdapter(
          child: StudyHallAppBar(
            title: args.courseName,
          ),
        ),
        SliverToBoxAdapter(
          child: 4.verticalSpace,
        ),
        const SliverToBoxAdapter(
          child: StudyHallTabBar(),
        ),
        BlocBuilder<StudyHallCubit, StudyHallState>(
          buildWhen: (previous, current) => current is StudyHallTabUpdated,
          builder: (context, state) {
            return StudyHallTabBarView(
              index: context.read<StudyHallCubit>().selectedStudyHallTab,
            );
          },
        ),
      ],
    );
  }
}
