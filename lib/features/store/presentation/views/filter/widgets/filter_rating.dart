import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/filter_button.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';

class FilterRating extends StatelessWidget {
  const FilterRating({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> tabs = [
      'الكل',
      '5',
      '4',
      '3',
      '2',
      '1',
    ];
    final FiltersCubit cubit = context.read<FiltersCubit>();
    return SizedBox(
      height: 40.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          tabs.length,
          (index) {
            return BlocBuilder<FiltersCubit, FiltersState>(
              buildWhen: (previous, current) => current is RatingTabUpdated,
              builder: (context, state) {
                return FilterButton(
                  title: tabs[index],
                  isSelected: index == cubit.selectedRatingTabIndex,
                  onTap: () {
                    if (tabs[index] == 'الكل') {
                      cubit.selectRating(rating: null, index: index);
                    } else {
                      cubit.selectRating(rating: int.parse(tabs[index]), index: index);
                    }
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
