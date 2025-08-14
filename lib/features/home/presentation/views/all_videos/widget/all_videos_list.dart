import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';
import 'package:october_6/features/home/presentation/views/all_videos/widget/all_videos_list_item.dart';

class AllVideosList extends StatelessWidget {
  const AllVideosList({
    super.key,
    required this.videos,
  });

  final List<AcademyVideoModel> videos;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverList.separated(
        itemCount: videos.length,
        separatorBuilder: (context, index) => 20.verticalSpace,
        itemBuilder: (context, index) {
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => launchAppUrl(videos[index].videoUrl),
              borderRadius: BorderRadius.circular(8.r),
              child: AllVideosListItem(
                video: videos[index],
              ),
            ),
          );
        }
      ),
    );
  }
}
