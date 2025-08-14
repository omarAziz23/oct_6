import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';
import 'package:october_6/features/store/presentation/manager/school_supplies_cubit/school_supplies_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter_results/widgets/filter_results_app_bar_actions.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/study_supplies/show_all/show_all_study_supplies_bloc_builder.dart';

class ShowAllStudySupplies extends StatelessWidget {
  const ShowAllStudySupplies({super.key, required this.cartCubit});

  final CartCubit cartCubit;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<FilterLayoutCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<SchoolSuppliesCubit>()..getSchoolSupplies(),
        ),
        BlocProvider.value(
          value: cartCubit,
        ),
      ],
      child: const Scaffold(
        appBar: CustomAppBar(
          title: 'المستلزمات الدراسية',
          actions: [
            FilterResultsToggleLayout(),
          ],
        ),
        body: ShowAllStudySuppliesBlocBuilder(),
      ),
    );
  }
}
