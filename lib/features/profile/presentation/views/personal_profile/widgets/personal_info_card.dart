import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/profile/data/models/profile_model.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class PersonalInfoCard extends StatelessWidget {
  const PersonalInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final UserModel user = (cubit.state as ProfileSuccess).userProfile;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.colorScheme.onSecondary),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              spacing: 8.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الفرع التابع له الطالب : ${user.branch.name}',
                  style: TextStyles.styleH1Bold16(context),
                ),
                Text(
                  user.address ?? 'لا يوجد عنوان',
                  style: TextStyles.styleSubtitleMedium14(
                    context,
                    color: AppColors.disabled,
                  ),
                ),
                Text(
                  'حاصل على رخصة رقم 1 من وزارة العمل 2024',
                  style: TextStyles.styleSubtitleMedium14(
                    context,
                    color: context.colorScheme.secondary,
                  ),
                ),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppSvgs.mail,
                      colorFilter: ColorFilter.mode(
                        context.colorScheme.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    10.horizontalSpace,
                    Text(
                      '6oa.Haram@6ohd.CoM',
                      style: TextStyles.styleParagraphRegular14(
                        context,
                        color: context.colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    //onTap: () => launchAppUrl(),
                    borderRadius: BorderRadius.circular(8.r),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppSvgs.location,
                            colorFilter: ColorFilter.mode(
                              context.colorScheme.onPrimary,
                              BlendMode.srcIn,
                            ),
                          ),
                          10.horizontalSpace,
                          Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: context.colorScheme.onPrimary,
                                  width: 1.w,
                                ),
                              ),
                            ),
                            child: Text(
                              'احصل على الاتجاهات',
                              style: TextStyles.styleSubtitleMedium14(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          AppAcademyContacts(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(16.r),
            ),
          ),
        ],
      ),
    );
  }
}
