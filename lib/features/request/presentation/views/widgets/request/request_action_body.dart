import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/models/arguments_models/request_model.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/card_request/card_request_body.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/complaints/complaints_body.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/no_reason_form.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/reasons_bloc_builder.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_status_card.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/switch_payment_system/switch_payment_system_body.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/transfer_request/transfer_request_body.dart';

class RequestActionBody extends StatefulWidget {
  const RequestActionBody({super.key, this.studentRequestModel, required this.requestType});

  final StudentRequestModel? studentRequestModel;
  final RequestType requestType;

  @override
  State<RequestActionBody> createState() => _RequestActionBodyState();
}

class _RequestActionBodyState extends State<RequestActionBody> {
  late final RequestsCubit cubit;

  @override
  void initState() {
    cubit = context.read<RequestsCubit>();

    super.initState();

    if (widget.requestType == RequestType.cardRequest) {
      cubit.getUnionCards();
    } else if (widget.requestType == RequestType.switchPaymentSystemRequest) {
      cubit.getPaymentSystems();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.requestType == RequestType.normalRequest) {
      if (widget.studentRequestModel == null) {
        return cubit.isReasonsAvailable ? const ReasonsBlocBuilder() : const NoReasonForm();
      } else {
        return RequestStatusCard(
          studentRequestModel: widget.studentRequestModel!,
        );
      }
    } else if (widget.requestType == RequestType.transferRequest) {
      return const TransferRequestBody();
    } else if (widget.requestType == RequestType.cardRequest) {
      return const CardRequestBody();
    } else if (widget.requestType == RequestType.switchPaymentSystemRequest) {
      return const SwitchPaymentSystemBody();
    } else if (widget.requestType == RequestType.complaintsRequest) {
      return const ComplaintsBody();
    } else {
      return Text(
        'خطأ في الطلب',
        style: TextStyles.styleH1Bold16(context),
      );
    }
  }
}
