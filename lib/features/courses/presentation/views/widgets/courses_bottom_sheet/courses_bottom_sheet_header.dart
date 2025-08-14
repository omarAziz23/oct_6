import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_now_button.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class CoursesBottomSheetHeader extends StatelessWidget {
  const CoursesBottomSheetHeader({super.key, required this.category});

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 16.w),
            width: 169.w,
            height: 6.h,
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.circular(40.r),
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: Icon(
                  Icons.arrow_back,
                  color: context.colorScheme.onPrimary,
                  size: 20.sp,
                ),
              ),
              8.horizontalSpace,
              isUser
                  ? Text(
                      category.name,
                      style: TextStyles.styleH1Bold14(context),
                    )
                  : Text(
                      'سجل فى مراكز 6 أكتوبر',
                      style: TextStyles.styleH1Bold14(context),
                    ),
            ],
          ),
          8.verticalSpace,
          isUser
              ? AppButton(
                  onTap: () {
                    context.pushNamed(
                      Routes.semesters,
                      arguments: category,
                    );
                  },
                  title: 'ترمات القسم',
                )
              : Column(
                  spacing: 8.h,
                  children: [
                    AppButton(
                      onTap: () {
                        context.pushNamed(
                          Routes.semesters,
                          arguments: category,
                        );
                      },
                      titleWidget: GradientText(
                        'ترمات القسم',
                        colors: const [
                          Color(0xFF17A663),
                          Color(0xFF006152),
                        ],
                        gradientDirection: GradientDirection.rtl,
                        style: TextStyles.styleH1Bold16(context),
                      ),
                      isFilled: false,
                      border: const GradientBoxBorder(
                        gradient: AppColors.appGradient,
                      ),
                    ),
                    const RegisterNowButton(),
                    Text(
                      'للتسجيل في البرنامج قم بملء استمارة التقديم عبر الإنترنت',
                      style: TextStyles.styleH1Bold12(
                        context,
                        color: context.colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
