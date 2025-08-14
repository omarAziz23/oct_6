import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_bottom_sheet/register_bottom_sheet_content.dart';

class RegisterNowButton extends StatelessWidget {
  const RegisterNowButton({
    super.key,
    this.isWrapContent = false,
  });

  final bool isWrapContent;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      onTap: () {
        showModalBottomSheet(
          context: context,
          useSafeArea: true,
          elevation: 0,
          isScrollControlled: true,
          builder: (context) {
            return BlocProvider(
              create: (context) => getIt.get<MyCoursesCubit>()..getDropDownData(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: const RegisterBottomSheetContent(),
              ),
            );
          },
        );
      },
      title: 'قم بالتسجيل الان',
      isWrapContent: isWrapContent,
    );
  }
}
