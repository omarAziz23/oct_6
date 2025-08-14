import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/no_result.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/payment_queue/pending_payment_list_view.dart';

class PendingPaymentBlocBuilder extends StatelessWidget {
  const PendingPaymentBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCoursesCubit, MyCoursesState>(
      builder: (context, state) {
        switch (state) {
          case PendingPaymentsLoading():
            return _buildLoading();
          case PendingPaymentsPaginationLoading():
            return _buildSuccess(context);
          case PendingPaymentsSuccess():
            return _buildSuccess(context);
          case PendingPaymentsFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greenBrand,
      ),
    );
  }

  Widget _buildSuccess(BuildContext context) {
    final List<PendingPaymentModel> pendingPaymentList = context.read<MyCoursesCubit>().pendingPaymentList;
    if (pendingPaymentList.isNotEmpty) {
      return PendingPaymentListView(
        pendingPaymentList: pendingPaymentList,
      );
    }
    return const Center(
      child: NoResult(title: 'لا توجد عمليات دفع'),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
      ),
    );
  }
}
