import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_request.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/notification_tab.dart';

class NotificationsTabBar extends StatelessWidget {
  const NotificationsTabBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final NotificationsCubit cubit = context.read<NotificationsCubit>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          return Row(
            children: [
              Expanded(
                child: NotificationTab(
                  tabTitle: 'محاضرات',
                  badgeCount: state.lecturesCount,
                  isSelected: state.notificationsTabIndex == 0,
                  onTab: () {
                    cubit.changeNotificationsTab(0);
                    cubit.getLectureNotification();
                  },
                ),
              ),
              Expanded(
                child: NotificationTab(
                  tabTitle: 'الحسابات',
                  badgeCount: state.centersCount,
                  isSelected: state.notificationsTabIndex == 1,
                  onTab: () {
                    cubit.changeNotificationsTab(1);
                    cubit.getAccountsNotificationCount();
                    cubit.getNotification(
                      request: NotificationRequest(type: '2', code: cubit.studentCode),
                    );
                  },
                ),
              ),
              Expanded(
                child: NotificationTab(
                  tabTitle: 'مراكز 6 اكتوبر',
                  badgeCount: state.accountsCount,
                  isSelected: state.notificationsTabIndex == 2,
                  onTab: () {
                    cubit.changeNotificationsTab(2);
                    cubit.getCentersNotificationCount();
                    cubit.getNotification(
                      request: NotificationRequest(type: '1', code: cubit.studentCode),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
