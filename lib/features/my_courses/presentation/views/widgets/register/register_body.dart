import 'package:flutter/material.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_now_container.dart';

class RegisterBody extends StatelessWidget {
  const RegisterBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        RegisterNowContainer(),
        AppAcademyContacts(
          inMainScreen: true,
        ),
      ],
    );
  }
}
