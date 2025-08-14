import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/profile/data/models/notification_model/lecture_notification/lecture_notification_model.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/lecture_notifications/lecture_notifications_list_item.dart';

class LectureNotificationsList extends StatelessWidget {
  const LectureNotificationsList({
    super.key,
    required this.notifications,
  });

  final List<LectureNotificationModel> notifications;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();
    return SliverPadding(
      padding: EdgeInsets.all(16.r),
      sliver: SliverList.separated(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              cubit.tappedLectureNotification = notifications[index];
              cubit.updateLectureNotificationStatus(
                id: notifications[index].id.toString(),
              );
            },
            child: LectureNotificationsListItem(
              notification: notifications[index],
            ),
          );
        },
        separatorBuilder: (_, __) => 8.verticalSpace,
      ),
    );
  }
}
