import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/complaints/select_complaint.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/other_reason_form.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/send_request_button.dart';

class ComplaintsBody extends StatelessWidget {
  const ComplaintsBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'قم باختيار نوع الاستفسار',
          style: TextStyles.styleH1Bold16(context),
        ),
        8.verticalSpace,
        const SelectComplaint(),
        8.verticalSpace,
        BlocBuilder<RequestsCubit, RequestsState>(
          buildWhen: (previous, current) => current is ComplaintSelected,
          builder: (context, state) {
            bool isComplaint = cubit.selectedComplaint?.id == 1;
            if (cubit.selectedComplaint != null) {
              return Column(
                children: [
                  OtherReasonForm(
                    title: isComplaint ? 'سبب الشكوي' : 'ما هو المقترح',
                    hintText: isComplaint ? 'اكتب سبب الشكوي' : 'اكتب المقترح',
                    emptyMessage: isComplaint ? 'الرجاء كتابة سبب الشكوي' : 'الرجاء كتابة المقترح',
                  ),
                  SendRequestButton(
                    onTap: () => cubit.validateAndSendComplaintRequest(),
                  ),
                ],
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }
}
