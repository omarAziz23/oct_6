import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/categories_section.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/count_statistics/count_statistics_grid.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/home_carousel.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/home_header.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/student_reviews/students_reviews.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/academy_videos/videos_section.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeHeader(),
          const CountStatisticsGrid(),
          16.verticalSpace,
          const HomeCarousel(),
          const CategoriesSection(),
          16.verticalSpace,
          const VideosSection(),
          16.verticalSpace,
          const StudentsReviews(),
          16.verticalSpace,
          const AppAcademyContacts(
            inMainScreen: true,
          ),
        ],
      ),
    );
  }
}
