import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/data/models/request_reason_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';

class SelectReason extends StatelessWidget {
  const SelectReason({
    super.key,
    required this.requestReasons,
  });

  final List<RequestReasonModel> requestReasons;

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.watch<RequestsCubit>();
    final bool isSendRequestLoading = cubit.state is SendRequestLoading;
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 12.w,
        runSpacing: 12.h,
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: requestReasons.map(
          (reason) {
            final bool isSelected = reason.id == cubit.selectedRequestReason?.id;
            return InkWell(
              onTap: isSendRequestLoading ? null : () => cubit.selectRequestReason(reason),
              borderRadius: BorderRadius.circular(8.r),
              child: Padding(
                padding: EdgeInsets.all(4.r),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BlocBuilder<RequestsCubit, RequestsState>(
                      buildWhen: (previous, current) => current is ChangeSelectedRequestReason,
                      builder: (context, state) {
                        return Container(
                          width: 16.w,
                          height: 16.h,
                          decoration: BoxDecoration(
                            border: isSelected
                                ? const GradientBoxBorder(
                                    gradient: AppColors.appGradient,
                                  )
                                : Border.all(
                                    color:
                                        DynamicColors.borderDarkGrey(context),
                                  ),
                            shape: BoxShape.circle,
                          ),
                          child: isSelected
                              ? Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: GradientBoxBorder(
                                      gradient: AppColors.appGradient,
                                      width: 3.5,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        );
                      },
                    ),
                    8.horizontalSpace,
                    Text(
                      reason.name,
                      style: TextStyles.styleH1Bold16(
                        context,
                        color: DynamicColors.textParagraph(context),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ).toList(),
      ),
    );
  }
}
