import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/add_branch_bottom_sheet/add_branch_bottom_sheet.dart';

class AddBranchButton extends StatelessWidget {
  const AddBranchButton({
    super.key,
    required this.payBranches,
  });

  final List<PayBranch> payBranches;

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          useSafeArea: true,
          isScrollControlled: true,
          elevation: 0,
          backgroundColor: DynamicColors.backgroundCard(context),
          builder: (_) {
            return BlocProvider.value(
              value: cubit,
              child: AddBranchBottomSheet(
                payBranches: payBranches,
              ),
            );
          },
        );
      },
      child: Row(
        spacing: 8.w,
        children: [
          BlocBuilder<CartCubit, CartState>(
            buildWhen: (previous, current) => current is SelectedBranch,
            builder: (context, state) {
              if (cubit.selectedBranch != null) {
                return Text(
                  cubit.selectedBranch!.name ?? '',
                  style: TextStyles.styleParagraphRegular14(context),
                );
              }
              return Text(
                'اختر الفرع',
                style: TextStyles.styleParagraphRegular14(
                  context,
                  color: DynamicColors.textParagraph(context),
                ),
              );
            },
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 24.w,
            color: DynamicColors.textParagraph(context),
          ),
        ],
      ),
    );
  }
}
