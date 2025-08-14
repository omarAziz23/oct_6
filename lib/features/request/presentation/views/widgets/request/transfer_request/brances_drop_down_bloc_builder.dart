import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/custom_animated_drop_down.dart';
import 'package:october_6/features/request/data/models/branch_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';

class BranchesDropDownBlocBuilder extends StatelessWidget {
  const BranchesDropDownBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return BlocBuilder<RequestsCubit, RequestsState>(
      buildWhen: (previous, current) => current is BranchesSuccess || current is BranchesFailure || current is BranchesLoading || current is TransferOptionChanged,
      builder: (context, state) {
        if (state is BranchesLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        } else if (state is BranchesSuccess) {
          return CustomAnimatedDropDown<BranchModel>(
            hintText: 'اختر الفرع',
            items: state.branches,
            onChanged: (branch) {
              if (branch != null) {
                cubit.selectBranch(branch);
              }
            },
          );
        } else if (state is BranchesFailure) {
          return Center(
            child: Text(
              state.errorMessage,
              style: TextStyles.styleH1Bold16(context),
              textAlign: TextAlign.center,
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
