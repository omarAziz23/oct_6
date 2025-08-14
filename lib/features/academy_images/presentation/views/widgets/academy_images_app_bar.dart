import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/academy_images/presentation/views/widgets/download_image_button.dart';

class AcademyImagesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AcademyImagesAppBar({
    super.key,
    required this.appBarTitle,
  });

  final String appBarTitle;

  @override
  Widget build(BuildContext context) {
    return CustomAppBar(
      title: appBarTitle,
      actions: [
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: const DownloadImageButton(),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
