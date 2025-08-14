import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/search_and_filter/filter_status_badge.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class SearchSuffixIcon extends StatelessWidget {
  const SearchSuffixIcon({
    super.key,
    required this.controller,
    required this.selectedFilter,
    required this.isQuiz,
    required this.cubit,
    required this.onClear,
    required this.onOpenMenu,
  });

  final TextEditingController controller;
  final TaskStatus? selectedFilter;
  final bool isQuiz;
  final StudyHallCubit cubit;
  final VoidCallback onClear;
  final VoidCallback onOpenMenu;

  @override
  Widget build(BuildContext context) {
    if (controller.text.trim().isNotEmpty) {
      return IconButton(
        onPressed: onClear,
        icon: SvgPicture.asset(
          AppSvgs.closeCircle,
          fit: BoxFit.scaleDown,
          height: 24.h,
          width: 24.w,
          colorFilter: ColorFilter.mode(DynamicColors.icon(context), BlendMode.srcIn),
        ),
      );
    } else if (selectedFilter != null) {
      return IconButton(
        onPressed: onClear,
        icon: FilterStatusBadge(status: selectedFilter!),
      );
    } else {
      return IconButton(
        onPressed: onOpenMenu,
        icon: SvgPicture.asset(
          AppSvgs.filterSquare,
          fit: BoxFit.scaleDown,
          height: 24.h,
          width: 24.w,
        ),
      );
    }
  }
}
