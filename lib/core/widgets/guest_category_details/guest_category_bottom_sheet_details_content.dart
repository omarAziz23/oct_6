import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/core/widgets/bullet_text_list.dart';
import 'package:october_6/core/widgets/guest_category_details/categories_descriptions.dart';
import 'package:october_6/core/widgets/guest_category_details/guest_category_gradient_image.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/bordered_image.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/training_image_section.dart';

class GuestCategoryBottomSheetDetailsContent extends StatelessWidget {
  const GuestCategoryBottomSheetDetailsContent({
    super.key,
    required this.category,
  });

  final GuestCategory category;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                spacing: 8.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoriesDescriptions(
                    title: 'الرؤية',
                    description: category.vision,
                  ),
                  if (category.imageLgPathUrl != null)
                    BorderedImage(
                      image: category.imageLgPathUrl!,
                    ),
                  CategoriesDescriptions(
                    title: 'الرسالة',
                    description: category.mission,
                  ),
                  Text(
                    'الاهداف',
                    style: TextStyles.styleH1Bold16(context),
                  ),
                  BulletTextList(
                    texts: category.goals.map((goal) => goal.name).toList(),
                  ),
                  GuestCategoryGradientImage(
                    title: 'توصيف عمل الخريج',
                    image: AppImages.graduate,
                    description: category.traineeJobDesc,
                    icon: AppImages.firstMedal,
                    iconWidth: 70.w,
                    iconHeight: 70.h,
                    iconLeftPosition: -20.w,
                    textMaxLines: 6,
                  ),
                  GuestCategoryGradientImage(
                    title: 'الشهادة',
                    description: category.certificateDesc,
                    image: AppImages.certificate,
                    icon: AppImages.graduationHat,
                    iconWidth: 64.w,
                    iconHeight: 64.h,
                    iconTopPosition: -16.h,
                    iconRightPosition: -12.w,
                    imageHeight: 135.h,
                    textMaxLines: 3,
                  ),
                  GuestCategoryGradientImage(
                    title: 'أعضاء هيئة التدريس',
                    description: category.teachingStaffDesc,
                    image: AppImages.teacher,
                    icon: AppImages.books,
                    iconWidth: 53.w,
                    iconHeight: 53.h,
                    imageHeight: 135.h,
                    iconLeftPosition: -12.w,
                    textMaxLines: 3,
                  ),
                ],
              ),
            ),
            8.verticalSpace,
            TrainingImagesSection(
              images: category.images.map((image) => image.imagePath).toList(),
            ),
            16.verticalSpace,
            const AppAcademyContacts(),
          ],
        ),
      ),
    );
  }
}
