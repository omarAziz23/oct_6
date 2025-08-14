import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/academy_images_view_args.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/about/presentation/manager/about_academy/about_academy_cubit.dart';

class PhotoGalleryBlocBuilder extends StatelessWidget {
  const PhotoGalleryBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AboutAcademyCubit, AboutAcademyState>(
      buildWhen: (previous, current) => current is AcademyImagesSuccess || current is AcademyImagesFailure || current is AcademyImagesLoading,
      builder: (context, state) {
        switch (state) {
          case AcademyImagesSuccess():
            final images = state.images.map((image) => image.image).toList();
            return images.isNotEmpty
                ? _buildImageSuccess(images)
                : SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        'لا يوجد صور',
                        style: TextStyles.styleH1Bold16(context),
                      ),
                    ),
                  );
          case AcademyImagesLoading():
            return _buildImagesLoading();
          case AcademyImagesFailure():
            return _buildFailure(state, context);
          default:
            return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
      },
    );
  }

  SliverPadding _buildImageSuccess(List<String> images) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 3.h,
          crossAxisSpacing: 5.w,
          childAspectRatio: 1,
        ),
        delegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                context.pushNamed(
                  Routes.academyImagesViewer,
                  arguments: AcademyImagesViewArgs(
                    title: 'صور 6 اكتوبر',
                    images: images,
                    selectedIndex: index,
                  ),
                );
              },
              child: AppCachedNetworkImage(
                imgUrl: images[index],
              ),
            );
          },
          childCount: images.length,
        ),
      ),
    );
  }

  SliverPadding _buildImagesLoading() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 3.h,
          crossAxisSpacing: 5.w,
          childAspectRatio: 1,
        ),
        delegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            return AppShimmer(
              baseColor: DynamicColors.border(context),
              highlightColor: DynamicColors.background(context),
            );
          },
          childCount: 10,
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildFailure(AcademyImagesFailure state, BuildContext context) {
    return SliverToBoxAdapter(
      child: Center(
        child: Text(
          state.errorMessage,
          style: TextStyles.styleH1Bold16(context),
        ),
      ),
    );
  }
}
