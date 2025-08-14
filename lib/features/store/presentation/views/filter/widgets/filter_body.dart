import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/expandable_filter_item.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/filter_price.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/filter_rating.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/sections_filter/filter_main_section.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/show_results_button.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/sub_section_bloc_builder.dart';

class FilterBody extends StatelessWidget {
  const FilterBody({super.key});

  @override
  Widget build(BuildContext context) {
    final FiltersCubit cubit = context.read<FiltersCubit>();
    return SingleChildScrollView(
      child: Column(
        children: [
          2.verticalSpace,
          ExpandableFilterItem(
            title: 'القسم الرئيسى',
            isExpanded: cubit.isMainSectionSelected,
            child: const FilterMainSection(),
          ),
          2.verticalSpace,
          const SubSectionBlocBuilder(),
          2.verticalSpace,
          const ExpandableFilterItem(
            title: 'التقييم',
            child: FilterRating(),
          ),
          2.verticalSpace,
          const ExpandableFilterItem(
            title: 'السعر',
            child: FilterPrice(),
          ),
          const ShowResultsButton()
        ],
      ),
    );
  }
}
