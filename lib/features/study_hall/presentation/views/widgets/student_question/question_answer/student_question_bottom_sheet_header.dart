import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';

class StudentQuestionBottomSheetHeader extends StatelessWidget {
  const StudentQuestionBottomSheetHeader({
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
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
                        'إجابة المدرب',
                        style: TextStyles.styleH1Bold16(
                          context,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              8.verticalSpace,
              Text(
                'التاريخ : 2025-02-01',
                style: TextStyles.styleSubtitleMedium12(
                  context,
                  color: AppColors.disabled,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
