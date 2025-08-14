import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/guest_settings_container.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/profile_header.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/user_settings_container.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              const ProfileHeader(),
              16.verticalSpace,
              isUser
                  ? const UserSettingsContainer()
                  : const GuestSettingsContainer(),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: 16.verticalSpace,
        ),
        // ensure that the footer always stay at bottom
        const SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppAcademyContacts(
                inMainScreen: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
