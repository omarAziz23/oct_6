import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/filter_button.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';

class CategoryTermReviewsFilter extends StatelessWidget {
  const CategoryTermReviewsFilter({super.key});

  static final List<String> tabs = ['الكل', '5', '4', '3', '2', '1'];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryTermCubit, CategoryTermState>(
      buildWhen: (previous, current) => current is FilterIndexUpdated,
      builder: (context, state) {
        final filterIndex = context.read<CategoryTermCubit>().filterIndex;
        final cubit = context.read<CategoryTermCubit>();
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
          child: SizedBox(
            height: 40.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                tabs.length,
                (index) {
                  final isSelected = filterIndex == index;
                  return FilterButton(
                    title: tabs[index],
                    isSelected: isSelected,
                    onTap: () {
                      cubit.updateFilterIndex(index);
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
