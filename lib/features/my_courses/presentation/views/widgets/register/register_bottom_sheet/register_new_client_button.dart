import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/models/arguments_models/success_model.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/my_courses/data/model/register_new_client/register_new_client_request.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';

class RegisterNewClientButton extends StatelessWidget {
  const RegisterNewClientButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyCoursesCubit, MyCoursesState>(
      listenWhen: (previous, current) => current is RegisterSuccess || current is RegisterFailure,
      buildWhen: (previous, current) => current is! RegisterSuccess && current is! RegisterFailure,
      listener: (context, state) {
        if (state is RegisterSuccess) {
          context.pop();
          context.pushNamed(
            Routes.successView,
            arguments: SuccessModel(
              appBarTitle: 'سجل فى مراكز 6 أكتوبر',
              message: 'تم التسجيل بنجاح',
            ),
          );
        } else if (state is RegisterFailure) {
          ToastHelper.showErrorToast(state.errorMessage);
        }
      },
      builder: (context, state) {
        return AppButton(
          onTap: () {
            final MyCoursesCubit cubit = context.read<MyCoursesCubit>();
            if (cubit.formKey.currentState!.validate()) {
              String name = cubit.nameController.text.trim();
              String nationalId = cubit.nationalIdController.text.trim();
              String phone = cubit.phoneController.text.trim();
              context.read<MyCoursesCubit>().registerNewClient(
                    registerNewClientRequest: RegisterNewClientRequest(
                      ticketCustomerName: name,
                      nationalId: nationalId,
                      ticketPhoneNumber: phone,
                      methodOfAcquaintance: cubit.acquaintanceId.toString(),
                      govId: cubit.govId.toString(),
                      qualificationId: cubit.qualificationId.toString(),
                      branchId: cubit.branchId.toString(),
                      sectionId: cubit.sectionId.toString(),
                      graduationYear: cubit.graduationYear.toString(),
                    ),
                  );
            }
          },
          title: 'ارسال',
          isLoading: state is RegisterLoading,
        );
      },
    );
  }
}
