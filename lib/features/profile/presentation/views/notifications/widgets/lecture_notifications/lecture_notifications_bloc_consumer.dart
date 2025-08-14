import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/models/arguments_models/study_hall_args.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/lecture_notifications/lecture_notifications_list.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/empty_result.dart';

class LectureNotificationBlocBuilder extends StatelessWidget {
  const LectureNotificationBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationsCubit cubit = context.read<NotificationsCubit>();
    return BlocConsumer<NotificationsCubit, NotificationsState>(
      listenWhen: (prev, curr) => prev.updateLectureNotificationStatus != curr.updateLectureNotificationStatus,
      listener: (context, state) {
        _onLectureNotificationStatusChange(state, context, cubit);
      },
      builder: (context, state) {
        switch (state.lectureNotificationsStatus) {
          case LectureNotificationsStatus.loading:
            return SliverPadding(
              padding: EdgeInsets.all(16.r),
              sliver: SliverList.separated(
                itemCount: 15,
                itemBuilder: (context, index) {
                  return AppShimmer(
                    width: double.infinity,
                    height: 100.h,
                    borderRadius: BorderRadius.circular(8.r),
                  );
                },
                separatorBuilder: (_, __) => 8.verticalSpace,
              ),
            );
          case LectureNotificationsStatus.success:
            return state.lectureNotifications!.isNotEmpty
                ? LectureNotificationsList(
                    notifications: state.lectureNotifications!,
                  )
                : const EmptyResultSliver(
                    title: 'لا توجد اشعارات',
                    svg: AppSvgs.noNotification,
                  );
          case LectureNotificationsStatus.failure:
            return SliverFillRemaining(
              child: Expanded(
                child: Center(
                  child: Text(
                    state.errorMessage,
                    style: TextStyles.styleH1Bold16(context),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          default:
            return const SliverToBoxAdapter(
              child: SizedBox.shrink(),
            );
        }
      },
    );
  }

  void _onLectureNotificationStatusChange(NotificationsState state, BuildContext context, NotificationsCubit cubit) {
    switch (state.updateLectureNotificationStatus) {
      case UpdateLectureNotificationStatus.loading:
        showLoadingDialog(context);
        break;
      case UpdateLectureNotificationStatus.success:
        context.pop();
        cubit.getLectureNotification();
        context.pushNamed(
          Routes.studyHall,
          arguments: StudyHallArgs(
            courseName: cubit.tappedLectureNotification.description,
            courseId: cubit.tappedLectureNotification.courseId,
            type: (cubit.tappedLectureNotification.itemType) - 1,
          ),
        );
        break;
      case UpdateLectureNotificationStatus.failure:
        context.pop();
        ToastHelper.showErrorToast(state.errorMessage);
        break;
      default:
        break;
    }
  }
}
