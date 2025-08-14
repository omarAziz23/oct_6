import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/validations/validator.dart';
import 'package:october_6/features/my_courses/data/model/drop_down_data_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/core/widgets/custom_animated_drop_down.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_bottom_sheet/register_form_text_field.dart';

class RegisterFormForm extends StatelessWidget {
  const RegisterFormForm({super.key});

  @override
  Widget build(BuildContext context) {
    final MyCoursesCubit cubit = context.read<MyCoursesCubit>();
    final List<String> years = List.generate(2030 - 2000 + 1, (index) => (2000 + index).toString());
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Form(
        key: context.read<MyCoursesCubit>().formKey,
        autovalidateMode: AutovalidateMode.onUnfocus,
        child: Column(
          spacing: 16.h,
          children: [
            RegisterFormTextField(
              title: 'الاسم',
              hintText: 'ادخل اسمك',
              validator: (value) => Validator.nameValidator(context, value),
              controller: cubit.nameController,
            ),
            RegisterFormTextField(
              title: 'الرقم القومي',
              hintText: 'ادخل رقمك القومي',
              keyboardType: TextInputType.number,
              validator: (value) => Validator.nationalIdValidator(context, value),
              controller: cubit.nationalIdController,
            ),
            RegisterFormTextField(
              title: 'رقم الهاتف',
              hintText: 'ادخل رقم هاتفك',
              keyboardType: TextInputType.number,
              validator: (value) => Validator.phoneNumberValidator(context, value),
              controller: cubit.phoneController,
            ),
            CustomAnimatedDropDown<Qualifications>(
              title: 'المؤهل',
              hintText: 'اختر المؤهل',
              items: (cubit.state as DropDownDataSuccess).dropDownDataModel.qualifications,
              onChanged: (selectedQualification) {
                if (selectedQualification != null) {
                  cubit.qualificationId = selectedQualification.id;
                }
              },
            ),
            CustomAnimatedDropDown<String>(
              title: 'سنة التخرج',
              hintText: 'اختر سنة التخرج',
              items: years,
              onChanged: (selectedYear) {
                if (selectedYear != null) {
                  cubit.graduationYear = selectedYear;
                }
              },
            ),
            CustomAnimatedDropDown<Governorate>(
              title: 'المحافظة',
              hintText: 'اختر المحافظة',
              items: (cubit.state as DropDownDataSuccess).dropDownDataModel.governorates,
              onChanged: (selectedGov) {
                if (selectedGov != null) {
                  cubit.govId = selectedGov.id;
                }
              },
            ),
            CustomAnimatedDropDown<Section>(
              title: 'البرنامج',
              hintText: 'اختر البرنامج',
              items: (cubit.state as DropDownDataSuccess).dropDownDataModel.sections,
              onChanged: (selectedSection) {
                if (selectedSection != null) {
                  cubit.sectionId = selectedSection.id;
                }
              },
            ),
            CustomAnimatedDropDown<Branch>(
              title: 'الفرع',
              hintText: 'اختر الفرع',
              items: (cubit.state as DropDownDataSuccess).dropDownDataModel.branches,
              onChanged: (selectedBranch) {
                if (selectedBranch != null) {
                  cubit.branchId = selectedBranch.branchId;
                }
              },
            ),
            CustomAnimatedDropDown<Acquaintances>(
              title: 'وسيلة التعارف',
              hintText: 'اختر وسيلة التعارف',
              items: (cubit.state as DropDownDataSuccess).dropDownDataModel.acquaintances,
              onChanged: (selectedAcquaintance) {
                if (selectedAcquaintance != null) {
                  cubit.acquaintanceId = selectedAcquaintance.id;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
