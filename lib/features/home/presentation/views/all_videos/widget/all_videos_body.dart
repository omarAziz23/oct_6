import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/core/widgets/custom_tabs.dart';
import 'package:october_6/features/home/presentation/manager/academy_videos/academy_videos_cubit.dart';
import 'package:october_6/features/home/presentation/views/all_videos/widget/all_videos_bloc_builder.dart';

class AllVideosBody extends StatelessWidget {
  const AllVideosBody({super.key});

  @override
  Widget build(BuildContext context) {
    final AcademyVideosCubit cubit = context.read<AcademyVideosCubit>();
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 20.h),
            child: CustomTabs(
              tabs: const [
                'مقتطفات من المؤسسة',
                'قصص نجاح المتدربين',
              ],
              onTabChanged: (index) {
                cubit.getAcademyVideos(videoType: index + 1);
              },
            ),
          ),
        ),
        const AllVideosBlocBuilder(),
        SliverToBoxAdapter(
          child: 16.verticalSpace,
        ),
        // ensure that the footer always stay at bottom
        const SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppAcademyContacts(),
            ],
          ),
        ),
      ],
    );
  }
}
