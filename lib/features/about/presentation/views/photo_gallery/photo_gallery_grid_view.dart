import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/about/presentation/manager/about_academy/about_academy_cubit.dart';
import 'package:october_6/features/about/presentation/views/photo_gallery/widgets/photo_gallery_grid_body.dart';

class PhotoGalleryGridView extends StatelessWidget {
  const PhotoGalleryGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<AboutAcademyCubit>()..getAcademyImages(imageType: '1'),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'صور 6 اكتوبر'),
        body: PhotoGalleryGridBody(),
      ),
    );
  }
}
