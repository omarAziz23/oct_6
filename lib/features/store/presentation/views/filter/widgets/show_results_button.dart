import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/filter_result_args.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';

class ShowResultsButton extends StatelessWidget {
  const ShowResultsButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final FiltersCubit cubit = context.read<FiltersCubit>();
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: AppButton(
        onTap: () {
          context.pushNamed(
            Routes.filterResults,
            arguments: FilterResultArgs(
              filterOptions: cubit.getFilterOptions(),
              cartCubit: cubit.cartCubit,
            ),
          );
        },
        title: 'عرض النتائج',
      ),
    );
  }
}
