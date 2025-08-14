import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/features/home/presentation/manager/categories/categories_cubit.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/categories_bottom_sheet_content.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_now_button.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class GuestCollapsedSheetContent extends StatelessWidget {
  const GuestCollapsedSheetContent({
    super.key,
    required this.category,
  });

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'للتسجيل في البرنامج قم بملء استمارة التقديم عبر الإنترنت',
          style: TextStyles.styleH1Bold12(
            context,
            color: context.colorScheme.secondary,
          ),
        ),
        8.verticalSpace,
        Row(
          children: [
            const Expanded(
              child: RegisterNowButton()
            ),
            16.horizontalSpace,
            AppButton(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  elevation: 0,
                  backgroundColor: context.colorScheme.primary,
                  builder: (context) {
                    return BlocProvider(
                      create: (BuildContext context) {
                        return getIt.get<CategoriesCubit>()
                          ..getCategoryForGuest(id: category.id.toString());
                      },
                      child:  CategoriesBottomSheetContent(category: category,),
                    );
                  },
                );
              },
              titleWidget: GradientText(
                'عرض المزيد',
                colors: const [
                  Color(0xFF006152),
                  Color(0xFF17A663),
                ],
                style: TextStyles.styleH1Bold16(context),
              ),
              isFilled: false,
              border: const GradientBoxBorder(
                gradient: AppColors.appGradient,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
