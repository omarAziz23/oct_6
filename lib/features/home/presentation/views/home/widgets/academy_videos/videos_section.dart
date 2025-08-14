import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/custom_tabs.dart';
import 'package:october_6/features/home/presentation/manager/academy_videos/academy_videos_cubit.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/academy_videos/academy_videos_bloc_builder.dart';

class VideosSection extends StatelessWidget {
  const VideosSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AcademyVideosCubit>();
    return Container(
      color: context.colorScheme.primary,
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
      ),
      child: Column(
        children: [
          CustomTabs(
            tabs: const [
              'مقتطفات من المؤسسة',
              'قصص نجاح المتدربين',
            ],
            onTabChanged: (index) {
              cubit.getAcademyVideos(videoType: index + 1);
            },
          ),
          16.verticalSpace,
          const AcademyVideosBlocBuilder(),
          12.verticalSpace,
          GestureDetector(
            onTap: () {
              context.pushNamed(Routes.allVideos);
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 4.w,
                vertical: 4.h,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: DynamicColors.borderDarkGrey(context),
                    width: 1.w,
                  ),
                ),
              ),
              child: Text(
                'عرض جميع الفيديوهات',
                style: TextStyles.styleH1Bold14(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
