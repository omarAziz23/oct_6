import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/my_courses/data/model/drop_down_data_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_bottom_sheet/register_form.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/register/register_bottom_sheet/register_new_client_button.dart';

class BottomSheetContentBlocBuilder extends StatelessWidget {
  const BottomSheetContentBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<MyCoursesCubit, MyCoursesState>(
        buildWhen: (previous, current) =>
        current is DropDownDataSuccess ||
            current is DropDownDataFailure ||
            current is DropDownDataLoading,
        builder: (context, state) {
          switch (state) {
            case DropDownDataLoading():
              return _buildLoading();
            case DropDownDataSuccess():
              return _buildSuccess(state.dropDownDataModel);
            case DropDownDataFailure():
              return _buildFailure(context, state.errorMessage);
            default:
              return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget _buildLoading() {
    return const Expanded(
      child: Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }

  Widget _buildSuccess(DropDownDataModel dropDownDataModel) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Column(
          children: [
            const RegisterFormForm(),
            16.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
              ),
              child: const RegisterNewClientButton(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Expanded(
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
