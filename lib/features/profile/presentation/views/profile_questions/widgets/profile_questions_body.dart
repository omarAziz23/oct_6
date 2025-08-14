import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/profile/presentation/views/profile_questions/widgets/expandable_question_container.dart';
import 'package:october_6/features/profile/presentation/views/profile_questions/widgets/profile_questions_tab.dart';

class ProfileQuestionsBody extends StatelessWidget {
  const ProfileQuestionsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: ProfileQuestionTabs(),
        ),
        SliverList.separated(
          itemBuilder: (context, index) {
            return const ExpandableQuestionContainer(
              title: 'هل في إمكانية انى اكمل بعد السنتين ؟',
              description:
                  'الأكاديمية تؤهل حضرتك للحصول على مؤهل مهني لمدة عامين دراسيين فقط ولا يوجد أي معهد أو أكاديميه سنتين خارج مكتب التنسيق على مستوى جمهورية مصر العربية لديه إمكانية تكملة الدراسة لأن الدراسة تكون منتهية بعد العامين الدراسيين',
            );
          },
          separatorBuilder: (context, index) => 16.verticalSpace,
          itemCount: 5,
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
              AppAcademyContacts(),
            ],
          ),
        ),
      ],
    );
  }
}
