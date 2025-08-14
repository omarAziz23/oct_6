import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/show_more.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/study_supplies/study_supplies_bloc_builder.dart';

class StudySupplies extends StatelessWidget {
  const StudySupplies({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: ShowMore(
            title: 'المستلزمات الدراسية',
            onTap: () => context.pushNamed(
              Routes.showAllStudySupplies,
              arguments: context.read<CartCubit>(),
            ),
          ),
        ),
        const StudySuppliesBlocBuilder(),
      ],
    );
  }
}
