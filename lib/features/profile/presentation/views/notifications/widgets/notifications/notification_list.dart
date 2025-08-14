import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/update_notification/update_notification_status_request.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/notifications/notification_list_item.dart';

class NotificationsList extends StatelessWidget {
  const NotificationsList({
    super.key,
    required this.notifications,
  });

  final List<NotificationModel> notifications;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();
    return SliverPadding(
      padding: EdgeInsets.all(16.r),
      sliver: SliverList.separated(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () async {
              bool launched = await launchAppUrl(notifications[index].clickAction);
              if (launched) {
                cubit.updateNotificationStatus(
                  request: UpdateNotificationStatusRequest(
                    notificationId: notifications[index].notificationId,
                    code: int.parse(notifications[index].code),
                  ),
                );
              }
            },
            child: NotificationsListItem(
              notification: notifications[index],
            ),
          );
        },
        separatorBuilder: (_, __) => 8.verticalSpace,
      ),
    );
  }
}
