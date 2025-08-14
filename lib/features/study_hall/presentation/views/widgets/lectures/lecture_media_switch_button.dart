import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class LectureMediaSwitchButton extends StatelessWidget {
  const LectureMediaSwitchButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          cubit.switchLectureMedia();
        },
        borderRadius: BorderRadius.circular(8.r),
        child: Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            border: Border.all(
              color: DynamicColors.border(context),
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              BlocBuilder<StudyHallCubit, StudyHallState>(
                buildWhen: (previous, current) => current is LectureMediaSwitched,
                builder: (context, state) {
                  return Text(
                    cubit.isPdf ? 'التبديل الى الفيديو' : 'التبديل الى الملف',
                    style: TextStyles.styleH1Bold14(context),
                  );
                },
              ),
              8.horizontalSpace,
              SvgPicture.asset(
                AppSvgs.refresh,
                colorFilter: ColorFilter.mode(
                  DynamicColors.icon(context),
                  BlendMode.srcIn,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
