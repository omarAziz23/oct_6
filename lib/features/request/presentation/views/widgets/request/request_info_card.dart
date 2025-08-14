import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/request/data/models/student_information_model.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_container_tile.dart';

class RequestInfoCard extends StatelessWidget {
  const RequestInfoCard({
    super.key,
    required this.studentInfo,
    this.studentRequestModel,
  });

  final StudentInformationModel studentInfo;
  final StudentRequestModel? studentRequestModel;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: DynamicColors.background(context),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        spacing: 16.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RequestContainerTile(
            title: 'التمس انا :',
            value: studentInfo.name,
          ),
          RequestContainerTile(
            title: 'كود :',
            value: studentInfo.code,
          ),
          RequestContainerTile(
            title: 'القسم :',
            value: studentInfo.section,
          ),
          RequestContainerTile(
            title: 'الفرقة :',
            value: studentInfo.studentClass,
          ),
          studentRequestModel != null
              ? studentRequestModel!.reasonId == 50
                  ? Text.rich(
                    TextSpan(
                      style: TextStyles.styleH1Bold16(context),
                      children: [
                        TextSpan(
                          text: 'الرجاء الموافقة على ${studentRequestModel!.type} بسبب : ',
                        ),
                        TextSpan(
                          text: studentRequestModel?.otherReason ?? '',
                          style: TextStyles.styleH1Bold16(
                            context,
                            color: DynamicColors.textParagraph(context),
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.start,
                  )
                  : Row(
                      children: [
                        Expanded(
                          child: Text(
                            'الرجاء الموافقة على ${studentRequestModel!.type} بسبب : ',
                            style: TextStyles.styleH1Bold16(context),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            border: const GradientBoxBorder(
                              gradient: AppColors.appGradient,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.r),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                              colors: [
                                const Color(0xFF17A663).withValues(alpha: 0.15),
                                const Color(0xFF006152).withValues(alpha: 0.15),
                              ],
                            ),
                          ),
                          child: AppGradientText(
                            text: studentRequestModel!.reasonText,
                            style: TextStyles.styleH1Bold14(context),
                          ),
                        ),
                      ],
                    )
              : Text(
                  'الرجاء الموافقة على ${cubit.category!.name} بسبب : ',
                  style: TextStyles.styleH1Bold16(context),
                )
        ],
      ),
    );
  }
}
