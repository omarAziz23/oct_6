import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/filter_args.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/store/data/models/offer_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class SpecialOfferPageViewItem extends StatelessWidget {
  const SpecialOfferPageViewItem({
    super.key,
    required this.offer,
  });

  final OfferModel offer;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AppCachedNetworkImage(
          imgUrl: offer.mainImagePathUrl,
          borderRadiusValue: 10.r,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              offer.name,
              style: TextStyles.styleH1Bold16(
                context,
                color: AppColors.deepBlue,
              ),
            ),
            8.verticalSpace,
            Text(
              offer.shortDescription,
              style: TextStyles.styleParagraphRegular14(context),
            ),
            8.verticalSpace,
            TextButton(
              onPressed: () {
                context.pushNamed(
                  Routes.filter,
                  arguments: FilterArgs(cartCubit: context.read<CartCubit>()),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: AppColors.mintGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text(
                'عرض المزيد',
                style: TextStyles.styleH1Bold12(
                  context,
                  color: AppColors.deepBlue,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
