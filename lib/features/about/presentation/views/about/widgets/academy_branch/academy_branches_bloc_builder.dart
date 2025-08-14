import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/about/data/models/academy_branch.dart';
import 'package:october_6/features/about/presentation/manager/academy_branch/academy_branch_cubit.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/academy_branch/academy_branches_card.dart';

class AcademyBranchesBlocBuilder extends StatelessWidget {
  const AcademyBranchesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AcademyBranchCubit, AcademyBranchState>(
      builder: (context, state) {
        switch (state) {
          case AcademyBranchLoading():
            return _buildLoading(context);
          case AcademyBranchSuccess():
            return _buildSuccess(context, state.academyBranches);
          case AcademyBranchFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
      },
    );
  }

  Widget _buildLoading(BuildContext context) {
    return SizedBox(
      height: 334.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        separatorBuilder: (context, index) => 16.horizontalSpace,
        itemBuilder: (context, index) {
          return AppShimmer(
            width: 237.w,
            borderRadius: BorderRadius.circular(16.r),
          );
        },
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<AcademyBranchModel> branches) {
    return SizedBox(
      height: 334.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: branches.length,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        separatorBuilder: (context, index) => 16.horizontalSpace,
        itemBuilder: (context, index) {
          return AcademyBranchesCard(academyBranch: branches[index]);
        },
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 334.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
        ),
      ),
    );
  }
}
