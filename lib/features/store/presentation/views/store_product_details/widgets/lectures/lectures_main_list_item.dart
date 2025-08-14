import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/lectures/lecture_sub_list.dart';

class LectureMainListItem extends StatelessWidget {
  const LectureMainListItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'القسم 1 : المقدمة',
          style: TextStyles.styleParagraphRegular14(
            context,
            color: DynamicColors.textParagraph(context),
          ),
        ),
        8.verticalSpace,
        const LecturesSubList()
      ],
    );
  }
}


