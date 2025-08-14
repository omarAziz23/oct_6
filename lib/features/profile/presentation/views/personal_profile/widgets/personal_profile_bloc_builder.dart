import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/personal_profile/widgets/personal_profile_body.dart';

class PersonalProfileBlocBuilder extends StatelessWidget {
  const PersonalProfileBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        switch (state) {
          case ProfileLoading():
            return _buildLoading();
          case ProfileSuccess():
            return const PersonalProfileBody();
          case ProfileFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return Expanded(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Expanded(
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
