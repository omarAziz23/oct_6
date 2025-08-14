import 'package:easy_localization/easy_localization.dart' as intl;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/data/models/tabs/meeting_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/live_lectures/live_lectures_bottom_sheet_content.dart';

class LiveLecturesListItem extends StatelessWidget {
  const LiveLecturesListItem({
    super.key,
    required this.index,
    required this.meeting,
  });

  final int index;
  final MeetingModel meeting;

  @override
  Widget build(BuildContext context) {
    // Determine if this lecture is the live one.
    final bool isFinished = meeting.meetingStatus.name == 'finished';
    // All lectures above the live one get a semi-transparent look.
    final double opacity = isFinished ? 0.5 : 1.0;
    return InkWell(
      borderRadius: BorderRadius.circular(8.r),
      onTap: !isFinished
          ? () {
              showModalBottomSheet(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                elevation: 0,
                backgroundColor: DynamicColors.backgroundCard(context),
                builder: (contextBottom) {
                  return BlocProvider(
                    create: (BuildContext contextBottom) => getIt.get<StudyHallCubit>(),
                    child: SingleChildScrollView(
                      child: LiveLecturesBottomSheetContent(
                        meeting: meeting,
                      ),
                    ),
                  );
                },
              );
            }
          : null,
      child: Opacity(
        opacity: opacity,
        child: Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: isFinished
                ? Border.all(
                    color: DynamicColors.border(context),
                  )
                : const GradientBoxBorder(
                    gradient: AppColors.appGradient,
                  ),
            gradient: !isFinished
                ? LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      const Color(0xFF17A663).withValues(alpha: 0.15),
                      const Color(0xFF006152).withValues(alpha: 0.15),
                    ],
                  )
                : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meeting.topic,
                      style: TextStyles.styleH1Bold14(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
                    ),
                    8.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              SvgPicture.asset(
                                !isFinished
                                    ? AppSvgs.calendarColored
                                    : AppSvgs.calendarUnColored,
                                width: 24.w,
                                height: 24.h,
                                colorFilter: !isFinished
                                    ? null
                                    : ColorFilter.mode(
                                        DynamicColors.textParagraph(context),
                                        BlendMode.srcIn,
                                      ),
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
                                !isFinished
                                    ? AppSvgs.clockColored
                                    : AppSvgs.clockUncolored,
                                width: 24.w,
                                height: 24.h,
                                colorFilter: !isFinished
                                    ? null
                                    : ColorFilter.mode(
                                        DynamicColors.textParagraph(context),
                                        BlendMode.srcIn,
                                      ),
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
                  ],
                ),
              ),
              SvgPicture.asset(
                AppSvgs.zoom,
                width: 24.w,
                height: 24.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
