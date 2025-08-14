import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/star_rating.dart';

class StudentCountAndRating extends StatelessWidget {
  const StudentCountAndRating({
    super.key,
    this.itemSize, required this.studentCount, required this.rating,
  });
  final int studentCount;
  final double rating;
  final double? itemSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              SvgPicture.asset(
                AppSvgs.people,
              ),
              4.horizontalSpace,
              Expanded(
                child: Text(
                  '$studentCount طالب',
                  style: TextStyles.styleSubtitleMedium10(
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
        StarRating(
          rating: rating,
          textDirection: TextDirection.ltr,
          itemSize: itemSize ?? 12.w,
        ),
      ],
    );
  }
}