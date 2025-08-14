import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/presentation/manager/store_categories_cubit/store_categories_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/top_sells/top_sells_list_view_item.dart';

class TopSellsListView extends StatefulWidget {
  const TopSellsListView({
    super.key,
    required this.categories,
  });

  final List<StoreCategoryModel> categories;

  @override
  State<TopSellsListView> createState() => _TopSellsListViewState();
}

class _TopSellsListViewState extends State<TopSellsListView> {
  late final ScrollController scrollController;
  late final StoreCategoriesCubit cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit = context.read<StoreCategoriesCubit>();
  }

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController()..addListener(onScroll);
  }

  void onScroll() {
    cubit.tryPaginate(
      scroll: scrollController.position.pixels,
      maxScroll: scrollController.position.maxScrollExtent,
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360.h,
      child: ListView.separated(
        controller: scrollController,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == widget.categories.length) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.greenBrand,
              ),
            );
          }
          return TopSellsListViewItem(
            category: widget.categories[index],
          );
        },
        separatorBuilder: (_, __) => 8.horizontalSpace,
        itemCount: cubit.state is StoreCategoriesPaginationLoading ? widget.categories.length + 1 : widget.categories.length,
      ),
    );
  }
}
