import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/splash_onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/onboarding/onboarding_button_nav.dart';
import 'package:october_6/features/splash_onboarding/presentation/views/widgets/onboarding/onboarding_skip_button.dart';

class OnboardingNavigationSection extends StatelessWidget {
  const OnboardingNavigationSection({super.key, required this.onNext, required this.onPrevious});

  final VoidCallback onNext;
  final VoidCallback onPrevious;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 16.h,
      left: 16.w,
      right: 16.w,
      child: BlocBuilder<OnboardingCubit, int>(
        builder: (context, state) {
          return Row(
            children: [
              Row(
                children: [
                  OnboardingNavButton(
                    onTap: onPrevious,
                    icon: AppSvgs.arrowRight,
                    isDisabled: state == 0,
                  ),
                  16.horizontalSpace,
                  OnboardingNavButton(
                    onTap: state == 3
                        ? () {
                            context.pushNamedAndRemoveUntil(
                              Routes.login,
                              predicate: (route) => false,
                            );
                          }
                        : onNext,
                    icon: AppSvgs.arrowLeft,
                  ),
                ],
              ),
              const Spacer(),
              const OnboardingSkipButton(),
            ],
          );
        },
      ),
    );
  }
}
