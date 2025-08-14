import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool hasBackButton;

  const CustomAppBar({super.key, required this.title, this.actions, this.hasBackButton = true});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      titleTextStyle: TextStyles.styleH1Bold16(context),
      centerTitle: true,
      elevation: 0,
      leading: hasBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              iconSize: 24.sp,
              onPressed: () => context.pop(),
            )
          : null,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
