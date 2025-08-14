import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/custom_tab_bar.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';

class CategoryTermDetailsTabs extends StatelessWidget {
  const CategoryTermDetailsTabs({
    super.key,
  });

  static final List<String> tabTitles = [
    'الخصائص',
    'الوصف',
    'اراء الطلاب',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: BlocBuilder<CategoryTermCubit, CategoryTermState>(
        buildWhen: (previous, current) => current is DetailsTabChanged,
        builder: (context, state) {
          return CustomTabBar(
            tabTitles: tabTitles,
            selectedIndex: context.read<CategoryTermCubit>().detailsTabIndex,
            onTabChanged: (index) => context
                .read<CategoryTermCubit>()
                .changeDetailsTab(index),
          );
        },
      ),
    );
  }
}
