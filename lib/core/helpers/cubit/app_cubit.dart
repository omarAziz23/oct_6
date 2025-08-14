import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/models/app_models/academy_contacts.dart';
import 'package:october_6/core/models/app_repo/app_repo.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit(this.appRepo) : super(AppInitial()) {
    _loadTheme();
  }

  final AppRepo appRepo;
  bool isDark = false;
  int appNavIndex = 2;
  AcademyContact? academyContact;
  int? notificationsCount;
  bool profileTapped = false;
  bool notificationTapped = false;

  ThemeMode get themeMode => isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    isDark = !isDark;
    emit(ThemeChanged());
    _saveTheme(isDark);
  }

  Future<void> _loadTheme() async {
    final savedIsDark =
        SharedPrefHelper.getBool(key: SharedPrefKeys.isDarkMood);
    isDark = savedIsDark;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: savedIsDark
            ? AppColors.darkBackgroundCard
            : AppColors.lightBackgroundCard,
        statusBarIconBrightness:
            savedIsDark ? Brightness.light : Brightness.dark,
      ),
    );
    emit(ThemeChanged());
  }

  Future<void> _saveTheme(bool isDark) async {
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.isDarkMood,
      value: isDark,
    );
  }

  void changeNavIndex(int index) {
    appNavIndex = index;
    if (appNavIndex == 0) {
      profileTapped = true;
    }
    emit(AppNavIndexChanged());
  }

  Future<void> getLectureNotificationCount() async {
    emit(NotificationLoading());
    final result = await appRepo.getNotificationCount();
    result.fold(
      (failure) {
        emit(NotificationFailure());
      },
      (notificationCount) {
        notificationsCount = notificationCount;
        emit(
          NotificationSuccess(notificationsCount: notificationCount),
        );
      },
    );
  }

  void tapNotification() {
    notificationTapped = true;
    emit(NotificationTapped());
  }
}
