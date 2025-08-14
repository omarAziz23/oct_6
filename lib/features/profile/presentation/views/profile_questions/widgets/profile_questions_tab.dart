import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class ProfileQuestionTabs extends StatelessWidget {
  const ProfileQuestionTabs({
    super.key,
  });

  static const List<String> _tabTitles = [
    'الكل',
    'الدراسة',
    'الخريجين',
    'التوظيف',
    'الاسعار',
    'الخريجين',
    'الخريجين',
    'الخريجين',
    'الخريجين',
    'الخريجين',
    'الخريجين',
    'الخريجين',
    'الخريجين',
    'الخريجين',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final ProfileCubit cubit = context.read<ProfileCubit>();
        return Padding(
          padding: EdgeInsets.only(bottom: 16.w),
          child: SizedBox(
            height: 42.h,
            child: Center(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      cubit.changeQuestionTab(index);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: cubit.selectedQuestionTab == index
                                ? AppColors.greenBrand
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _tabTitles[index],
                          style: cubit.selectedQuestionTab == index
                              ? TextStyles.styleSubtitleMedium14(
                                  context,
                                  color: AppColors.greenBrand,
                                )
                              : TextStyles.styleParagraphRegular14(context),
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => 8.horizontalSpace,
                itemCount: _tabTitles.length,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
            ),
          ),
        );
      },
    );
  }
}
