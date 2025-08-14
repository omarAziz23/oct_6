import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/store/data/models/school_supply_model.dart';
import 'package:october_6/features/store/presentation/manager/school_supplies_cubit/school_supplies_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/study_supplies/study_supplies_list_view.dart';

class StudySuppliesBlocBuilder extends StatelessWidget {
  const StudySuppliesBlocBuilder({super.key});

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
    final List<SchoolSupplyModel> supplies = context.read<SchoolSuppliesCubit>().schoolSupplies;
    return supplies.isNotEmpty
        ? StudySuppliesListView(
            supplies: supplies,
          )
        : buildFailure(context, 'لا توجد مستلزمات دراسية');
  }

  Widget buildLoading(BuildContext context) {
    return SizedBox(
      height: 412.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return AppShimmer(
            borderRadius: BorderRadius.circular(16.r),
            width: 290.w,
          );
        },
        separatorBuilder: (_, __) => 8.horizontalSpace,
        itemCount: 5,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 350.h,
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
