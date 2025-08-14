import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/best_offer_model.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/presentation/manager/best_offers_cubit/best_offers_cubit.dart';
import 'package:october_6/features/store/presentation/manager/filter_layout_cubit/filter_layout_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_all_grid_item.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_all_list_item.dart';

class ShowAllBestOffersBody extends StatefulWidget {
  const ShowAllBestOffersBody({super.key, required this.bestOffers});

  final List<BestOfferModel> bestOffers;

  @override
  State<ShowAllBestOffersBody> createState() => _ShowAllBestOffersBodyState();
}

class _ShowAllBestOffersBodyState extends State<ShowAllBestOffersBody> {
  late final ScrollController scrollController;
  late final BestOffersCubit cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    cubit = context.read<BestOffersCubit>();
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
        if (index == widget.bestOffers.length) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        } else {
          final BestOfferModel bestOffer = widget.bestOffers[index];
          final ProductItemModel product = ProductItemModel(
            courseId: bestOffer.courseId,
            courseName: bestOffer.courseName,
            mainImagePathUrl: bestOffer.mainImagePathUrl,
            categoryName: bestOffer.categoryName,
            discount: bestOffer.discount?.toInt(),
            price: bestOffer.price?.toInt(),
            priceAfterDiscount: bestOffer.priceAfterDiscount?.toInt(),
            review: bestOffer.review,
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
      itemCount: cubit.state is BestOffersPaginationLoading ? widget.bestOffers.length + 1 : widget.bestOffers.length,
    );
  }
}
