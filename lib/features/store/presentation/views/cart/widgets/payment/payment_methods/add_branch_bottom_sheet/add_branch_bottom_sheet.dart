import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/add_branch_bottom_sheet/add_branch_header.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/add_branch_bottom_sheet/select_branch_list_view.dart';

class AddBranchBottomSheet extends StatelessWidget {
  const AddBranchBottomSheet({super.key, required this.payBranches});

  final List<PayBranch> payBranches;

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BottomSheetHandle(margin: EdgeInsets.zero),
            8.verticalSpace,
            const AddBranchHeader(),
            16.verticalSpace,
            SelectBranchListView(cubit: cubit, payBranches: payBranches),
          ],
        ),
      ),
    );
  }
}
