import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter/widgets/filter_body.dart';

class FiltersBodyBlocBuilder extends StatelessWidget {
  const FiltersBodyBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FiltersCubit, FiltersState>(
      buildWhen: (previous, current) => current is FiltersLoading || current is FiltersSuccess || current is FiltersFailure,
      builder: (context, state) {
        switch (state) {
          case FiltersLoading():
            return buildLoading(context);
          case FiltersSuccess():
            return const FilterBody();
          case FiltersFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildLoading(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greenBrand,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }
}
