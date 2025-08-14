import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/data/models/best_offer_model.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/presentation/manager/best_offers_cubit/best_offers_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/card_list_item.dart';

class BestOfferListView extends StatefulWidget {
  const BestOfferListView({
    super.key,
    required this.bestOffers,
  });

  final List<BestOfferModel> bestOffers;

  @override
  State<BestOfferListView> createState() => _BestOfferListViewState();
}

class _BestOfferListViewState extends State<BestOfferListView> {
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
    return SizedBox(
      height: 412.h,
      child: ListView.separated(
        controller: scrollController,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == widget.bestOffers.length) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.greenBrand,
              ),
            );
          }
          final BestOfferModel bestOffer = widget.bestOffers[index];
          return CardListItem(
            product: ProductItemModel(
              courseId: bestOffer.courseId,
              courseName: bestOffer.courseName,
              mainImagePathUrl: bestOffer.mainImagePathUrl,
              categoryName: bestOffer.categoryName,
              discount: bestOffer.discount?.toInt(),
              discountType: bestOffer.discountType,
              discountTypeId: bestOffer.discountTypeId,
              price: bestOffer.price?.toInt(),
              priceAfterDiscount: bestOffer.priceAfterDiscount?.toInt(),
              review: bestOffer.review,
            ),
          );
        },
        separatorBuilder: (_, __) => 16.horizontalSpace,
        itemCount: cubit.state is BestOffersPaginationLoading ? widget.bestOffers.length + 1 : widget.bestOffers.length,
      ),
    );
  }
}
