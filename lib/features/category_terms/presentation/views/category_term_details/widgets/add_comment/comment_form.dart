import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/star_rating.dart';
import 'package:october_6/features/category_terms/data/models/course_review/course_review_request.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';

class CommentForm extends StatelessWidget {
  const CommentForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoryTermCubit>();
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'تعليقك',
            style: TextStyles.styleSubtitleMedium14(context),
          ),
        ),
        SizedBox(height: 6.h),
        Form(
          key: cubit.formKey,
          child: TextFormField(
            controller: cubit.reviewController,
            style: TextStyles.styleParagraphRegular14(context),
            cursorColor: AppColors.greenBrand,
            maxLines: 5,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'الرجاء كتابة التعليق';
              }
              return null;
            },
            onChanged: (value) => cubit.formKey.currentState?.validate(),
            decoration: _inputDecoration(context),
          ),
        ),
        SizedBox(height: 16.h),
        StarRating(
          rating: cubit.userRating,
          ignoreGestures: false,
          itemSize: 45.r,
          textDirection: TextDirection.ltr,
          onRatingUpdate: (double rating) {
            cubit.userRating = rating;
          },
        ),
        SizedBox(height: 16.h),
        AppButton(
          onTap: () {
            if (cubit.formKey.currentState!.validate()) {
              if (cubit.userRating == 0) {
                ToastHelper.showErrorToast('من فضلك اختر تقييم');
                return;
              }
              FocusManager.instance.primaryFocus?.unfocus();
              cubit.registerReview(
                reviewRequest: CourseReviewRequest(
                  courseId: cubit.course?.id ?? 0,
                  point: cubit.userRating.toInt(),
                  review: cubit.reviewController.text.trim(),
                ),
              );
            }
          },
          title: 'اضافة التعليق',
          isLoading: context.watch<CategoryTermCubit>().state is RegisterReviewLoading,
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(BuildContext context) {
    return InputDecoration(
      hintText: 'اكتب تعليقك هنا',
      hintStyle: TextStyles.styleParagraphRegular14(
        context,
        color: AppColors.disabled,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: BorderSide(
          color: DynamicColors.borderDarkGrey(context),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: BorderSide(
          color: DynamicColors.borderDarkGrey(context),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: const BorderSide(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }
}
