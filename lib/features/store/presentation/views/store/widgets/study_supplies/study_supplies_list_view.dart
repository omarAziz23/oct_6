import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/models/school_supply_model.dart';
import 'package:october_6/features/store/presentation/manager/school_supplies_cubit/school_supplies_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/card_list_item.dart';

class StudySuppliesListView extends StatefulWidget {
  const StudySuppliesListView({
    super.key,
    required this.supplies,
  });

  final List<SchoolSupplyModel> supplies;

  @override
  State<StudySuppliesListView> createState() => _StudySuppliesListViewState();
}

class _StudySuppliesListViewState extends State<StudySuppliesListView> {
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
    return SizedBox(
      height: 412.h,
      child: ListView.separated(
        controller: scrollController,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == widget.supplies.length) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.greenBrand,
              ),
            );
          }
          final SchoolSupplyModel supply = widget.supplies[index];
          return CardListItem(
            product: ProductItemModel(
              courseId: supply.id,
              courseName: supply.name,
              mainImagePathUrl: supply.mainImagePathUrl,
              categoryName: supply.categoryName,
              discount: supply.discount?.toInt(),
              price: supply.price?.toInt(),
              priceAfterDiscount: supply.priceAfterDiscount?.toInt(),
              review: supply.review,
            ),
          );
        },
        separatorBuilder: (_, __) => 16.horizontalSpace,
        itemCount: cubit.state is SchoolSuppliesPaginationLoading ? widget.supplies.length + 1 : widget.supplies.length,
      ),
    );
  }
}
