import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/core/widgets/custom_tabs.dart';
import 'package:october_6/features/about/presentation/manager/about_academy/about_academy_cubit.dart';
import 'package:october_6/features/about/presentation/views/photo_gallery/widgets/photo_gallery_bloc_builder.dart';

class PhotoGalleryGridBody extends StatelessWidget {
  const PhotoGalleryGridBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AboutAcademyCubit>();
    return CustomScrollView(
      physics: context.watch<AboutAcademyCubit>().state is AcademyImagesLoading ? const NeverScrollableScrollPhysics() : null,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: CustomTabs(
              onTabChanged: (index) {
                cubit.getAcademyImages(imageType: (index).toString());
              },
              tabs: const [
                'الكل',
                'صور المؤسسة 6 اكتوبر',
                'تدريبات الطلاب',
              ],
            ),
          ),
        ),
        const PhotoGalleryBlocBuilder(),
        SliverToBoxAdapter(
          child: 16.verticalSpace,
        ),
        const SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppAcademyContacts(),
            ],
          ),
        )
      ],
    );
  }
}
