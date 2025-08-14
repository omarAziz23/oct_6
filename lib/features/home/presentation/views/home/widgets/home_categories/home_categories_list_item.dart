import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/home/presentation/manager/categories/categories_cubit.dart';

class HomeCategoriesListItem extends StatelessWidget {
  const HomeCategoriesListItem({
    super.key,
    required this.category,
  });

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        context.watch<CategoriesCubit>().state is CategoriesLoading
            ? ClipRRect(
                borderRadius: BorderRadius.circular(29.r),
                child: Image.asset(
                  'assets/images/temp.png',
                  width: 165.w,
                  height: 252.h,
                  fit: BoxFit.cover,
                ),
              )
            : AppCachedNetworkImage(
                imgUrl: category.imageSm,
                borderRadiusValue: 29.r,
                width: 165.w,
                height: 252.h,
              ),
        8.verticalSpace,
        SizedBox(
          width: 165.w,
          child: Text(
            category.name,
            style: TextStyles.styleH1Bold14(context),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
