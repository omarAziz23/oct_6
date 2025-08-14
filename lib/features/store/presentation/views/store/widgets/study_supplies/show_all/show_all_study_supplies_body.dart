import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/models/school_supply_model.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';
import 'package:october_6/features/store/presentation/manager/school_supplies_cubit/school_supplies_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_all_grid_item.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_all_list_item.dart';

class ShowAllStudySuppliesBody extends StatefulWidget {
  const ShowAllStudySuppliesBody({super.key, required this.schoolSupplies});

  final List<SchoolSupplyModel> schoolSupplies;

  @override
  State<ShowAllStudySuppliesBody> createState() => _ShowAllStudySuppliesBodyState();
}

class _ShowAllStudySuppliesBodyState extends State<ShowAllStudySuppliesBody> {
  late final ScrollController scrollController;
  late final SchoolSuppliesCubit cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit = context.read<SchoolSuppliesCubit>();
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
    final FilterLayoutCubit cubit = context.read<FilterLayoutCubit>();
    return ListView.separated(
      controller: scrollController,
      padding: EdgeInsets.symmetric(vertical: 2.w),
      itemBuilder: (context, index) {
        if (index == widget.schoolSupplies.length) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        } else {
          final SchoolSupplyModel supply = widget.schoolSupplies[index];
          final ProductItemModel product = ProductItemModel(
            courseId: supply.id,
            courseName: supply.name,
            mainImagePathUrl: supply.mainImagePathUrl,
            categoryName: supply.categoryName,
            discount: supply.discount?.toInt(),
            price: supply.price?.toInt(),
            priceAfterDiscount: supply.priceAfterDiscount?.toInt(),
            review: supply.review,
          );
          return BlocBuilder<FilterLayoutCubit, FilterLayoutState>(
            builder: (context, state) {
              if (cubit.isGrid) {
                return ShowAllGridItem(product: product);
              } else {
                return ShowAllListItem(product: product);
              }
            },
          );
        }
      },
      separatorBuilder: (_, __) => 8.verticalSpace,
      itemCount: cubit.state is SchoolSuppliesPaginationLoading ? widget.schoolSupplies.length + 1 : widget.schoolSupplies.length,
    );
  }
}
