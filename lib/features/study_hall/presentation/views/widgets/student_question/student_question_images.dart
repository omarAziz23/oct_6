import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';

/// A widget to display images for a question. If there is only one image,
/// it shows a single large image. If there are multiple images, it shows a grid.
/// When there are more than four images, the fourth grid cell shows an overlay
/// with a count of the remaining images.
class QuestionImages extends StatelessWidget {
  final List<String> images;

  const QuestionImages({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    if (images.length == 1) {
      return AppCachedNetworkImage(
        imgUrl: images.first,
        height: 205.h,
        width: double.infinity,
        borderRadiusValue: 8.r,
      );
    }

    final int imageCount = images.length;
    final int displayCount = imageCount > 4 ? 4 : imageCount;

    return GridView.builder(
      itemCount: displayCount,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 171.h / 133.w,
        mainAxisSpacing: 3.h,
        crossAxisSpacing: 3.w,
      ),
      itemBuilder: (context, index) {
        return Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: AppCachedNetworkImage(
                imgUrl: images[index],
              ),
            ),
            if (imageCount > 4 && index == 3)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                    child: Text(
                      '+ ${imageCount - 4}',
                      style: TextStyles.styleH1Bold16(
                        context,
                        color: const Color(0xFFFDFDFD),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
