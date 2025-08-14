import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/other_reason_form.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/send_request_button.dart';

class NoReasonForm extends StatelessWidget {
  const NoReasonForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestsCubit, RequestsState>(
      builder: (context, state) {
        if (state is StudentInformationSuccess || state is SendRequestFailure || state is SendRequestLoading || state is SendRequestSuccess) {
          return const Column(
            children: [
              OtherReasonForm(title: 'سبب الطلب',),
              SendRequestButton(
                isOtherReasonSelected: true,
                reasonId: 50,
              )
            ],
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
