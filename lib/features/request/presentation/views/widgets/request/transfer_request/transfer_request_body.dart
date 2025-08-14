import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/transfer_request/brances_drop_down_bloc_builder.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/transfer_request/section_drop_down_bloc_builder.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/transfer_request/send_transfer_request.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/transfer_request/transfer_option_bloc_builder.dart';

class TransferRequestBody extends StatelessWidget {
  const TransferRequestBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر طريقة التحويل',
          style: TextStyles.styleH1Bold16(context),
        ),
        8.verticalSpace,
        const TransferOptionsBlocBuilder(),
        26.verticalSpace,
        BlocBuilder<RequestsCubit, RequestsState>(
          buildWhen: (previous, current) => current is TransferOptionChanged,
          builder: (context, state) {
            if (cubit.selectedTransferOption?.id == 1) {
              return const SectionsDropDownBlocBuilder();
            } else if (cubit.selectedTransferOption?.id == 2) {
              return const BranchesDropDownBlocBuilder();
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
        16.verticalSpace,
        const SendTransferRequest(),
      ],
    );
  }
}
