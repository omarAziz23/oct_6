import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';
import 'package:october_6/features/home/presentation/manager/academy_videos/academy_videos_cubit.dart';
import 'package:october_6/features/home/presentation/views/all_videos/widget/all_videos_list.dart';

class AllVideosBlocBuilder extends StatelessWidget {
  const AllVideosBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AcademyVideosCubit, AcademyVideosState>(
      builder: (context, state) {
        switch (state) {
          case AcademyVideosLoading():
            return _buildLoading();
          case AcademyVideosSuccess():
            return _buildSuccess(context, state.academyVideos);
          case AcademyVideosFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return _buildPlaceholder(context);
        }
      },
    );
  }

  Widget _buildLoading() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverList.separated(
        itemCount: 10,
        separatorBuilder: (context, index) => 10.verticalSpace,
        itemBuilder: (context, index) => SizedBox(
          height: 104.h,
          child: Row(
            children: [
              AppShimmer(
                height: 95.h,
                width: 169.w,
                isOnSurface: true,
                borderRadius: BorderRadius.circular(10.r),
              ),
              10.horizontalSpace,
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    2.verticalSpace,
                    AppShimmer(
                      height: 6.h,
                      isOnSurface: true,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    AppShimmer(
                      height: 6.h,
                      isOnSurface: true,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    Row(
                      spacing: 10.h,
                      children: [
                        AppShimmer(
                          height: 12.h,
                          width: 12.w,
                          isOnSurface: true,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        AppShimmer(
                          height: 6.h,
                          isOnSurface: true,
                          width: 140.w,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ],
                    ),
                    Row(
                      spacing: 6.h,
                      children: [
                        Expanded(
                          child: AppShimmer(
                            height: 6.h,
                            isOnSurface: true,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        AppShimmer(
                          height: 4.h,
                          width: 4.w,
                          isOnSurface: true,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        Expanded(
                          child: AppShimmer(
                            height: 6.h,
                            isOnSurface: true,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                      ],
                    ),
                    2.verticalSpace,
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<AcademyVideoModel> videos) {
    return videos.isEmpty
        ? SliverToBoxAdapter(
            child: SizedBox(
              height: 180.h,
              child: Center(
                child: Text(
                  'لا يوجد الفيديوهات',
                  style: TextStyles.styleH1Bold16(context),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          )
        : AllVideosList(videos: videos);
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          'حدث خطأ غير معروف',
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
