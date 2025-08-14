import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/personal_profile/widgets/personal_profile_bloc_builder.dart';

class PersonalProfile extends StatelessWidget {
  const PersonalProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<ProfileCubit>()..getProfile(),
      child: Scaffold(
        appBar: const CustomAppBar(title: 'البيانات الشخصية'),
        body: Column(
          children: [
            Divider(color: DynamicColors.background(context), height: 2.h),
            const PersonalProfileBlocBuilder(),
          ],
        ),
        backgroundColor: DynamicColors.backgroundCard(context),
      ),
    );
  }
}
