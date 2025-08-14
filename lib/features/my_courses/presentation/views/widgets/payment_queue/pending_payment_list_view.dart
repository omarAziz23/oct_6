import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/payment_queue/pending_payment_list_view_item.dart';

class PendingPaymentListView extends StatefulWidget {
  const PendingPaymentListView({super.key, required this.pendingPaymentList});

  final List<PendingPaymentModel> pendingPaymentList;

  @override
  State<PendingPaymentListView> createState() => _PendingPaymentListViewState();
}

class _PendingPaymentListViewState extends State<PendingPaymentListView> {
  late final ScrollController scrollController;
  late final MyCoursesCubit cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit = context.read<MyCoursesCubit>();
  }

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController()..addListener(onScroll);
  }

  void onScroll() {
    cubit.tryPaginatePendingPayments(
      scroll: scrollController.position.pixels,
      maxScroll: scrollController.position.maxScrollExtent,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: scrollController,
      padding: EdgeInsets.only(top: 16.w, bottom: 32.h),
      itemBuilder: (context, index) {
        if (index == widget.pendingPaymentList.length) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        }
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: DynamicColors.backgroundCard(context),
          ),
          child: PendingPaymentListviewItem(
            pendingPayment: widget.pendingPaymentList[index],
          ),
        );
      },
      separatorBuilder: (_, __) => 8.verticalSpace,
      itemCount: cubit.state is PendingPaymentsPaginationLoading ? widget.pendingPaymentList.length + 1 : widget.pendingPaymentList.length,
    );
  }
}
