import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/store_product_details_body.dart';

class StoreProductDetailsBlocBuilder extends StatelessWidget {
  const StoreProductDetailsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StoreProductCubit, StoreProductState>(
      buildWhen: (previous, current) => current is CourseDetailsLoading || current is CourseDetailsSuccess || current is CourseDetailsFailure,
      builder: (context, state) {
        switch (state) {
          case CourseDetailsLoading():
            return buildLoading(context);
          case CourseDetailsSuccess():
            return const StoreProductDetailsBody();
          case CourseDetailsFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildLoading(BuildContext context) {
    return const Expanded(
      child: Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return Expanded(
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
