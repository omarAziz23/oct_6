import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/presentation/manager/store_categories_cubit/store_categories_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/top_sells/top_sells_list_view.dart';

class TopSellsBlocBuilder extends StatelessWidget {
  const TopSellsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StoreCategoriesCubit, StoreCategoriesState>(
      builder: (context, state) {
        switch (state) {
          case StoreCategoriesLoading():
            return buildLoading(context);
          case StoreCategoriesSuccess():
            return buildSuccess(context);
          case StoreCategoriesPaginationLoading():
            return buildSuccess(context);
          case StoreCategoriesFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildSuccess(BuildContext context) {
    final List<StoreCategoryModel> categories = context.read<StoreCategoriesCubit>().categories;
    return categories.isNotEmpty
        ? TopSellsListView(
            categories: categories,
          )
        : buildFailure(context, 'لا توجد اقسام');
  }

  Widget buildLoading(BuildContext context) {
    return SizedBox(
      height: 320.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return AppShimmer(
            isOnSurface: true,
            borderRadius: BorderRadius.circular(16.r),
            width: 237.w,
          );
        },
        separatorBuilder: (_, __) => 8.horizontalSpace,
        itemCount: 5,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 360.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
