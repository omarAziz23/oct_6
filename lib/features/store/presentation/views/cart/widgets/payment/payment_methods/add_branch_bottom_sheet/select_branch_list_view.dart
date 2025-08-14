import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart' show TextStyles;
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class SelectBranchListView extends StatelessWidget {
  const SelectBranchListView({
    super.key,
    required this.cubit,
    required this.payBranches,
  });

  final CartCubit cubit;
  final List<PayBranch> payBranches;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        bool isSelected = cubit.selectedBranch != null && payBranches[index].id == cubit.selectedBranch!.id;
        return GestureDetector(
          onTap: () {
            cubit.selectBranch(branch: payBranches[index]);
            context.pop();
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            decoration: BoxDecoration(
              color: DynamicColors.backgroundCard(context),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              spacing: 16.w,
              children: [
                Text(
                  payBranches[index].name ?? '',
                  style: TextStyles.styleH1Bold14(
                    context,
                    color: DynamicColors.textParagraph(context),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check,
                    color: AppColors.greenBrand,
                    size: 24.w,
                  ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => 8.verticalSpace,
      itemCount: payBranches.length,
      shrinkWrap: true,
    );
  }
}
