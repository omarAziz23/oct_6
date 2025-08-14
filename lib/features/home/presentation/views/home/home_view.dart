import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/features/home/presentation/manager/academy_videos/academy_videos_cubit.dart';
import 'package:october_6/features/home/presentation/manager/categories/categories_cubit.dart';
import 'package:october_6/features/home/presentation/manager/count_statistics/count_statistics_cubit.dart';
import 'package:october_6/features/home/presentation/manager/reviews/reviews_cubit.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/home_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) {
            return getIt.get<CountStatisticsCubit>()..getCountStatistics();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return getIt.get<CategoriesCubit>()..getCategoriesByType();
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return getIt.get<AcademyVideosCubit>()..getAcademyVideos(videoType: 1);
          },
        ),
        BlocProvider(
          create: (BuildContext context) {
            return getIt.get<ReviewsCubit>()..getReviewsList();
          },
        ),
      ],
      child: const Scaffold(
        body: SafeArea(
          child: HomeBody(),
        ),
      ),
    );
  }
}
