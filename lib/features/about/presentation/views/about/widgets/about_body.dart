import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/about_header.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/about_info_container.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/contact_us.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/academy_branch/academy_branches.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/october_media.dart';

import 'partners.dart';

class AboutBody extends StatelessWidget {
  const AboutBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const AboutHeader(),
          32.verticalSpace,
          const AboutInfoContainer(),
          4.verticalSpace,
          const OctoberMedia(),
          4.verticalSpace,
          const AcademyBranch(),
          4.verticalSpace,
          const Partners(),
          4.verticalSpace,
          const ContactUs(),
          const AppAcademyContacts(inMainScreen: true,),
        ],
      ),
    );
  }
}
