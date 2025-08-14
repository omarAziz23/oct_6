import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/notifications_body.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<NotificationsCubit>()
        ..getLectureNotificationCount()
        ..getAccountsNotificationCount()
        ..getCentersNotificationCount()
        ..getLectureNotification(),
      child: Scaffold(
        appBar: const CustomAppBar(title: 'الاشعارت'),
        body: const NotificationsBody(),
        backgroundColor: DynamicColors.backgroundCard(context),
      ),
    );
  }
}
