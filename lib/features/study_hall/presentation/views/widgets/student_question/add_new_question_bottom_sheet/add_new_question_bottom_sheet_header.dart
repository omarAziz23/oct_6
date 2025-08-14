import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';

class AddNewQuestionBottomSheetHeader extends StatelessWidget {
  const AddNewQuestionBottomSheetHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BottomSheetHandle(
          margin: EdgeInsets.only(
            top: 16.h,
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.r),
          child: GestureDetector(
            onTap: () => context.pop(),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.arrow_back_rounded,
                  color: DynamicColors.icon(context),
                  size: 24.r,
                ),
                8.horizontalSpace,
                Expanded(
                  child: Text(
                    'إضافة سؤال جديد',
                    style: TextStyles.styleH1Bold16(
                      context,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
