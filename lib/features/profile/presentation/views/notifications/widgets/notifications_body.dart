import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/notification_tab_bar_view.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/notifications_tab_bar.dart';

class NotificationsBody extends StatelessWidget {
  const NotificationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Divider(
            color: DynamicColors.background(context),
          ),
        ),
        const SliverToBoxAdapter(
          child: NotificationsTabBar(),
        ),
        const NotificationTabBarView(),
      ],
    );
  }
}
