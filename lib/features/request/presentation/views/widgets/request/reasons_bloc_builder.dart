import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/student_reasons.dart';

class ReasonsBlocBuilder extends StatelessWidget {
  const ReasonsBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestsCubit, RequestsState>(
      buildWhen: (previous, current) => current is RequestReasonSuccess || current is RequestReasonFailure || current is RequestReasonLoading,
      builder: (context, state) {
        switch (state) {
          case RequestReasonLoading():
            return _buildLoading();
          case RequestReasonSuccess():
            return StudentReasons(
              requestReasons: state.requestReasons,
            );
          case RequestReasonFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return SizedBox(
      height: 240.h,
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }
}
