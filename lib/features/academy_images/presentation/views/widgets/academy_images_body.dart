import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/academy_images/presentation/manager/academy_images_cubit/academy_images_cubit.dart';
import 'package:october_6/features/academy_images/presentation/views/widgets/academy_images_list.dart';

class AcademyImagesBody extends StatelessWidget {
  const AcademyImagesBody({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AcademyImagesCubit>();
    return Column(
      children: [
        Expanded(
          child: CarouselSlider.builder(
            itemCount: images.length,
            carouselController: cubit.carouselController,
            itemBuilder: (context, index, realIndex) {
              return Center(
                child: AppCachedNetworkImage(
                  imgUrl: images[index],
                  width: 393.w,
                  height: 393.h,
                  filterQuality: FilterQuality.high,
                ),
              );
            },
            options: CarouselOptions(
              height: 393.h,
              pageSnapping: true,
              enlargeCenterPage: false,
              viewportFraction: 1,
              autoPlay: false,
              enableInfiniteScroll: false,
              onPageChanged: (int index, reason) {
                cubit.selectedImage(index);
              },
            ),
          ),
        ),
        AcademyImagesList(images: images),
        16.verticalSpace,
      ],
    );
  }
}
