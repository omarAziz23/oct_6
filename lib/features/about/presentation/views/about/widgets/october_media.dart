import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/october_media_item.dart';

class OctoberMedia extends StatelessWidget {
  const OctoberMedia({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ميديا 6 اكتوبر',
            style: TextStyles.styleH1Bold24(context),
          ),
          16.verticalSpace,
          OctoberMediaItem(
            onPressed: () {
              context.pushNamed(Routes.photoGalleryGrid);
            },
            title: 'صور 6 اكتوبر',
            image: AppImages.photoGallery,
          ),
          16.verticalSpace,
          OctoberMediaItem(
            onPressed: () {
              context.pushNamed(Routes.allVideos);
            },
            title: 'فيديوهات 6 اكتوبر',
            image: AppImages.videoPlayer,
          ),
        ],
      ),
    );
  }
}
