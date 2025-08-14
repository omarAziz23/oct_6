import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/filter_args.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/newly_added/newly_added_bloc_builder.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/newly_added/newly_added_filters_bloc_builder.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_more.dart';

class NewlyAdded extends StatelessWidget {
  const NewlyAdded({super.key});

  @override
  Widget build(BuildContext context) {
    final FiltersCubit cubit = context.read<FiltersCubit>();
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: ShowMore(
            title: 'اضيفت حديثا',
            showMoreText: 'فلترة النتائج',
            onTap: () => context.pushNamed(
              Routes.filter,
              arguments: FilterArgs(
                cartCubit: context.read<CartCubit>(),
                selectedCategory: StoreCategoryModel(
                  id: cubit.selectedFilter.id,
                  name: cubit.selectedFilter.name,
                ),
              ),
            ),
          ),
        ),
        const NewlyAddedFiltersBlocBuilder(),
        16.verticalSpace,
        const NewlyAddedBlocBuilder(),
      ],
    );
  }
}
