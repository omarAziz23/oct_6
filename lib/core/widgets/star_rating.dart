import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';

class StarRating extends StatelessWidget {
  final double rating;

  final double? itemSize;
  final bool ignoreGestures;
  final TextDirection? textDirection;
  final double? minRating;
  final Function(double)? onRatingUpdate;

  const StarRating({
    super.key,
    required this.rating,
    this.ignoreGestures = true,
    this.textDirection,
    this.itemSize,
    this.onRatingUpdate,
    this.minRating,
  });

  @override
  Widget build(BuildContext context) {
    return RatingBar(
      ratingWidget: RatingWidget(
        full: SvgPicture.asset(
          AppSvgs.starFull,
          colorFilter: const ColorFilter.mode(
            Color(0xFFEDBA4A),
            BlendMode.srcIn,
          ),
        ),
        half: SvgPicture.asset(
          AppSvgs.starFull,
          colorFilter: const ColorFilter.mode(
            Color(0xFFEDBA4A),
            BlendMode.srcIn,
          ),
        ),
        empty: SvgPicture.asset(
          AppSvgs.star,
          colorFilter: ColorFilter.mode(
            DynamicColors.iconsParagraph(context),
            BlendMode.srcIn,
          ),
        ),
      ),
      initialRating: rating,
      minRating: minRating ?? 0,
      maxRating: 5,
      direction: Axis.horizontal,
      itemCount: 5,
      itemSize: itemSize ?? 14.w,
      updateOnDrag: false,
      tapOnlyMode: false,
      ignoreGestures: ignoreGestures,
      onRatingUpdate: (double value) => onRatingUpdate!(value),
      textDirection: textDirection,
      glow: false,
      itemPadding: EdgeInsets.symmetric(horizontal: 1.5.w),
    );
  }
}
