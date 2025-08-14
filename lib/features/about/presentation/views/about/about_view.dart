import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/features/about/presentation/manager/academy_branch/academy_branch_cubit.dart';
import 'package:october_6/features/about/presentation/manager/parteners/partners_cubit.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/about_body.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<PartnersCubit>()..getPartners(),
        ),
        BlocProvider(
          create: (context) =>
              getIt.get<AcademyBranchCubit>()..getAcademyBranch(),
        ),
      ],
      child: const SafeArea(
        child: AboutBody(),
      ),
    );
  }
}
