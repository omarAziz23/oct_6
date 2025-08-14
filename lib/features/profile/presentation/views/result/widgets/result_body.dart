import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';
import 'package:october_6/features/profile/presentation/views/result/widgets/result_header.dart';
import 'package:october_6/features/profile/presentation/views/result/widgets/result_semesters_list.dart';

class ResultBody extends StatelessWidget {
  const ResultBody({super.key, required this.results});

  final List<Term> results;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Divider(
            color: DynamicColors.background(context),
            height: 2.h,
          ),
        ),
        const SliverToBoxAdapter(
          child: ResultHeader(),
        ),
        SemestersResultList(
          results: results,
        )
      ],
    );
  }
}
