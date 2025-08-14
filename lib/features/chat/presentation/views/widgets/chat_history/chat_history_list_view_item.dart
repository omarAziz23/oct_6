import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/font_weight_helper.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/chat/data/models/channel_model.dart';

class ChatHistoryListViewItem extends StatelessWidget {
  const ChatHistoryListViewItem({
    super.key,
    required this.channel,
  });

  final ChannelModel channel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 45.w,
              height: 45.h,
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: DynamicColors.background(context),
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                AppSvgs.logo,
              ),
            ),
            if (channel.counter > 0)
              Positioned(
                top: -2.h,
                right: -2.w,
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.textError,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    getBadgeCount(channel.counter),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.lightBackground,
                      fontWeight: FontWeightHelper.regular,
                      height: 1.h,
                    ),
                  ),
                ),
              ),
          ],
        ),
        8.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      channel.name,
                      style: TextStyles.styleH1Bold16(context),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    spacing: 8.w,
                    children: [
                      Text(
                        channel.date,
                        style: TextStyles.styleParagraphRegular14(
                          context,
                          color: AppColors.disabled,
                        ),
                      ),
                      SvgPicture.asset(
                        AppSvgs.seen2,
                        width: 16.w,
                        height: 8.h,
                        colorFilter: ColorFilter.mode(
                          channel.isRead == 1 ? AppColors.greenBrand : AppColors.disabled,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              4.verticalSpace,
              Text(
                channel.lastMessage,
                style: TextStyles.styleParagraphRegular14(
                  context,
                  color: AppColors.disabled,
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
