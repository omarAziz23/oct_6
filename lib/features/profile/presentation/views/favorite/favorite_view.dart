import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/favorite/widgets/favorite_courses_bloc_builder.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<ProfileCubit>()..getFavoriteCourses(),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'المفضلة'),
        body: FavoriteCoursesBlocBuilder(),
      ),
    );
  }
}
