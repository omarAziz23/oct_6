import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/font_weight_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/data/models/course_details_model.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';
import 'package:readmore/readmore.dart';

class StoreProductDetailsHeader extends StatelessWidget {
  const StoreProductDetailsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final CourseDetailsModel courseDetails = context.read<StoreProductCubit>().courseDetails;
    return Container(
      color: DynamicColors.backgroundCard(context),
      child: Column(
        children: [
          Stack(
            children: [
              AppCachedNetworkImage(
                imgUrl: courseDetails.mainImagePathUrl ?? '',
                height: 180.h,
                width: MediaQuery.sizeOf(context).width,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: EdgeInsets.all(16.r),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: DynamicColors.backgroundCard(context),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.all(
                          12.r,
                        ),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          size: 24.w,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: DynamicColors.backgroundCard(context),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: SvgPicture.asset(
                        AppSvgs.favoriteAdd,
                        width: 24.w,
                        height: 24.h,
                        colorFilter: ColorFilter.mode(
                          DynamicColors.icon(context),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        courseDetails.name,
                        style: TextStyles.styleH1Bold14(context),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        border: const GradientBoxBorder(
                          gradient: AppColors.appGradient,
                        ),
                      ),
                      child: AppGradientText(
                        text: courseDetails.categoryName,
                        style: TextStyles.styleH1Bold12(context),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    if (courseDetails.discount != null && courseDetails.discount != 0)
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: AppGradientText(
                          text: '${courseDetails.discount}% Off',
                          style: TextStyles.styleH1Bold14(context),
                        ),
                      ),
                    const Spacer(),
                    Text(
                      '200 ج.م',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: DynamicColors.borderDarkGrey(context),
                        fontWeight: FontWeightHelper.bold,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: DynamicColors.borderDarkGrey(context),
                        decorationThickness: 40.h,
                      ),
                    ),
                    8.horizontalSpace,
                    AppGradientText(
                      text: '100 ج.م',
                      style: TextStyles.styleH1Bold14(context),
                    ),
                  ],
                ),
                if (courseDetails.longDescription != null)
                  ReadMoreText(
                    courseDetails.longDescription ?? '',
                    style: TextStyles.styleSubtitleMedium10(
                      context,
                      color: DynamicColors.textParagraph(context),
                    ),
                    trimLength: 100,
                    trimCollapsedText: 'عرض المزيد',
                    trimExpandedText: 'اغلق',
                    moreStyle: TextStyles.styleH1Bold12(
                      context,
                      color: DynamicColors.textParagraph(context),
                    ),
                    lessStyle: TextStyles.styleH1Bold12(
                      context,
                      color: DynamicColors.textParagraph(context),
                    ),
                  ),
                Row(
                  children: [
                    Text(
                      'المحاضر :',
                      style: TextStyles.styleH1Bold16(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
                    ),
                    const Spacer(),
                    Image.asset(
                      AppImages.avatar,
                      width: 32.w,
                      height: 32.h,
                    ),
                    8.horizontalSpace,
                    Text(
                      courseDetails.trainerName,
                      style: TextStyles.styleH1Bold16(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppSvgs.people,
                            width: 18.w,
                            height: 14.h,
                          ),
                          4.horizontalSpace,
                          Expanded(
                            child: Text(
                              '(7,547 تقيم)',
                              style: TextStyles.styleSubtitleMedium14(
                                context,
                                color: AppColors.disabled,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    8.horizontalSpace,
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: AppColors.star,
                          size: 20.w,
                        ),
                        Text(
                          '4.2',
                          style: TextStyles.styleH1Bold14(context),
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
          Container(
            height: 8.h,
            color: DynamicColors.background(context),
          ),
        ],
      ),
    );
  }
}
