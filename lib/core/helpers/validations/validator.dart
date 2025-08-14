import 'package:flutter/material.dart';
import 'package:october_6/core/helpers/validations/regex_validations.dart';

class Validator {
  static String? emailValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب.';
    } else if (!RegexValidations.isEmailValid(value)) {
      return 'يرجى إدخال بريد إلكتروني صحيح.';
    }
    return null;
  }

  static String? passwordValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة.';
    }
    // if (value.length < 8) {
    //   return 'يجب أن تتكون كلمة المرور من 8 أحرف على الأقل.';
    // }
    return null;
  }

  static String? passwordConfirmValidator(BuildContext context, String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'تأكيد كلمة المرور مطلوب.';
    }
    if (value != password) {
      return 'كلمة المرور غير متطابقة.';
    }
    return null;
  }

  static String? phoneNumberValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهاتف مطلوب.';
    } else if (!RegexValidations.isPhoneNumberValid(value)) {
      return 'يرجى كتابة رقم هاتف صحيح';
    }
    return null;
  }

  static String? nameValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'الاسم مطلوب.';
    }
    return null;
  }

  static String? nationalIdValidator(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return 'الرقم القومي مطلوب.';
    } else if (value.length != 14) {
      return 'يرجى كتابة رقم قومي صحيح';
    }
    return null;
  }
}
