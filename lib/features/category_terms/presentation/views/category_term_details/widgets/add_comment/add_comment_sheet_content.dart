import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/add_comment/add_comment_header.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/add_comment/add_comment_success.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/add_comment/comment_form.dart';

class AddCommentSheetContent extends StatelessWidget {
  const AddCommentSheetContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(16.r),
          right: Radius.circular(16.r),
        ),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BottomSheetHandle(margin: EdgeInsets.zero),
            8.verticalSpace,
            const AddCommentHeader(),
            16.verticalSpace,
            BlocConsumer<CategoryTermCubit, CategoryTermState>(
              listener: (context, state) {
                if (state is RegisterReviewFailure) {
                  final String error = state.errorMessage;

                  if (error == 'CourseReviewed') {
                    ToastHelper.showErrorToast('لقد قمت بتقييم هذه الدورة من قبل');
                  } else if (error == 'NotCourseEnroll') {
                    ToastHelper.showErrorToast('لم يتم التسجيل في هذه الدورة');
                  } else {
                    ToastHelper.showErrorToast(error);
                  }
                }
              },
              builder: (context, state) {
                return state is RegisterReviewSuccess
                    ? const AddCommentSuccess()
                    : const CommentForm();
              },
            ),
          ],
        ),
      ),
    );
  }
}
