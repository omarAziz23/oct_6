import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/custom_animated_drop_down.dart';
import 'package:october_6/features/request/data/models/sections_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';

class SectionsDropDownBlocBuilder extends StatelessWidget {
  const SectionsDropDownBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return BlocBuilder<RequestsCubit, RequestsState>(
      buildWhen: (previous, current) => current is SectionsLoading || current is SectionsSuccess || current is SectionsFailure || current is TransferOptionChanged,
      builder: (context, state) {
        if (state is SectionsLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        } else if (state is SectionsSuccess) {
          return CustomAnimatedDropDown<SectionsModel>(
            hintText: 'اختر القسم',
            items: state.sections,
            onChanged: (section) {
              if (section != null) {
                cubit.selectSection(section);
              }
            },
          );
        } else if (state is SectionsFailure) {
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
