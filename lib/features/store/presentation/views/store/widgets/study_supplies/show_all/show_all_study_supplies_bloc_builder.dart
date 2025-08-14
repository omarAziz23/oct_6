import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/school_supply_model.dart';
import 'package:october_6/features/store/presentation/manager/school_supplies_cubit/school_supplies_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/study_supplies/show_all/show_all_study_supplies_body.dart';

class ShowAllStudySuppliesBlocBuilder extends StatelessWidget {
  const ShowAllStudySuppliesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SchoolSuppliesCubit, SchoolSuppliesState>(
      builder: (context, state) {
        switch (state) {
          case SchoolSuppliesLoading():
            return buildLoading(context);
          case SchoolSuppliesSuccess():
            return buildSuccess(context);
          case SchoolSuppliesPaginationLoading():
            return buildSuccess(context);
          case SchoolSuppliesFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildSuccess(BuildContext context) {
    final List<SchoolSupplyModel> schoolSupplies = context.read<SchoolSuppliesCubit>().schoolSupplies;
    return schoolSupplies.isNotEmpty
        ? ShowAllStudySuppliesBody(
            schoolSupplies: schoolSupplies,
          )
        : buildFailure(context, 'لا توجد عروض');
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
