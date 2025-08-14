import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/features/academy_images/presentation/manager/academy_images_cubit/academy_images_cubit.dart';
import 'package:october_6/features/academy_images/presentation/views/widgets/academy_images_app_bar.dart';
import 'package:october_6/features/academy_images/presentation/views/widgets/academy_images_body.dart';

class AcademyImagesView extends StatelessWidget {
  const AcademyImagesView({super.key, required this.appBarTitle, required this.images, required this.selectedIndex});

  final String appBarTitle;
  final List<String> images;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final AcademyImagesCubit cubit = getIt.get<AcademyImagesCubit>();
        cubit.setImages(images);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          cubit.animateCarouselImage(selectedIndex);
        });

        return cubit;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AcademyImagesAppBar(appBarTitle: appBarTitle),
        body: AcademyImagesBody(
          images: images,
        ),
      ),
    );
  }
}
