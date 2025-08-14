import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/features/courses/presentation/manager/courses/courses_cubit.dart';
import 'package:october_6/features/courses/presentation/manager/courses_tab_cubit/courses_tab_cubit.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_body.dart';
import 'package:october_6/features/store/presentation/manager/best_offers_cubit/best_offers_cubit.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';
import 'package:october_6/features/store/presentation/manager/offers_cubit/offers_cubit.dart';
import 'package:october_6/features/store/presentation/manager/recent_courses_cubit/recent_courses_cubit.dart';
import 'package:october_6/features/store/presentation/manager/school_supplies_cubit/school_supplies_cubit.dart';
import 'package:october_6/features/store/presentation/manager/store_categories_cubit/store_categories_cubit.dart';

class CoursesView extends StatelessWidget {
  const CoursesView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CoursesTabCubit(),
        ),
        BlocProvider(
          create: (context) => getIt.get<CoursesCubit>()..getCategoriesByType(),
        ),
        BlocProvider(
          create: (context) => getIt.get<OffersCubit>()..getOffers(),
        ),
        BlocProvider(
          create: (context) => getIt.get<StoreCategoriesCubit>()..getStoreCategories(),
        ),
        BlocProvider(
          create: (context) => getIt.get<BestOffersCubit>()..getBestOffers(),
        ),
        BlocProvider(
          create: (context) => getIt.get<SchoolSuppliesCubit>()..getSchoolSupplies(),
        ),
        BlocProvider(
          create: (context) => getIt.get<FiltersCubit>()..getFilters(),
        ),
        BlocProvider(
          create: (context) => getIt.get<RecentCoursesCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<CartCubit>(),
        ),
      ],
      child: const SafeArea(
        child: CoursesBody(),
      ),
    );
  }
}
