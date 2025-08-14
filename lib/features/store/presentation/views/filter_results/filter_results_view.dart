import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/arguments_models/filter_result_args.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filter_result_cubit/filter_result_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter_results/widgets/filter_results_app_bar_actions.dart';
import 'package:october_6/features/store/presentation/views/filter_results/widgets/filtered_courses_bloc_builder.dart';

class FilterResultsView extends StatelessWidget {
  const FilterResultsView({super.key, required this.filterResultArgs});

  final FilterResultArgs filterResultArgs;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<FilterLayoutCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<FilterResultCubit>()
            ..setFilterOptionsAndGetFilterCourses(
              filterResultArgs.filterOptions,
            ),
        ),
        BlocProvider.value(
          value: filterResultArgs.cartCubit,
        ),
      ],
      child: const Scaffold(
        appBar: CustomAppBar(
          title: 'فلترة',
          actions: [
            FilterResultsToggleLayout(),
          ],
        ),
        body: FilteredCoursesBlocBuilder(),
      ),
    );
  }
}
