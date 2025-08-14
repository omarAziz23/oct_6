import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/custom_radio_button.dart';

class TransferOptionsBlocBuilder extends StatelessWidget {
  const TransferOptionsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.read<RequestsCubit>();
    return BlocBuilder<RequestsCubit, RequestsState>(
      buildWhen: (previous, current) => current is TransferOptionChanged,
      builder: (context, state) {
        return SizedBox(
          width: MediaQuery.sizeOf(context).width,
          child: Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.start,
            children: cubit.transferOptions.map(
              (option) {
                return SizedBox(
                  child: CustomRadioButton(
                    onTap: () {
                      if (cubit.selectedTransferOption?.id != option.id) {
                        cubit.changeTransferOption(option);

                        if (option.id == 1) {
                          cubit.getSections();
                        } else if (option.id == 2) {
                          cubit.getBranches();
                        }
                      }
                    },
                    isSelected: option == cubit.selectedTransferOption,
                    title: option.name,
                  ),
                );
              },
            ).toList(),
          ),
        );
      },
    );
  }
}
