import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/features/home/presentation/manager/home/home_cubit.dart';
import 'package:october_6/features/home/presentation/manager/reviews/reviews_cubit.dart';
import 'package:october_6/features/home/presentation/views/all_reviews/widgets/all_reviews_body.dart';

class AllReviewsView extends StatelessWidget {
  const AllReviewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<HomeCubit>(),
        ),
        BlocProvider(
          create: (BuildContext context) {
            return getIt.get<ReviewsCubit>()..getReviewsList();
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('آراء الطلاب'),
        ),
        body: const AllReviewsBody(),
      ),
    );
  }
}
