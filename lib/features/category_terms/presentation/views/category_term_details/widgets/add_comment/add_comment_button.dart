import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/add_comment/add_comment_sheet_content.dart';

class AddCommentButton extends StatelessWidget {
  const AddCommentButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CategoryTermCubit cubit = context.read<CategoryTermCubit>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () {
          showModalBottomSheet(
            context: context,
            useSafeArea: true,
            isScrollControlled: true,
            elevation: 0,
            backgroundColor: DynamicColors.backgroundCard(context),
            builder: (context) {
              return BlocProvider.value(
                value: cubit,
                child: const SingleChildScrollView(
                  child: AddCommentSheetContent(),
                ),
              );
            },
          );
        },
        child: DottedBorder(
          padding: EdgeInsets.all(10.r),
          color: AppColors.greenBrand,
          dashPattern: const [6, 3],
          borderType: BorderType.RRect,
          radius: Radius.circular(12.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppSvgs.addCircle,
              ),
              8.horizontalSpace,
              AppGradientText(
                text: 'إضافة تعليق',
                style: TextStyles.styleH1Bold16(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
