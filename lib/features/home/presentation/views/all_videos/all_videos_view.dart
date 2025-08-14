import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/home/presentation/manager/academy_videos/academy_videos_cubit.dart';
import 'package:october_6/features/home/presentation/views/all_videos/widget/all_videos_body.dart';

class AllVideosView extends StatelessWidget {
  const AllVideosView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {
        return getIt.get<AcademyVideosCubit>()..getAcademyVideos(videoType: 1);
      },
      child: const Scaffold(
        appBar: CustomAppBar(title: 'فيديوهات 6 اكتوبر'),
        body: AllVideosBody(),
      ),
    );
  }
}
