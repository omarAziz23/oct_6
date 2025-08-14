import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/chat/data/models/channel_model.dart';

class ChatRoomAppBar extends StatelessWidget {
  const ChatRoomAppBar({
    super.key, required this.channel,
  });
  final ChannelModel channel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 8.w, top: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            iconSize: 24.sp,
            onPressed: () => context.pop(),
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    channel.name,
                    style: TextStyles.styleSubtitleMedium14(context),
                  ),
                  2.verticalSpace,
                  Row(
                    children: [
                      Text(
                        'Always active',
                        style: TextStyles.styleSubtitleMedium12(
                          context,
                          color: AppColors.disabled,
                        ),
                      ),
                      4.horizontalSpace,
                      Container(
                        width: 8.w,
                        height: 8.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.greenBrand,
                        ),
                      )
                    ],
                  )
                ],
              ),
              12.horizontalSpace,
              Container(
                width: 45.w,
                height: 45.h,
                margin: EdgeInsets.only(left: 16.w),
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: DynamicColors.background(context),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(AppSvgs.logo),
              ),
            ],
          )
        ],
      ),
    );
  }
}
