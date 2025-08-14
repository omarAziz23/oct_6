import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_text_field.dart';

class BasicInfoForm extends StatelessWidget {
  const BasicInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: const [
        CartTextField(
          hint: 'الاسم بالكامل',
        ),
        CartTextField(
          hint: 'العنوان',
        ),
        CartTextField(
          hint: 'رقم الهاتف',
        ),
        CartTextField(
          hint: 'البريد الالكترونى',
        ),
      ],
    );
  }
}
