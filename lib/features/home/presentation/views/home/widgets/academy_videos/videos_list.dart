import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/academy_videos/videos_list_item.dart';

class VideosList extends StatelessWidget {
  const VideosList({
    super.key,
    required this.videos,
  });

  final List<AcademyVideoModel> videos;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 186.h,
      child: ListView.separated(
        itemCount: videos.length,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => 16.horizontalSpace,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        itemBuilder: (context, index) {
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => launchAppUrl(videos[index].videoUrl),
              borderRadius: BorderRadius.circular(8.r),
              child: VideosListItem(
                video: videos[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
