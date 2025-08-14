import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/result/widgets/result_body.dart';

class ResultBlocBuilder extends StatelessWidget {
  const ResultBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        switch (state) {
          case ResultLoading():
            return _buildLoading();
          case ResultSuccess():
            return _buildSuccess(context, state.results.terms);
          case ResultFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<Term> results) {
    return results.isNotEmpty
        ? ResultBody(
            results: results,
          )
        : Center(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppSvgs.noResult,
                  width: 216.w,
                  height: 100.h,
                ),
                16.verticalSpace,
                Text(
                  'لا توجد نتائج',
                  style: TextStyles.styleH1Bold16(context),
                ),
              ],
            ),
        );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }
}
