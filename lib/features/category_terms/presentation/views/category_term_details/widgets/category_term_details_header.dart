import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/add_to_favorite_button.dart';
import 'package:october_6/features/category_terms/presentation/views/widgets/student_count_and_rating_star.dart';
import 'package:readmore/readmore.dart';

class CategoryTermDetailsHeader extends StatelessWidget {
  const CategoryTermDetailsHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CategoryTermCubit cubit = context.read<CategoryTermCubit>();
    return Column(
      children: [
        Stack(
          children: [
            AppCachedNetworkImage(
              imgUrl: cubit.course!.mainImagePathUrl,
              height: 180.h,
              width: MediaQuery
                  .sizeOf(context)
                  .width,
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
                  const AddToFavoriteButton(),
                ],
              ),
            )
          ],
        ),
        Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4.h,
            children: [
              Text(
                cubit.course!.name,
                style: TextStyles.styleH1Bold14(context),
              ),
              ReadMoreText(
                cubit.course!.shortDescription,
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
              StudentCountAndRating(
                itemSize: 14.w,
                rating: cubit.course!.averageRate.toDouble(),
                studentCount: cubit.course!.traineeCount.toInt(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}