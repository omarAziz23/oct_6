import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/properties/product_properties_item.dart';

class ProductProperties extends StatelessWidget {
  const ProductProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: [
        const ProductPropertiesItem(
          svg: AppSvgs.timer2,
          title: 'عدد الساعات',
          value: '24:00',
        ),
        const ProductPropertiesItem(
          svg: AppSvgs.users,
          title: 'عدد الطلاب',
          value: '15614',
        ),
        ProductPropertiesItem(
          svg: AppSvgs.fluentCertificate,
          title: 'اعتماد الشهادة',
          leading: SvgPicture.asset(
            AppSvgs.tickSquareGradient,
            width: 24.w,
            height: 24.h,
          ),
        ),
      ],
    );
  }
}
