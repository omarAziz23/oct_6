import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/request_model.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_status_badge.dart';

class PreviousRequestListItem extends StatelessWidget {
  const PreviousRequestListItem({
    super.key,
    required this.studentRequest,
  });

  final StudentRequestModel studentRequest;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(
        Routes.request,
        arguments: RequestArgsModel(
          studentRequestModel: studentRequest,
          requestType: RequestType.normalRequest,
        ),
      ),
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          border: Border.all(
            color: DynamicColors.borderMediumGrey(context),
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          spacing: 16.h,
          children: [
            Row(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppSvgs.menuBoard,
                      width: 20.w,
                      height: 20.h,
                    ),
                    8.horizontalSpace,
                    Text(
                      studentRequest.type,
                      style: TextStyles.styleSubtitleMedium14(context),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                const Spacer(),
                RequestStatusBadge(
                  status: _badgeStatus(studentRequest.status),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  'تاريخ الطلب :',
                  style: TextStyles.styleParagraphBold16(context),
                ),
                const Spacer(),
                Row(
                  children: [
                    Text(
                      studentRequest.date,
                      style: TextStyles.styleH1Bold16(context),
                      textAlign: TextAlign.center,
                    ),
                    8.horizontalSpace,
                    SvgPicture.asset(
                      AppSvgs.calendar,
                      width: 24.w,
                      height: 24.h,
                      colorFilter: ColorFilter.mode(
                        DynamicColors.backgroundCardInverse(context),
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  RequestStatus _badgeStatus(String status) {
    switch (status) {
      case 'تمت الموافقة':
        return RequestStatus.approved;
      case 'قيد الإنتظار':
        return RequestStatus.pending;
      default:
        return RequestStatus.refused;
    }
  }
}
