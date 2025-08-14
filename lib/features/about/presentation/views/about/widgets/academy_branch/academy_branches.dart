import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/academy_branch/academy_branches_header.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/academy_branch/academy_branches_bloc_builder.dart';

class AcademyBranch extends StatelessWidget {
  const AcademyBranch({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colorScheme.primary,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            child: const AcademyBranchesHeader(),
          ),
          const AcademyBranchesBlocBuilder(),
          16.verticalSpace,
        ],
      ),
    );
  }
}
