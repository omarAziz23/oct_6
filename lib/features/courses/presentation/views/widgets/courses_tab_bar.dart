import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/widgets/custom_tab_bar.dart';
import 'package:october_6/features/courses/presentation/manager/courses_tab_cubit/courses_tab_cubit.dart';

class CoursesTabBar extends StatelessWidget {
  const CoursesTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> tabTitles = [
      'البرامج التدريبيه',
      'المتجر الإلكتروني',
    ];
    return BlocBuilder<CoursesTabCubit, int>(
      builder: (context, state) {
        return CustomTabBar(
          tabTitles: tabTitles,
          selectedIndex: state,
          onTabChanged: (index) => context.read<CoursesTabCubit>().updateTab(index),
        );
      },
    );
  }
}
