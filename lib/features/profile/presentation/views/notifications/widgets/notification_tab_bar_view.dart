import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/lecture_notifications/lecture_notifications_bloc_consumer.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/notifications/notification_bloc_consumer.dart';

class NotificationTabBarView extends StatelessWidget {
  const NotificationTabBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        switch (state.notificationsTabIndex) {
          case 0:
            return const LectureNotificationBlocBuilder();
          case 1:
          case 2:
            return const NotificationBlocConsumer();
          default:
            return const SliverToBoxAdapter(
              child: SizedBox.shrink(),
            );
        }
      },
    );
  }
}
