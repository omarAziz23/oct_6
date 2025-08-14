import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/models/arguments_models/filter_args.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/filters_body_bloc_builder.dart';

class FilterView extends StatelessWidget {
  const FilterView({super.key, required this.args});

  final FilterArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<FiltersCubit>()
        ..setSelectedCategory(args.selectedCategory)
        ..setCartCubit(args.cartCubit)
        ..getFilters(),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'فلترة'),
        body: FiltersBodyBlocBuilder(),
      ),
    );
  }
}
