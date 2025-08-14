import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/sections_filter/active_filter_section_item.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/sections_filter/inactive_filter_section_item.dart';

class FilterSubSection extends StatelessWidget {
  const FilterSubSection({super.key});

  @override
  Widget build(BuildContext context) {
    final FiltersCubit cubit = context.read<FiltersCubit>();

    return BlocBuilder<FiltersCubit, FiltersState>(
      buildWhen: (previous, current) => current is SubSectionUpdated,
      builder: (context, state) {
        return SizedBox(
          width: double.infinity,
          child: Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.start,
            children: cubit.filtersData.offers.map((section) {
              final bool isSelected = cubit.selectedSubSection == section;
              return InkWell(
                onTap: () => cubit.selectSubSection(section),
                borderRadius: BorderRadius.circular(8.r),
                child: isSelected ? ActiveFilterSectionItem(title: section.name) : InactiveFilterSectionItem(title: section.name),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
