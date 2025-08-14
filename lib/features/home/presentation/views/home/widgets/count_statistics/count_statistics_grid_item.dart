import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';

class CountStatisticsGridItem extends StatelessWidget {
  const CountStatisticsGridItem({
    super.key,
    required this.count,
    required this.title,
    this.isLoading = false,
  });

  final String count;
  final String title;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 15,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        vertical: 12.h,
        horizontal: 16.r,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 16.h,
                  horizontal: 16.r,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13.r),
                  gradient: const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      Color(0xFF17A663),
                      Color(0xFF006152),
                    ],
                  ),
                ),
                child: SvgPicture.asset(AppSvgs.files),
              ),
              8.horizontalSpace,
              isLoading
                  ? AppShimmer(
                      height: 20.h,
                      width: 60.w,
                      borderRadius: BorderRadius.circular(8.r),
                    )
                  : Expanded(
                      child: Text(
                        count,
                        style: TextStyles.styleH1Bold25(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
            ],
          ),
          Text(
            title,
            style: TextStyles.styleH1Bold14(context),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
