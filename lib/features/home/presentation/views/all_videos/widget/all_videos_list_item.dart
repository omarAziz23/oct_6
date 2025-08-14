import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';

class AllVideosListItem extends StatelessWidget {
  const AllVideosListItem({
    super.key,
    required this.video,
  });

  final AcademyVideoModel video;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
         VideoThumbnail(video: video,),
        10.horizontalSpace,
        VideoInfo(
          video: video,
        ),
      ],
    );
  }
}

class VideoThumbnail extends StatelessWidget {
  const VideoThumbnail({
    super.key, required this.video,
  });
  final AcademyVideoModel video;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.network(
              fit: BoxFit.fill,
              height: 80.h,
              width: 188.w,
              "https://elearningapi.trscorg.com/AppMedia/${video.image}",
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: 5.h,
                bottom: 2.h,
                left: 4.w,
                right: 4.w,
              ),
              margin: EdgeInsets.symmetric(
                horizontal: 3.w,
                vertical: 3.h,
              ),
              decoration: BoxDecoration(
                color: context.colorScheme.primary,
                borderRadius: BorderRadius.circular(7.r),
              ),
              child: Text(
                '${video.videoMinute}',
                style: TextStyles.styleH1Bold12(context),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class VideoInfo extends StatelessWidget {
  const VideoInfo({
    super.key,
    required this.video,
  });

  final AcademyVideoModel video;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            video.name,
            style: TextStyles.styleH1Bold12(context),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          4.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.check_circle,
                color: AppColors.textParaLight,
                size: 15.w,
              ),
              2.horizontalSpace,
              Expanded(
                child: Text(
                  'مؤسسة 6 اكتوبر للتنمية البشرية',
                  style: TextStyles.styleParagraphRegular12(
                    context,
                    color: context.colorScheme.brightness == Brightness.light
                        ? AppColors.textParaLight
                        : AppColors.textParaDark,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          ),
          2.verticalSpace,

        ],
      ),
    );
  }
}
