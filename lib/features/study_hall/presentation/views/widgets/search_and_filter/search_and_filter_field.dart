import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/search_and_filter/search_suffix_icon.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/tasks/task_status_badge.dart';

class SearchAndFilterField extends StatefulWidget {
  const SearchAndFilterField({
    super.key,
    required this.isQuiz,
    this.onFilterSelected,
    this.onChanged,
  });

  final bool isQuiz;
  final ValueChanged<TaskStatus>? onFilterSelected;
  final void Function(String)? onChanged;

  @override
  State<SearchAndFilterField> createState() => _SearchAndFilterFieldState();
}

class _SearchAndFilterFieldState extends State<SearchAndFilterField> {
  late final TextEditingController controller;
  late final StudyHallCubit cubit;
  TaskStatus? _selectedFilter;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
    cubit = context.read<StudyHallCubit>();

    controller.addListener(() {
      if (_selectedFilter != null) {
        _clearSelectedFilter();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _showPopupMenu(BuildContext context, Offset offset) async {
    List<PopupMenuEntry<TaskStatus>> tasksItems = [
      PopupMenuItem<TaskStatus>(
        enabled: false,
        padding: EdgeInsets.only(right: 4.w, top: 4.h),
        height: 0,
        child: Text(
          'فلترة النتائج :',
          style: TextStyles.styleSubtitleMedium12(context,
              color: AppColors.disabled),
        ),
      ),
      PopupMenuItem<TaskStatus>(
        value: TaskStatus.pending,
        padding: EdgeInsets.only(right: 8.w, top: 8.h, bottom: 8.h),
        height: 0,
        child: Row(
          children: [
            SvgPicture.asset(AppSvgs.clock, width: 12.w, height: 12.h),
            4.horizontalSpace,
            Text(
              'قيد الانتظار',
              style: TextStyles.styleParagraphRegular12(context,
                  color: const Color(0xFF8F7800)),
            ),
          ],
        ),
      ),
      PopupMenuItem<TaskStatus>(
        enabled: false,
        height: 0,
        child: Divider(color: DynamicColors.border(context), height: 0),
      ),
      PopupMenuItem<TaskStatus>(
        value: TaskStatus.answerSent,
        padding: EdgeInsets.only(right: 8.w, top: 8.h, bottom: 8.h),
        height: 0,
        child: Row(
          children: [
            SvgPicture.asset(AppSvgs.checkMark, width: 12.w, height: 12.h),
            4.horizontalSpace,
            Text(
              'تم ارفاق اجابة',
              style: TextStyles.styleParagraphRegular12(context,
                  color: const Color(0xFF3C8505)),
            ),
          ],
        ),
      ),
    ];

    List<PopupMenuEntry<TaskStatus>> quizItems = [
      PopupMenuItem<TaskStatus>(
        enabled: false,
        padding: EdgeInsets.only(right: 4.w, top: 4.h),
        height: 0,
        child: Text(
          'فلترة النتائج :',
          style: TextStyles.styleSubtitleMedium12(context,
              color: AppColors.disabled),
        ),
      ),
      PopupMenuItem<TaskStatus>(
        value: TaskStatus.newTask,
        padding: EdgeInsets.only(right: 8.w, top: 8.h, bottom: 8.h),
        height: 0,
        child: Row(
          children: [
            SvgPicture.asset(AppSvgs.calendar, width: 12.w, height: 12.h),
            4.horizontalSpace,
            Text(
              'جديد',
              style: TextStyles.styleParagraphRegular12(context,
                  color: const Color(0xFF0073C6)),
            ),
          ],
        ),
      ),
      PopupMenuItem<TaskStatus>(
        enabled: false,
        height: 0,
        child: Divider(color: DynamicColors.border(context), height: 0),
      ),
      PopupMenuItem<TaskStatus>(
        value: TaskStatus.notPassed,
        padding: EdgeInsets.only(right: 8.w, top: 8.h, bottom: 8.h),
        height: 0,
        child: Row(
          children: [
            SvgPicture.asset(AppSvgs.clock, width: 12.w, height: 12.h),
            4.horizontalSpace,
            Text(
              'لم يتم الاجتياز',
              style: TextStyles.styleParagraphRegular12(context,
                  color: const Color(0xFF8F7800)),
            ),
          ],
        ),
      ),
      PopupMenuItem<TaskStatus>(
        enabled: false,
        height: 0,
        child: Divider(color: DynamicColors.border(context), height: 0),
      ),
      PopupMenuItem<TaskStatus>(
        value: TaskStatus.passed,
        padding: EdgeInsets.only(right: 8.w, top: 8.h, bottom: 8.h),
        height: 0,
        child: Row(
          children: [
            SvgPicture.asset(AppSvgs.checkMark, width: 12.w, height: 12.h),
            4.horizontalSpace,
            Text(
              'تم الاجتياز',
              style: TextStyles.styleParagraphRegular12(context,
                  color: const Color(0xFF3C8505)),
            ),
          ],
        ),
      ),
    ];

    final selected = await showMenu<TaskStatus>(
      context: context,
      position: RelativeRect.fromLTRB(offset.dx, offset.dy, offset.dx, offset.dy),
      items: widget.isQuiz ? quizItems : tasksItems,
      elevation: 5,
      color: DynamicColors.backgroundCard(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      menuPadding: EdgeInsets.zero,
    );

    if (selected != null) {
      widget.onFilterSelected?.call(selected);
      setState(() {
        _selectedFilter = selected;
      });
    }
  }

  /// Clears the selected filter without clearing the text field.
  void _clearSelectedFilter() {
    setState(() {
      _selectedFilter = null;
    });
    widget.isQuiz ? cubit.removeQuizFilters() : cubit.removeTaskFilters();
  }

  /// Clears both the filter and the search text.
  void _clearFilter() {
    controller.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    widget.isQuiz ? cubit.removeQuizFilters() : cubit.removeTaskFilters();
    setState(() {
      _selectedFilter = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: TextStyles.styleParagraphRegular14(context),
      cursorColor: AppColors.greenBrand,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        hintText: 'ابحث هنا',
        hintStyle: TextStyles.styleParagraphRegular14(context,
            color: AppColors.disabled),
        suffixIcon: SearchSuffixIcon(
          controller: controller,
          selectedFilter: _selectedFilter,
          isQuiz: widget.isQuiz,
          cubit: cubit,
          onClear: _clearFilter,
          onOpenMenu: () => _showPopupMenu(context, Offset(250.w, 260.h)),
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.all(8.r),
          child: SvgPicture.asset(
            AppSvgs.searchNormal,
            fit: BoxFit.scaleDown,
            colorFilter:
                ColorFilter.mode(DynamicColors.icon(context), BlendMode.srcIn),
          ),
        ),
        filled: true,
        fillColor: DynamicColors.background(context),
        isDense: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: AppColors.greenBrand),
        ),
      ),
    );
  }
}
