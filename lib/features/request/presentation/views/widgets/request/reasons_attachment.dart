import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/other_reason_form.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/pick_proof.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/send_request_button.dart';

class ReasonsAttachment extends StatelessWidget {
  const ReasonsAttachment({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestsCubit, RequestsState>(
      buildWhen: (previous, current) => current is ChangeSelectedRequestReason,
      builder: (context, state) {
        if (state is ChangeSelectedRequestReason) {
          return Column(
            children: [
              16.verticalSpace,
              state.isOtherReasonSelected
                  ? const OtherReasonForm()
                  : const PickProof(),
              SendRequestButton(
                isOtherReasonSelected: state.isOtherReasonSelected,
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
