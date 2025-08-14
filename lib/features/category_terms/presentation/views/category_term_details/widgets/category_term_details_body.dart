import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_details_header.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_details_tab.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_tab_bar_view.dart';

class CategoryTermDetailsBody extends StatelessWidget {
  const CategoryTermDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    final CategoryTermCubit cubit = context.read<CategoryTermCubit>();
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: CategoryTermDetailsHeader(),
        ),
        const SliverToBoxAdapter(
          child: CategoryTermDetailsTabs(),
        ),
        BlocBuilder<CategoryTermCubit, CategoryTermState>(
          buildWhen: (previous, current) => current is DetailsTabChanged,
          builder: (context, state) {
            return CategoryTermTabBarView(
              index: cubit.detailsTabIndex,
            );
          },
        ),
      ],
    );
  }
}
