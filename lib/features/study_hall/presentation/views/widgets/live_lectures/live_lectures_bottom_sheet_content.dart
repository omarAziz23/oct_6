import 'package:easy_localization/easy_localization.dart' as intl;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/study_hall/data/models/tabs/meeting_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class LiveLecturesBottomSheetContent extends StatelessWidget {
  const LiveLecturesBottomSheetContent({super.key, required this.meeting});

  final MeetingModel meeting;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(16.r),
          right: Radius.circular(16.r),
        ),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          spacing: 16.h,
          children: [
            const BottomSheetHandle(
              margin: EdgeInsets.zero,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  meeting.topic,
                  style: TextStyles.styleH1Bold16(context),
                ),
                GestureDetector(
                  onTap: () => context.pop(),
                  child: SvgPicture.asset(
                    AppSvgs.closeCircle,
                    colorFilter: ColorFilter.mode(
                      DynamicColors.icon(context),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SvgPicture.asset(
                        AppSvgs.calendarColored,
                        width: 24.w,
                        height: 24.h,
                      ),
                      8.horizontalSpace,
                      Text(
                        intl.DateFormat('dd/MM/yyyy').format(meeting.startTime),
                        style: TextStyles.styleH1Bold14(
                          context,
                          color: AppColors.disabled,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SvgPicture.asset(
                        AppSvgs.clockColored,
                        width: 24.w,
                        height: 24.h,
                      ),
                      8.horizontalSpace,
                      Text(
                        intl.DateFormat('hh:mm a').format(meeting.startTime),
                        style: TextStyles.styleH1Bold14(
                          context,
                          color: AppColors.disabled,
                        ),
                        textDirection: TextDirection.ltr,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            BlocConsumer<StudyHallCubit, StudyHallState>(
              listener: (context, state) {
                if (state is ZoomMeetingInfoSuccess) {
                  context.pushNamed(Routes.zoomMeeting, arguments: state.zoomMeetingInfo);
                }
                if (state is ZoomMeetingInfoFailure) {
                  ToastHelper.showErrorToast(state.errorMessage);
                }
              },
              builder: (context, state) {
                return AppButton(
                  onTap: () {
                    launchAppUrl(meeting.joinUrl);
                    //cubit.getZoomMeetingInfo(meetingId: meeting.meetingId);
                  },
                  titleWidget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppSvgs.zoom,
                        colorFilter: const ColorFilter.mode(
                          AppColors.textWhite,
                          BlendMode.srcIn,
                        ),
                      ),
                      8.horizontalSpace,
                      Text(
                        'الانضمام الى المحاضرة المباشرة',
                        style: TextStyles.styleH1Bold16(
                          context,
                          color: AppColors.textWhite,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
