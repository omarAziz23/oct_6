import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_button.dart';

class SendRequestButton extends StatelessWidget {
  const SendRequestButton({
    super.key,
    this.isOtherReasonSelected,
    this.reasonId,
    this.onTap,
  });

  final bool? isOtherReasonSelected;
  final int? reasonId;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();

    return BlocConsumer<RequestsCubit, RequestsState>(
      listener: (context, state) {
        if (state is SendRequestSuccess) {
          ToastHelper.showSuccessToast('تم ارسال بنجاح');
          context.pop();
        } else if (state is SendRequestFailure) {
          ToastHelper.showErrorToast(state.errorMessage);
        }
      },
      builder: (context, state) {
        return RequestButton(
          isLoading: state is SendRequestLoading,
          onTap: state is SendRequestLoading ? null : onTap ?? () => _handleRequestTap(context, cubit),
          title: 'ارسال',
          svg: AppSvgs.send2,
        );
      },
    );
  }

  void _handleRequestTap(BuildContext context, RequestsCubit cubit) {
    // Safety check
    final reason = reasonId ?? cubit.selectedRequestReason;
    if (reason == null) {
      ToastHelper.showErrorToast('برجاء اختيار السبب');
      return;
    }

    // Case 1: Other Reason
    if (isOtherReasonSelected == true) {
      if (!cubit.formKey.currentState!.validate()) return;

      FocusManager.instance.primaryFocus?.unfocus();
      _sendRequest(cubit);
      return;
    }

    // Case 2: Requires Proof
    if (cubit.selectedProof == null) {
      ToastHelper.showErrorToast('من فضلك ارفق اثبات الطلب');
      return;
    }

    // Valid proof attached
    _sendRequest(cubit);
  }

  void _sendRequest(RequestsCubit cubit) {
    final CreateRequestModel request = CreateRequestModel(
      typeId: cubit.category!.id,
      studentCode: cubit.studentCode,
      reasonId: reasonId ?? cubit.selectedRequestReason!.id,
      studentReason: cubit.otherReasonController.text.isEmpty ? '' : cubit.otherReasonController.text,
      studentProof: cubit.selectedProof,
    );
    cubit.sendRequest(request: request);
  }
}
