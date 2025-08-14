import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/cubit/academy_contact/academy_contact_cubit.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_academy_contacts/contacts_item_row.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';

class AppAcademyContactsRow extends StatelessWidget {
  const AppAcademyContactsRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AcademyContactCubit, AcademyContactState>(
      builder: (context, state) {
        switch (state) {
          case AcademyContactsLoading():
            return _buildLoading();
          case AcademyContactsSuccess():
            return ContactsItemsRow(contact: state.academyContact);
          case AcademyContactsFailure():
            return _buildFailure(state.errorMessage, context);
          default:
            return _buildFailure('حدث خطأ', context);
        }
      },
    );
  }

  Row _buildLoading() {
    return Row(
      spacing: 12.w,
      children: List.generate(
        6,
        (_) => AppShimmer(
          width: 24.w,
          height: 24.h,
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
    );
  }

  Expanded _buildFailure(String message, BuildContext context) {
    return Expanded(
      child: Text(
        message,
        style: TextStyles.styleH1Bold14(
          context,
          color: DynamicColors.backgroundCard(context),
        ),
      ),
    );
  }
}

