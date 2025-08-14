import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';
import 'package:october_6/features/profile/presentation/views/result/widgets/result_status.dart';

class SemesterResultItem extends StatefulWidget {
  const SemesterResultItem({
    super.key,
    required this.result,
  });

  final Term result;

  @override
  State<SemesterResultItem> createState() => _SemesterResultItemState();
}

class _SemesterResultItemState extends State<SemesterResultItem> with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _sizeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(
              () {
                isExpanded = !isExpanded;
                if (isExpanded) {
                  _controller.forward();
                } else {
                  _controller.reverse();
                }
              },
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 16.w,
            ),
            decoration: BoxDecoration(
              color: DynamicColors.background(context),
              border: Border.all(
                color: DynamicColors.border(context),
              ),
            ),
            child: Row(
              spacing: 8.w,
              children: [
                AnimatedRotation(
                  turns: isExpanded ? 0.25 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    Icons.keyboard_arrow_right_rounded,
                    color: DynamicColors.icon(context),
                    size: 24.w,
                  ),
                ),
                Text(
                  widget.result.term,
                  style: TextStyles.styleH1Bold16(context),
                ),
              ],
            ),
          ),
        ),
        SizeTransition(
          sizeFactor: _sizeAnimation,
          axis: Axis.vertical,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: widget.result.subjects.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final subject = widget.result.subjects[index];
              return Container(
                padding: EdgeInsets.symmetric(
                  vertical: 12.h,
                  horizontal: 14.w,
                ),
                decoration: BoxDecoration(
                  color: DynamicColors.backgroundCard(context),
                  border: Border(
                    bottom: BorderSide(color: DynamicColors.border(context)),
                    left: BorderSide(color: DynamicColors.border(context)),
                    right: BorderSide(color: DynamicColors.border(context)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        subject.subjectName,
                        style: TextStyles.styleH1Bold14(context),
                      ),
                    ),
                    ResultStatus(
                      subject: subject,
                    ),
                  ],
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
