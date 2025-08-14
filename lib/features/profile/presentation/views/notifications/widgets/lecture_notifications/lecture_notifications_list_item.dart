import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/profile/data/models/notification_model/lecture_notification/lecture_notification_model.dart';

class LectureNotificationsListItem extends StatelessWidget {
  const LectureNotificationsListItem({
    super.key,
    required this.notification,
  });

  final LectureNotificationModel notification;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: notification.isRead
            ? DynamicColors.backgroundCard(context)
            : DynamicColors.background(context),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        spacing: 8.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42.w,
                height: 42.h,
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  color: DynamicColors.backgroundCard(context),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: SvgPicture.asset(
                  AppSvgs.logo,
                  width: 32.w,
                ),
              ),
              8.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title.isEmpty
                          ? 'اشعار جديد'
                          : notification.title,
                      style: TextStyles.styleH1Bold16(context),
                    ),
                    4.verticalSpace,
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppSvgs.clockUncolored,
                          width: 16.w,
                          height: 16.h,
                        ),
                        6.horizontalSpace,
                        Text(
                          notification.timeAgo,
                          style: TextStyles.styleSubtitleMedium12(
                            context,
                            color: DynamicColors.textParagraph(context),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
          Text(
            notification.description,
            style: TextStyles.styleSubtitleMedium14(
              context,
              color: DynamicColors.textParagraph(context),
            ),
            textAlign: TextAlign.start,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              notification.isRead
                  ? Text(
                      DateFormat('dd/MM/yyyy - hh:mm a')
                          .format(notification.creationDate)
                          .toLowerCase(),
                      style: TextStyles.styleH1Bold12(
                        context,
                        color: DynamicColors.textSubtitle(context),
                      ),
                    )
                  : AppGradientText(
                      text: DateFormat('dd/MM/yyyy - hh:mm a')
                          .format(notification.creationDate)
                          .toLowerCase(),
                      style: TextStyles.styleH1Bold12(context),
                    ),
              2.horizontalSpace,
              SvgPicture.asset(
                AppSvgs.seenColored,
                width: 16.w,
                height: 16.h,
                colorFilter: notification.isRead
                    ? ColorFilter.mode(
                        DynamicColors.textSubtitle(context),
                        BlendMode.srcIn,
                      )
                    : null,
              )
            ],
          )
        ],
      ),
    );
  }
}
