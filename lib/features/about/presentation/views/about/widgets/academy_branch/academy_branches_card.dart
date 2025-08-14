import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/about/data/models/academy_branch.dart';

class AcademyBranchesCard extends StatelessWidget {
  const AcademyBranchesCard({super.key, required this.academyBranch});
  final AcademyBranchModel academyBranch;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 237.w,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.colorScheme.onSecondary),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBranchDetails(context),
          _buildLicenseInfo(context),
          _buildContactInfo(context),
          _buildLocationButton(context,academyBranch),
          _buildFacebookButton(context,academyBranch),
        ],
      ),
    );
  }

  /// Displays branch details
  Widget _buildBranchDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          academyBranch.name,
          style: TextStyles.styleH1Bold16(context),
        ),
        8.verticalSpace,
        Text(
          academyBranch.address,
          style: TextStyles.styleSubtitleMedium14(
            context,
            color: AppColors.disabled,
          ),
        ),
      ],
    );
  }

  /// Displays license information
  Widget _buildLicenseInfo(BuildContext context) {
    return Text(
      academyBranch.description,
      style: TextStyles.styleSubtitleMedium14(
        context,
        color: context.colorScheme.secondary,
      ),
    );
  }

  /// Displays contact information row with email
  Widget _buildContactInfo(BuildContext context) {
    return Row(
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
    );
  }

  /// Displays location button with an underline effect
  Widget _buildLocationButton(BuildContext context,AcademyBranchModel academyBranch) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => launchAppUrl(academyBranch.maps),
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
    );
  }

  /// Facebook button with an icon and label
  Widget _buildFacebookButton(BuildContext context,AcademyBranchModel academyBranch) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => launchAppUrl(academyBranch.facebook),
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: const GradientBoxBorder(
              gradient: AppColors.appGradient,
            ),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppSvgs.facebookColored),
                10.horizontalSpace,
                AppGradientText(
                  text: 'فيسبوك',
                  style: TextStyles.styleH1Bold16(
                    context,
                    color: AppColors.greenBrand,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
