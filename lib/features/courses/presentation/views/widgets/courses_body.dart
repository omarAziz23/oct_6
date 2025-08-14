import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/courses/presentation/manager/courses_tab_cubit/courses_tab_cubit.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_bloc_builder.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_tab_bar.dart';
import 'package:october_6/features/store/presentation/views/store/store_body.dart';

class CoursesBody extends StatelessWidget {
  const CoursesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const CoursesTabBar(),
        ),
        Expanded(
          child: BlocBuilder<CoursesTabCubit, int>(
            builder: (context, state) {
              switch (state) {
                case 0:
                  return const CustomScrollView(
                    slivers: [
                      CoursesBlocBuilder(),
                      SliverFillRemaining(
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
                case 1:
                  return const StoreBody();
                default:
                  return Text(
                    'حدث خطأ غير معروف',
                    style: TextStyles.styleH1Bold16(context),
                    textAlign: TextAlign.center,
                  );
              }
            },
          ),
        ),
      ],
    );
  }
}
