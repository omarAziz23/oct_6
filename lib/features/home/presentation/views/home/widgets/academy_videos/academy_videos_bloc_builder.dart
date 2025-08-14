import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';
import 'package:october_6/features/home/presentation/manager/academy_videos/academy_videos_cubit.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/academy_videos/videos_list.dart';

class AcademyVideosBlocBuilder extends StatelessWidget {
  const AcademyVideosBlocBuilder({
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
    return SizedBox(
      height: 186.h,
      child: ListView.separated(
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => 16.horizontalSpace,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 188.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10.h,
              children: [
                AppShimmer(
                  height: 95.h,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                AppShimmer(
                  height: 6.h,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                AppShimmer(
                  height: 6.h,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                Row(
                  spacing: 10.h,
                  children: [
                    AppShimmer(
                      height: 12.h,
                      width: 12.w,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    AppShimmer(
                      height: 6.h,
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
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    AppShimmer(
                      height: 4.h,
                      width: 4.w,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    Expanded(
                      child: AppShimmer(
                        height: 6.h,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<AcademyVideoModel> videos) {
    return videos.isEmpty
        ? SizedBox(
            height: 180.h,
            child: Center(
              child: Text(
                'لا يوجد الفيديوهات',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          )
        : VideosList(videos: videos);
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 180.h,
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
    return SizedBox(
      height: 180.h,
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
