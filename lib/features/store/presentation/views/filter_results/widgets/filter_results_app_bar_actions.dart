import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';

class FilterResultsToggleLayout extends StatelessWidget {
  const FilterResultsToggleLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final FilterLayoutCubit cubit = context.read<FilterLayoutCubit>();
    return BlocBuilder<FilterLayoutCubit, FilterLayoutState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Row(
            spacing: 4.h,
            children: [
              InkWell(
                onTap: () {
                  cubit.toggleLayout(false);
                },
                borderRadius: BorderRadius.circular(6.r),
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: SvgPicture.asset(
                    cubit.isGrid ? AppSvgs.rowVertical : AppSvgs.rowVerticalColored,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  cubit.toggleLayout(true);
                },
                borderRadius: BorderRadius.circular(6.r),
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: SvgPicture.asset(
                    cubit.isGrid ? AppSvgs.elementEqualColored : AppSvgs.elementEqual,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
