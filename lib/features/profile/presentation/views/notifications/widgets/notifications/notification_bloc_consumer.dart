import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_request.dart';
import 'package:october_6/features/profile/presentation/manager/notifications_cubit/notifications_cubit.dart';
import 'package:october_6/features/profile/presentation/views/notifications/widgets/notifications/notification_list.dart';
import 'package:october_6/features/profile/presentation/views/profile/widgets/empty_result.dart';

class NotificationBlocConsumer extends StatelessWidget {
  const NotificationBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationsCubit cubit = context.read<NotificationsCubit>();
    final String studentCode = SharedPrefHelper.getString(key: SharedPrefKeys.code);
    return BlocConsumer<NotificationsCubit, NotificationsState>(
      listenWhen: (prev, curr) => prev.updateNotificationStatus != curr.updateNotificationStatus,
      listener: (context, state) {
        _onNotificationStatusChange(state, context, cubit,studentCode);
      },
      buildWhen: (prev, curr) => prev.notificationsStatus != curr.notificationsStatus,
      builder: (context, state) {
        switch (state.notificationsStatus) {
          case NotificationsStatus.loading:
            return _buildLoading();
          case NotificationsStatus.success:
            return _buildSuccess(state.notifications!);
          case NotificationsStatus.failure:
            return _buildFailure(context, state.errorMessage);
          default:
            return const SliverToBoxAdapter(
              child: SizedBox.shrink(),
            );
        }
      },
    );
  }

  void _onNotificationStatusChange(NotificationsState state, BuildContext context, NotificationsCubit cubit,String studentCode) {
    switch (state.updateNotificationStatus) {
      case UpdateNotificationStatus.loading:
        showLoadingDialog(context);
        break;
      case UpdateNotificationStatus.success:
        context.pop();
        cubit.getNotification(
          request: NotificationRequest(
            type: state.notificationsTabIndex.toString(),
            code: studentCode,
          ),
        );
        break;
      case UpdateNotificationStatus.failure:
        context.pop();
        ToastHelper.showErrorToast(state.errorMessage);
        break;
      default:
        break;
    }
  }

  SliverPadding _buildLoading() {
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
  }

  Widget _buildSuccess(List<NotificationModel> notifications) {
    return notifications.isNotEmpty
        ? NotificationsList(notifications: notifications)
        : const EmptyResultSliver(
            title: 'لا توجد اشعارات',
            svg: AppSvgs.noNotification,
          );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SliverFillRemaining(
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
