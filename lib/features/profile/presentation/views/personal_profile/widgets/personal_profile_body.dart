import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/profile/presentation/views/personal_profile/widgets/personal_info_card.dart';
import 'package:october_6/features/profile/presentation/views/personal_profile/widgets/personal_profile_header.dart';
import 'package:october_6/features/profile/presentation/views/personal_profile/widgets/personal_profile_info_row.dart';

class PersonalProfileBody extends StatelessWidget {
  const PersonalProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          spacing: 16.h,
          children: const [
            PersonalProfileHeader(),
            PersonalProfileInfoRow(),
            PersonalInfoCard(),
          ],
        ),
      ),
    );
  }
}

