import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/widgets/app_divider.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_bottom_sheet/bottom_sheet_content_bloc_builder.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_bottom_sheet/register_bottom_sheet_header.dart';

class RegisterBottomSheetContent extends StatelessWidget {
  const RegisterBottomSheetContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 16.w),
              width: 169.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            const RegisterBottomSheetHeader(),
            16.verticalSpace,
            const AppDivider(),
            const BottomSheetContentBlocBuilder(),
          ],
        ),
      ),
    );
  }
}

