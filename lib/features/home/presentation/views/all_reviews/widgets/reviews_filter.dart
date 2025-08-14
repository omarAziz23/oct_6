import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/filter_button.dart';
import 'package:october_6/features/home/presentation/manager/home/home_cubit.dart';
import 'package:october_6/features/home/presentation/manager/reviews/reviews_cubit.dart';

class ReviewsFilter extends StatelessWidget {
  const ReviewsFilter({super.key});

  static final List<String> tabs = [
    'الكل',
    '5',
    '4',
    '3',
    '2',
    '1',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current is FilterIndexUpdated,
      builder: (context, state) {
        final filterIndex = context.read<HomeCubit>().filterIndex;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
          child: SizedBox(
            height: 40.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(tabs.length, (index) {
                final isSelected = filterIndex == index;
                return FilterButton(
                  title: tabs[index],
                  isSelected: isSelected,
                  onTap: () {
                    context.read<HomeCubit>().updateFilterIndex(index);
                    int? rating = index == 0 ? null : int.tryParse(tabs[index]);
                    context.read<ReviewsCubit>().filterReviews(rating);
                  },
                );
              }),
            ),
          ),
        );
      },
    );
  }
}
