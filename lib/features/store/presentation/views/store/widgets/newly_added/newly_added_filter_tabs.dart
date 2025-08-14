import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/data/models/filters/filters_data.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/newly_added/filter_tab_item.dart';

class NewlyAddedFilterTabs extends StatelessWidget {
  const NewlyAddedFilterTabs({
    super.key,
    required this.offers,
  });

  final List<FilterItem> offers;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: offers.length,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        separatorBuilder: (context, index) => 16.horizontalSpace,
        itemBuilder: (context, index) {
          return FilterTabItem(
            filter: offers[index],
          );
        },
      ),
    );
  }
}
