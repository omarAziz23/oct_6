import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';

class OtherReasonForm extends StatelessWidget {
  const OtherReasonForm({super.key, this.title, this.hintText, this.emptyMessage});

  final String? title;
  final String? hintText;
  final String? emptyMessage;

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.read<RequestsCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title ?? 'سبب اخر',
          style: TextStyles.styleH1Bold16(
            context,
            color: DynamicColors.textParagraph(context),
          ),
        ),
        8.verticalSpace,
        Form(
          key: cubit.formKey,
          child: TextFormField(
            controller: cubit.otherReasonController,
            style: TextStyles.styleParagraphRegular14(context),
            cursorColor: AppColors.greenBrand,
            maxLines: 5,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return emptyMessage ?? 'الرجاء كتابة السبب';
              }
              return null;
            },
            onChanged: (value) => cubit.formKey.currentState?.validate(),
            decoration: _inputDecoration(context),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(BuildContext context) {
    return InputDecoration(
      hintText: hintText ?? 'اكتب السبب هنا',
      hintStyle: TextStyles.styleParagraphRegular14(
        context,
        color: AppColors.disabled,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
          color: DynamicColors.borderDarkGrey(context),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(
          color: DynamicColors.borderDarkGrey(context),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }
}
