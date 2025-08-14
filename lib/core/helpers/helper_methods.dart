import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:url_launcher/url_launcher.dart';

bool get isUser => SharedPrefHelper.getString(key: SharedPrefKeys.token).isNotEmpty;

String formatDate(DateTime date) {
  return DateFormat('yyyy-MM-dd').format(date);
}

String formatDateTime(DateTime date) {
  return DateFormat('HH:mm : yyyy-MM-dd ').format(date);
}

Future<bool> launchAppUrl(String? urlString) async {
  if (urlString == null || urlString.isEmpty) {
    ToastHelper.showErrorToast('الرابط غير متوفر');
    return false;
  }

  final Uri url = Uri.parse(urlString);
  if (!await launchUrl(url)) {
    return false;
  }

  return true;
}

String getBadgeCount(int count) {
  if (count > 99) {
    return '99+';
  } else {
    return count.toString();
  }
}

Future<void> showLoadingDialog(BuildContext context) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => Center(
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: DynamicColors.backgroundCardInverse(context),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppColors.greenBrand),
            12.verticalSpace,
            Text(
              'برجاء الانتظار...',
              style: TextStyles.styleH1Bold14(
                context,
                color: DynamicColors.textColorInverse(context),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

bool isTokenExpired(String token) {
  try {
    final List<String> parts = token.split('.');
    if (parts.length != 3) return true;

    final payload = json.decode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))));

    final exp = payload['exp'];
    final DateTime expiryDate = DateTime.fromMillisecondsSinceEpoch(exp * 1000);

    return DateTime.now().isAfter(expiryDate);
  } catch (e) {
    return true;
  }
}
