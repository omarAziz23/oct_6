import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';

class ExpandableFilterItem extends StatefulWidget {
  const ExpandableFilterItem({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.isExpandable = true,
    this.isExpanded = false,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final bool isExpandable;
  final bool isExpanded;

  @override
  State<ExpandableFilterItem> createState() => _ExpandableFilterItemState();
}

class _ExpandableFilterItemState extends State<ExpandableFilterItem> with SingleTickerProviderStateMixin {
  late bool isExpanded;
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.isExpanded;

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _sizeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    if (isExpanded) {
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) _controller.forward();
      });
    }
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
        GestureDetector(
          onTap: widget.isExpandable
              ? () {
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
                }
              : null,
          child: Container(
            color: DynamicColors.backgroundCard(context),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Row(
                spacing: 8.w,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.title,
                          style: TextStyles.styleH1Bold14(context),
                        ),
                        Text(
                          widget.subtitle ?? '',
                          style: TextStyles.styleH1Bold12(context, color: AppColors.disabled),
                        ),
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: isExpanded ? -0.5 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 24.w,
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizeTransition(
          sizeFactor: _sizeAnimation,
          axis: Axis.vertical,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            color: DynamicColors.background(context),
            child: widget.child,
          ),
        ),
      ],
    );
  }
}
