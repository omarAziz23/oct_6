import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';
import 'package:october_6/features/profile/presentation/views/result/widgets/semester_result_list_item.dart';

class SemestersResultList extends StatelessWidget {
  const SemestersResultList({
    super.key,
    required this.results,
  });

  final List<Term> results;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverList.separated(
        itemBuilder: (context, index) {
          return SemesterResultItem(
            result: results[index],
          );
        },
        separatorBuilder: (context, index) => 16.verticalSpace,
        itemCount: results.length,
      ),
    );
  }
}
