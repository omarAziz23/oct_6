import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/academy_images_view_args.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';

class TrainingImagesSection extends StatelessWidget {
  const TrainingImagesSection({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            'صور التدريب العملى و الميدانى',
            style: TextStyles.styleH1Bold16(context),
          ),
        ),
        8.verticalSpace,
        SizedBox(
          height: 170.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.pushNamed(
                    Routes.academyImagesViewer,
                    arguments: AcademyImagesViewArgs(
                      title: 'صور التدريب العملى و الميدانى',
                      images: images,
                      selectedIndex: index,
                    ),
                  );
                },
                child: AppCachedNetworkImage(
                  imgUrl: images[index],
                  width: 170.w,
                ),
              );
            },
            separatorBuilder: (context, index) => 4.horizontalSpace,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: images.length,
          ),
        ),
      ],
    );
  }
}
