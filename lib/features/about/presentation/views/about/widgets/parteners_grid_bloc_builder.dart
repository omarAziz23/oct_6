import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/about/data/models/partner_model.dart';
import 'package:october_6/features/about/presentation/manager/parteners/partners_cubit.dart';

class PartenersGrid extends StatelessWidget {
  const PartenersGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PartnersCubit, PartnersState>(
      builder: (context, state) {
        switch (state) {
          case PartnersLoading():
            return _buildLoading(context);
          case PartnersSuccess():
            return _buildSuccess(context, state.partners);
          case PartnersFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading(BuildContext context) {
    return SizedBox(
      height: 216.h,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 10,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8.h,
          mainAxisSpacing: 16.w,
        ),
        itemBuilder: (context, index) {
          return AppShimmer(
            borderRadius: BorderRadius.circular(30.r),
          );
        },
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<Partner> partners) {
    return SizedBox(
      height: 216.h,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: partners.length,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8.h,
          mainAxisSpacing: 16.w,
        ),
        itemBuilder: (context, index) {
          final partner = partners[index];
          return AppCachedNetworkImage(
            imgUrl: partner.image,
            borderRadiusValue: 30.r,
          );
        },
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
      ),
    );
  }
}
