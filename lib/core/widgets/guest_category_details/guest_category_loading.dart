import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';

class CategoryGuestLoading extends StatelessWidget {
  const CategoryGuestLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            spacing: 16.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                spacing: 6.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppShimmer(
                    width: 75.w,
                    height: 12.h,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  2.verticalSpace,
                  ...List.generate(
                    5,
                    (index) => AppShimmer(
                      width: MediaQuery.sizeOf(context).width,
                      height: 8.h,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ],
              ),
              AppShimmer(
                width: MediaQuery.sizeOf(context).width,
                height: 374.h,
                borderRadius: BorderRadius.circular(16.r),
              ),
              Column(
                spacing: 6.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppShimmer(
                    width: 75.w,
                    height: 12.h,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  2.verticalSpace,
                  ...List.generate(
                    5,
                    (index) => AppShimmer(
                      width: MediaQuery.sizeOf(context).width,
                      height: 8.h,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ],
              ),
              Column(
                spacing: 6.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppShimmer(
                    width: 75.w,
                    height: 12.h,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  2.verticalSpace,
                  ...List.generate(
                    5,
                    (index) => Row(
                      spacing: 4.w,
                      children: [
                        AppShimmer(
                          width: 8.w,
                          height: 8.h,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        Expanded(
                          child: AppShimmer(
                            width: MediaQuery.sizeOf(context).width,
                            height: 8.h,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
