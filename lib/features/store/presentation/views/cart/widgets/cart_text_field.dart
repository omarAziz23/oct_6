import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class CartTextField extends StatelessWidget {
  const CartTextField({super.key, required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: context.read<CartCubit>().discountCodeController,
      style: TextStyles.styleParagraphRegular14(context),
      cursorColor: AppColors.greenBrand,
      onChanged: (value) {},
      decoration: _inputDecoration(context),
    );
  }

  InputDecoration _inputDecoration(BuildContext context) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyles.styleParagraphRegular14(
        context,
        color: AppColors.disabled,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: BorderSide(
          color: DynamicColors.borderDarkGrey(context),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: BorderSide(
          color: DynamicColors.borderDarkGrey(context),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: const BorderSide(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }
}
