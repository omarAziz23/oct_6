import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_academy_contacts/app_academy_contacts.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/best_offers/best_offers.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/newly_added/newly_added.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/register_and_filter.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/special_offers/special_offers.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/study_supplies/study_supplies.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/top_sells/top_sells.dart';

class StoreBody extends StatelessWidget {
  const StoreBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          16.verticalSpace,
          const SpecialOffers(),
          32.verticalSpace,
          const RegisterAndFilter(),
          32.verticalSpace,
          const TopSells(),
          32.verticalSpace,
          const BestOffers(),
          32.verticalSpace,
          const StudySupplies(),
          32.verticalSpace,
          const NewlyAdded(),
          32.verticalSpace,
          const AppAcademyContacts(
            inMainScreen: true,
          ),
        ],
      ),
    );
  }
}
