import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/send_request_button.dart';

class SendTransferRequest extends StatelessWidget {
  const SendTransferRequest({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return BlocBuilder<RequestsCubit, RequestsState>(
      builder: (context, state) {
        if (cubit.selectedTransferOption != null && cubit.selectedSection != null || cubit.selectedBranch != null) {
          return SendRequestButton(
            onTap: () {
              final CreateRequestModel request = CreateRequestModel(
                typeId: cubit.category!.id,
                studentCode: cubit.studentCode,
                reasonId: 50,
                sectionId: cubit.selectedSection?.id,
                branchId: cubit.selectedBranch?.branchId,
              );
              cubit.sendRequest(request: request);
            },
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
