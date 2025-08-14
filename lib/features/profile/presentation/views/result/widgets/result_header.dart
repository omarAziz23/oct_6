import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class ResultHeader extends StatelessWidget {
  const ResultHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      margin: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: AppColors.appGradient,
      ),
      child: Row(
        spacing: 8.w,
        children: [
          SvgPicture.asset(
            AppSvgs.chartSquare,
            colorFilter: const ColorFilter.mode(
              Colors.white,
              BlendMode.srcIn,
            ),
          ),
          Text(
            'التقدير التراكمى',
            style: TextStyles.styleH1Bold16(
              context,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is ResultSuccess) {
                return Expanded(
                  child: Text(
                    state.results.allMarksDegree,
                    style: TextStyles.styleH1Bold16(
                      context,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}
