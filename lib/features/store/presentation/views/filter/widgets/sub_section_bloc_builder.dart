import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/expandable_filter_item.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/sections_filter/filter_sub_section.dart';

class SubSectionBlocBuilder extends StatelessWidget {
  const SubSectionBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final FiltersCubit cubit = context.read<FiltersCubit>();

    return BlocBuilder<FiltersCubit, FiltersState>(
      buildWhen: (previous, current) => current is MainSectionUpdated,
      builder: (context, state) {
        return ExpandableFilterItem(
          title: 'القسم الفرعى',
          subtitle: cubit.selectedMainSection != null ? null : 'يرجى اختيار قسم رئيسى',
          isExpandable: cubit.selectedMainSection != null,
          child: const FilterSubSection(),
        );
      },
    );
  }
}
